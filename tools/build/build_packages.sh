#!/usr/bin/env bash
set -e -u -o pipefail
#set -x

this_script_dir="$( dirname "${BASH_SOURCE[0]}" )"
this_script_dir="$( realpath "${this_script_dir}" )"

repo_root_dir="$( realpath "${this_script_dir}/../.." )"
source "${repo_root_dir}/tools/shared.sh"
source "${repo_root_dir}/tools/helpers/array_helpers.sh"

# Read scoper prefix from upstream properties for smoke tests
source "${repo_root_dir}/upstream/tools/read_properties.sh"
read_properties "${repo_root_dir}/upstream/project.properties" _UPSTREAM_PROPERTIES
SCOPE_NAME="${_UPSTREAM_PROPERTIES_PHP_SCOPER_PREFIX}"

PACKAGE_SHA="unknown"

show_help() {
    echo "Usage: $0 --package_version <version> --build_architecture <architecture> --package_goarchitecture <goarchitecture> [--package_sha <sha>] --package_types <types>"
    echo
    echo "Arguments:"
    echo "  --package_version        Required. Version of the package."
    echo "  --build_architecture     Required. Architecture of the native build. (eg. linux-x86-64)"
    echo "  --package_goarchitecture Required. Architecture of the package in Golang convention. (eg. amd64)"
    echo "  --package_sha            Optional. SHA of the package. Default is fetch from git commit hash or unknown if got doesn't exists."
    echo "  --package_types          Required. List of package types separated by spaces (e.g., 'deb rpm')."
    echo
    echo "Example:"
    echo "  $0 --package_version 1.0.0 --build_architecture linux-x86-64 --package_goarchitecture amd64 --package_types 'deb rpm'"
}

# Function to parse arguments
parse_args() {
    while [[ "$#" -gt 0 ]]; do
        case $1 in
            --package_version)
                PACKAGE_VERSION="$2"
                shift
                ;;
            --build_architecture)
                BUILD_ARCHITECTURE="$2"
                shift
                ;;
            --package_goarchitecture)
                PACKAGE_GOARCHITECTURE="$2"
                shift
                ;;
            --package_sha)
                PACKAGE_SHA="$2"
                shift
                ;;
            --package_types)
                PACKAGE_TYPES=($2)
                shift
                ;;
            --help)
                show_help
                exit 0
                ;;
            *)
                echo "Unknown parameter passed: $1"
                show_help
                exit 1
                ;;
        esac
        shift
    done
}

parse_args "$@"

if [[ -z "${PACKAGE_VERSION+x}" ]] || [[ -z "${BUILD_ARCHITECTURE+x}" ]] || [[ -z "${PACKAGE_GOARCHITECTURE+x}" ]] || [[ -z "${PACKAGE_TYPES+x}" ]]; then
    echo "Error: Missing required arguments."
    show_help
    exit 1
fi

test_package() {
    local PKG_TYPE=$1
    local PKG_FILENAME=$2
    local DOCKER_PLATFORM=$3
    local PHP_VERSION_NO_DOT=$4
    local PHP_VERSION
    PHP_VERSION=$(convert_no_dot_to_dot_separated_version "${PHP_VERSION_NO_DOT}")

    echo ${PKG_FILENAME}

    echo "Starting ${PKG_FILENAME} smoke test on PHP ${PHP_VERSION}"
    echo "Running on platform ${DOCKER_PLATFORM}";

    local TEST_LICENSE_FILES="echo -n 'Checking for \"copyright\" files existence: ' && test -f /opt/elastic/elastic-otel-php/LICENSE && test -f /opt/elastic/elastic-otel-php/NOTICE && echo -e '\033[0;32mOK\033[0;39m'"

    case "${PKG_TYPE}" in
        "apk")
            local INSTALL_SMOKE="apk add --allow-untrusted --verbose --no-cache  /source/_BUILT/packages/${PKG_FILENAME} && php /source/packaging/test/smokeTest.php ${SCOPE_NAME}"
            local UNINSTALL_SMOKE="apk del --verbose --no-cache elastic-otel-php && php /source/packaging/test/smokeTestUninstalled.php ${SCOPE_NAME}"
            docker run --rm \
                --platform ${DOCKER_PLATFORM} \
                -v ${PWD}:/source \
                -e OTEL_PHP_LOG_LEVEL_STDERR=error \
                "$(get_nts_php_docker_image "${PHP_VERSION}" musl "php:${PHP_VERSION}-alpine")" sh -c "ls /source/_BUILT/packages && ${INSTALL_SMOKE} && ${TEST_LICENSE_FILES} && ${UNINSTALL_SMOKE} && ls -alR /opt/elastic"
        ;;
        "deb")
            local INSTALL_SMOKE="dpkg -i  /source/_BUILT/packages/${PKG_FILENAME} && php /source/packaging/test/smokeTest.php ${SCOPE_NAME}"
            local UNINSTALL_SMOKE="dpkg --purge elastic-otel-php && php /source/packaging/test/smokeTestUninstalled.php ${SCOPE_NAME}"
            docker run --rm \
                --platform ${DOCKER_PLATFORM} \
                -v ${PWD}:/source \
                -e OTEL_PHP_LOG_LEVEL_STDERR=error \
                "$(get_nts_php_docker_image "${PHP_VERSION}" glibc "php:${PHP_VERSION}")" sh -c "ls /source/_BUILT/packages && ${INSTALL_SMOKE} && ${TEST_LICENSE_FILES} && ${UNINSTALL_SMOKE} && ls -alR /opt/elastic"
        ;;
        "rpm")
            local INSTALL_PHP="cat /etc/redhat-release && dnf install https://dl.fedoraproject.org/pub/epel/epel-release-latest-\$(grep -oP '(?<=release )\d+' /etc/redhat-release).noarch.rpm -y && dnf install https://rpms.remirepo.net/enterprise/remi-release-9.rpm -y && dnf install --setopt=install_weak_deps=False -y php${PHP_VERSION//./} php${PHP_VERSION//./}-syspaths"
            local INSTALL_SMOKE="rpm -ivh /source/_BUILT/packages/${PKG_FILENAME} && php /source/packaging/test/smokeTest.php ${SCOPE_NAME}"
            local UNINSTALL_SMOKE="rpm -ve elastic-otel-php && php /source/packaging/test/smokeTestUninstalled.php ${SCOPE_NAME}"

            docker run --rm \
                --platform ${DOCKER_PLATFORM} \
                -v ${PWD}:/source \
                -e OTEL_PHP_LOG_LEVEL_STDERR=error \
                rockylinux:9 sh -c "ls /source/_BUILT/packages && ${INSTALL_PHP} && ${INSTALL_SMOKE} && ${TEST_LICENSE_FILES} && ${UNINSTALL_SMOKE} && ls -alR /opt/elastic"
        ;;
        *)
            echo -e "\033[0;33mPackage ${PKG_FILENAME} can't be tested because smoke test is not implemented\033[0;39m"
        ;;
    esac

    if [ $? -ne 0 ]; then
        echo -e "\033[0;31mPackage ${PKG_FILENAME} smoke test on PHP ${PHP_VERSION} FAILED\033[0;39m"
        exit 1
    fi

}

if [ "${PACKAGE_SHA}" == "unknown" ]; then
    GITCMD=$(command -v git)
    if [ $? -eq 0 ]; then
        PACKAGE_SHA=$( ${GITCMD} rev-parse HEAD )
    fi
fi

echo "PACKAGE_VERSION: $PACKAGE_VERSION"
echo "BUILD_ARCHITECTURE: $BUILD_ARCHITECTURE"
echo "PACKAGE_GOARCHITECTURE: $PACKAGE_GOARCHITECTURE"
echo "PACKAGE_SHA: $PACKAGE_SHA"
echo "PACKAGE_TYPES: $PACKAGE_TYPES"

export PACKAGE_VERSION="${PACKAGE_VERSION}"
export BUILD_ARCHITECTURE="${BUILD_ARCHITECTURE}"
export PACKAGE_GOARCHITECTURE="${PACKAGE_GOARCHITECTURE}"
export PACKAGE_SHA="${PACKAGE_SHA}"

# Each PHP version has its own scoped vendor tree, so test both ends of the supported range.
# shellcheck disable=SC2086
SMOKE_TEST_PHP_VERSIONS_NO_DOT=(
    "$(get_array_min_value ${_UPSTREAM_PROPERTIES_SUPPORTED_PHP_VERSIONS})"
    "$(get_array_max_value ${_UPSTREAM_PROPERTIES_SUPPORTED_PHP_VERSIONS})"
)

DOCKER_PLATFORM="linux/x86_64"
if [[ -n "${BUILD_ARCHITECTURE}" ]] && [[ "${BUILD_ARCHITECTURE}" =~ arm64$ ]]; then
     DOCKER_PLATFORM="linux/arm64"
fi
echo "Running on platform ${DOCKER_PLATFORM}";

mkdir -p "${PWD}/_BUILT/packages"
envsubst <packaging/nfpm.yaml >${PWD}/_BUILT/packages/nfpm.yaml

for pkg_type in "${PACKAGE_TYPES[@]}"
do
    echo "Building package type: ${pkg_type}"

    docker run --rm \
        --platform ${DOCKER_PLATFORM} \
        -e PACKAGE_VERSION="${PACKAGE_VERSION}" \
        -e BUILD_ARCHITECTURE="${BUILD_ARCHITECTURE}" \
        -e PACKAGE_GOARCHITECTURE="${PACKAGE_GOARCHITECTURE}" \
        -e PACKAGE_SHA="${PACKAGE_SHA}" \
        -v ${PWD}:/source \
        -w /source/packaging goreleaser/nfpm package -f /source/_BUILT/packages/nfpm.yaml -t "/source/_BUILT/packages" -p ${pkg_type} | tee /tmp/nfpm_output.txt

    PKG_FILENAME=$(grep "created package: " /tmp/nfpm_output.txt | sed 's/^.*: \/source\/_BUILT\/packages\///')

    if [ -z "${PKG_FILENAME}" ]; then
        echo "Error creating package"
        exit 1
    fi

    # create sha512 file
    pushd "${PWD}/_BUILT/packages"
    md5sum "${PKG_FILENAME}" >"${PKG_FILENAME}".sha512
    popd

    for php_version_no_dot in "${SMOKE_TEST_PHP_VERSIONS_NO_DOT[@]}"
    do
        test_package ${pkg_type} "${PKG_FILENAME}" "${DOCKER_PLATFORM}" "${php_version_no_dot}"
    done

done

rm ${PWD}/_BUILT/packages/nfpm.yaml

echo "Creating debug symbols artifacts"
DBGSYM="${PWD}/_BUILT/packages/elastic-otel-php-debugsymbols-${BUILD_ARCHITECTURE}.tar.gz"
pushd upstream/prod/native/_build/${BUILD_ARCHITECTURE}-release
tar --transform 's/.*\///g' -zcvf ${DBGSYM} extension/code/*.debug loader/code/*.debug
popd

pushd "${PWD}/_BUILT/packages"
md5sum ${DBGSYM} >${DBGSYM}.sha512
popd