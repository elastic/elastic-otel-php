---
navigation_title: EDOT PHP
description: Release notes for Elastic Distribution of OpenTelemetry PHP.
applies_to:
  stack:
  serverless:
    observability:
products:
  - id: cloud-serverless
  - id: observability
  - id: edot-sdk
---

# Elastic Distribution of OpenTelemetry PHP release notes [edot-php-release-notes]

Review the changes, fixes, and more in each version of Elastic Distribution of OpenTelemetry PHP.

To check for security updates, go to [Security announcements for the Elastic stack](https://discuss.elastic.co/c/announcements/security-announcements/31).

% Release notes include only features, enhancements, and fixes. Add breaking changes, deprecations, and known issues to the applicable release notes sections.

% ## version.next [edot-php-X.X.X-release-notes]

% ### Features and enhancements [edot-php-X.X.X-features-enhancements]
% *

% ### Fixes [edot-php-X.X.X-fixes]
% *

## 1.11.1 [edot-php-1.11.1-release-notes]

Based on [opentelemetry-php-distro v0.9.2](https://github.com/open-telemetry/opentelemetry-php-distro/releases/tag/v0.9.2) (PR [#411](https://github.com/elastic/elastic-otel-php/pull/411)).

### This release is based on the following OpenTelemetry PHP packages

- [open-telemetry/api 1.13.0](https://packagist.org/packages/open-telemetry/api#1.13.0)
- [open-telemetry/sdk 1.17.0](https://packagist.org/packages/open-telemetry/sdk#1.17.0)
- [open-telemetry/context 1.7.0](https://packagist.org/packages/open-telemetry/context#1.7.0)

### Fixes [edot-php-1.11.1-fixes]

- Updates `guzzlehttp/guzzle` to 7.19.1 and `guzzlehttp/psr7` to 2.13.8 to fix the security advisory [GHSA-jxpx-53gf-mvvw](https://github.com/guzzle/guzzle/security/advisories/GHSA-jxpx-53gf-mvvw). EDOT PHP doesn't change any other PHP dependencies (upstream PR [#190](https://github.com/open-telemetry/opentelemetry-php-distro/pull/190), [guzzle 7.18.0→7.19.1](https://github.com/guzzle/guzzle/compare/7.18.0...7.19.1))

## 1.11.0 [edot-php-1.11.0-release-notes]

Based on [opentelemetry-php-distro v0.9.1](https://github.com/open-telemetry/opentelemetry-php-distro/releases/tag/v0.9.1) (PR [#410](https://github.com/elastic/elastic-otel-php/pull/410)).

### This release is based on the following OpenTelemetry PHP packages

- [open-telemetry/api 1.13.0](https://packagist.org/packages/open-telemetry/api#1.13.0)
- [open-telemetry/sdk 1.17.0](https://packagist.org/packages/open-telemetry/sdk#1.17.0)
- [open-telemetry/context 1.7.0](https://packagist.org/packages/open-telemetry/context#1.7.0)

### Features and enhancements [edot-php-1.11.0-features-enhancements]

- **PHP 8.6 support** — EDOT PHP supports PHP 8.2 to 8.6. The packages require a non-thread-safe (NTS) build of PHP (upstream PR [#175](https://github.com/open-telemetry/opentelemetry-php-distro/pull/175))
- **Observer API hooks for internal functions** — Hooks of internal functions use the Zend observer API instead of patching the function handler. Hooks of frameless functions (PHP 8.4 and later, for example `in_array()` or `str_contains()`) now run. A hook that you add after the function was called in the same request works from the next call (upstream PR [#180](https://github.com/open-telemetry/opentelemetry-php-distro/pull/180))
- **Attribute rules documented** — Documents how `#[WithSpan]` and `#[SpanAttribute]` handle interfaces, values, names, variadic parameters, and properties. Refer to [Attribute-based instrumentation](/reference/edot-php/attribute-instrumentation.md#edot-php-attribute-rules) (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))

### Fixes [edot-php-1.11.0-fixes]

- Stops EDOT PHP from changing the observer handlers of other extensions when it's turned off (upstream PR [#180](https://github.com/open-telemetry/opentelemetry-php-distro/pull/180))
- Stops swallowing a fatal error or the execution time limit inside an internal function when inferred spans are on. The script ends as it would without EDOT PHP (upstream PR [#180](https://github.com/open-telemetry/opentelemetry-php-distro/pull/180))
- Ends the script when a post hook or the `#[WithSpan]` post handler calls `exit()`. The remaining post hooks still run first (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Keeps an `exit(code)` that EDOT PHP drops inside a pre hook, or while it evaluates `#[WithSpan]` or `#[SpanAttribute]` arguments, from changing the exit status of the process (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Logs the first exception that the `#[WithSpan]` handlers of a function throw instead of dropping it silently. Reads `#[SpanAttribute]` on a private property of a parent class when the method runs on an instance of a subclass (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Fixes a crash when a pre hook returns more arguments than the caller passed. Skipped parameters get their default values, and the returned array can use parameter names as keys (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Keeps the reference of an argument that you pass by reference when a pre hook returns the arguments. This also fixes a crash for internal functions such as `str_replace()` with `$count` (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Treats `hook('\\Some\\Class', '\\Some\\func')` and `hook('Some\\Class', 'Some\\func')` as the same hook (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Fixes the called class name that EDOT PHP passes to hooks of static methods, and passes the bound object to hooks of internal methods that you call through a closure (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Stops closures with different `#[WithSpan]` attributes, and trait methods that classes with different attributes use, from sharing metadata. `#[WithSpan]` also applies when you call the function through a closure that you create from a method or function, including with `Closure::fromCallable()` (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Fixes `#[WithSpan]` and `#[SpanAttribute]` argument handling. Exceptions and `exit()` raised while evaluating attribute arguments no longer reach the application. Attributes on interface methods apply to the implementation. Variadic and by-reference arguments work. EDOT PHP skips values that aren't valid attribute values (`null`, objects) and drops a `SpanAttribute` with an invalid name instead of renaming it (upstream PR [#177](https://github.com/open-telemetry/opentelemetry-php-distro/pull/177))
- Updates `guzzlehttp/guzzle` to 7.18.0 to fix the security advisories [GHSA-q8xj-qg45-4pvq](https://github.com/guzzle/guzzle/security/advisories/GHSA-q8xj-qg45-4pvq) and [GHSA-fhrc-5gm6-wm85](https://github.com/guzzle/guzzle/security/advisories/GHSA-fhrc-5gm6-wm85). Also updates other PHP dependencies to their latest compatible versions (upstream PR [#188](https://github.com/open-telemetry/opentelemetry-php-distro/pull/188))

### Other [edot-php-1.11.0-other]

- Updates the bundled `open-telemetry/api` to 1.13.0 and `open-telemetry/context` to 1.7.0. The `api` update removes the `OpenTelemetry\Config\SDK\Configuration\ComponentPlugin`, `ComponentProvider`, `ComponentProviderRegistry`, and `Context` aliases. Use the classes in `OpenTelemetry\API\Configuration\Config` and `OpenTelemetry\API\Configuration\Context` instead. The `context` update deprecates reading from and writing to the process environment through `EnvironmentGetterSetter` ([api 1.12.0→1.13.0](https://github.com/opentelemetry-php/api/compare/1.12.0...1.13.0), [context 1.6.0→1.7.0](https://github.com/opentelemetry-php/context/compare/1.6.0...1.7.0))

## 1.10.0 [edot-php-1.10.0-release-notes]

Based on [opentelemetry-php-distro v0.8.0](https://github.com/open-telemetry/opentelemetry-php-distro/releases/tag/v0.8.0) (PR [#409](https://github.com/elastic/elastic-otel-php/pull/409)).

### This release is based on the following OpenTelemetry PHP packages

- [open-telemetry/api 1.12.0](https://packagist.org/packages/open-telemetry/api#1.12.0)
- [open-telemetry/sdk 1.17.0](https://packagist.org/packages/open-telemetry/sdk#1.17.0)
- [open-telemetry/context 1.6.0](https://packagist.org/packages/open-telemetry/context#1.6.0)

### Features and enhancements [edot-php-1.10.0-features-enhancements]

- **Root span created by the SDK** — The SDK's `AutoRootSpan` now creates the transaction span. EDOT PHP still turns it on by default for web and CLI, and supplies the defaults to its own SDK only, so an application's own copy of the SDK isn't affected (upstream PR [#172](https://github.com/open-telemetry/opentelemetry-php-distro/pull/172))
- **HTTP request and response capture** — The transaction span records the headers that `OTEL_INSTRUMENTATION_HTTP_SERVER_CAPTURE_REQUEST_HEADERS` and `OTEL_INSTRUMENTATION_HTTP_SERVER_CAPTURE_RESPONSE_HEADERS` list. You can also record the request body as `http.request.body.content` with `OTEL_PHP_INSTRUMENTATION_HTTP_SERVER_CAPTURE_REQUEST_BODY`. Refer to [HTTP capture configuration](/reference/edot-php/configuration.md#http-capture-configuration) (SDK package changelog: [sdk 1.15.0→1.17.0](https://github.com/opentelemetry-php/sdk/compare/1.15.0...1.17.0))
- **Skip requests by header** — `OTEL_PHP_EXCLUDED_REQUEST_HEADERS` turns off the SDK for web requests with a matching header ([sdk 1.15.0→1.17.0](https://github.com/opentelemetry-php/sdk/compare/1.15.0...1.17.0))
- **OpenTelemetry PHP package updates** — Updates the bundled packages to SDK 1.17.0, API 1.12.0, `exporter-otlp` 1.6.0, `sdk-configuration` 0.10.0, and semantic conventions 1.45.0. Native OTLP exporters follow `exporter-otlp` 1.6.0, OTLP proto v1.11.1, and semantic conventions 1.45.0. They no longer export histogram `min` and `max` values that weren't recorded (upstream PR [#172](https://github.com/open-telemetry/opentelemetry-php-distro/pull/172))
- **Runtime metrics** — Adds the `process.paging.faults` and `process.uptime` metrics (package changelog: [metrics-runtime 0.2.0→0.3.0](https://github.com/opentelemetry-php/contrib-metrics-runtime/compare/0.2.0...0.3.0))
- **Metrics and exporter options** — Adds composable samplers (experimental), `always_on`, `always_off`, and `trace_based` values for `OTEL_METRICS_EXEMPLAR_FILTER`, per-instrument-kind temporality selection, and the `OTEL_EXPORTER_OTLP_[SIGNAL_]CERTIFICATE`, `OTEL_EXPORTER_OTLP_[SIGNAL_]CLIENT_CERTIFICATE`, `OTEL_EXPORTER_OTLP_[SIGNAL_]CLIENT_KEY`, and `OTEL_EXPORTER_OTLP_[SIGNAL_]INSECURE` options (package changelogs: [sdk 1.15.0→1.17.0](https://github.com/opentelemetry-php/sdk/compare/1.15.0...1.17.0), [exporter-otlp 1.4.0→1.6.0](https://github.com/opentelemetry-php/exporter-otlp/compare/1.4.0...1.6.0))
- **SQLcommenter 0.3 support** — The MySQLi and PDO instrumentations support SQLcommenter 0.3 (package changelogs: [mysqli 0.4.0→0.5.0](https://github.com/opentelemetry-php/contrib-auto-mysqli/compare/0.4.0...0.5.0), [pdo 0.5.0→0.6.0](https://github.com/opentelemetry-php/contrib-auto-pdo/compare/0.5.0...0.6.0))

### Fixes [edot-php-1.10.0-fixes]

- Keeps instrumentation spans and their parents exported when inferred spans are on (upstream PR [#167](https://github.com/open-telemetry/opentelemetry-php-distro/pull/167))
- Ends inferred spans natively before the post hooks of instrumentations run. This also covers `#[WithSpan]` and fixes a `TypeError` when the caller of a hooked function uses `strict_types` (upstream PR [#170](https://github.com/open-telemetry/opentelemetry-php-distro/pull/170), upstream issue [#169](https://github.com/open-telemetry/opentelemetry-php-distro/issues/169))
- Fixes the EDOT PHP OTLP exporters (`Contrib/Otlp`) so they work with `exporter-otlp` 1.5.0. Before, the OTLP metric exporter couldn't be created (upstream PR [#172](https://github.com/open-telemetry/opentelemetry-php-distro/pull/172))
- Uses the span name from `#[WithSpan(span_name: ...)]` and falls back to `info` with a warning for an unrecognized `OTEL_LOG_LEVEL` ([api 1.10.0→1.12.0](https://github.com/opentelemetry-php/api/compare/1.10.0...1.12.0))
- Stops the baggage propagator from dropping entries with percent-encoded values ([api 1.10.0→1.12.0](https://github.com/opentelemetry-php/api/compare/1.10.0...1.12.0))
- Applies `OTEL_ATTRIBUTE_COUNT_LIMIT` and `OTEL_ATTRIBUTE_VALUE_LENGTH_LIMIT`, which the SDK ignored before. Fixes the wildcard matcher behind `OTEL_PHP_TRANSACTION_URL_GROUPS` and a failure of every export when the HTTP client decoded a gzip response itself ([sdk 1.15.0→1.17.0](https://github.com/opentelemetry-php/sdk/compare/1.15.0...1.17.0))
- Runs the host resource detector without a shell ([sdk 1.15.0→1.17.0](https://github.com/opentelemetry-php/sdk/compare/1.15.0...1.17.0))
- Fixes the Laravel instrumentation setting `db.query.text` on the `getModels` span, which made `toSql()` throw for MongoDB. The instrumentation also no longer mixes the query string into `url.path` ([laravel 1.9.0→1.9.1](https://github.com/opentelemetry-php/contrib-auto-laravel/compare/1.9.0...1.9.1))
- Keeps binary SQL literals when SQLcommenter is installed (package changelog: [pdo 0.5.0→0.6.0](https://github.com/opentelemetry-php/contrib-auto-pdo/compare/0.5.0...0.6.0))

### Other [edot-php-1.10.0-other]

- Drops support for PHP 8.1. EDOT PHP supports PHP 8.2 to 8.5. Refer to [breaking changes](/release-notes/breaking-changes.md) (upstream PR [#172](https://github.com/open-telemetry/opentelemetry-php-distro/pull/172))
- Narrows the HTTP export retries of the SDK transport to the status codes 429, 502, 503, and 504, which matches the OTLP specification. Before, the SDK transport also retried 408 and every 5xx code. This affects exports through the SDK transport, for example for an application's own SDK. The EDOT PHP native OTLP transport keeps its own retry policy ([sdk 1.15.0→1.17.0](https://github.com/opentelemetry-php/sdk/compare/1.15.0...1.17.0))
- Updates the Slim (1.5.1) and PostgreSQL (0.4.1) instrumentations to the namespaced semantic convention classes ([slim 1.5.0→1.5.1](https://github.com/opentelemetry-php/contrib-auto-slim/compare/1.5.0...1.5.1), [postgresql 0.4.0→0.4.1](https://github.com/opentelemetry-php/contrib-auto-postgresql/compare/0.4.0...0.4.1))

## 1.9.2 [edot-php-1.9.2-release-notes]

Based on [opentelemetry-php-distro v0.7.2](https://github.com/open-telemetry/opentelemetry-php-distro/releases/tag/v0.7.2) (PR [#408](https://github.com/elastic/elastic-otel-php/pull/408)).

### This release is based on the following OpenTelemetry PHP packages

- [open-telemetry/api 1.10.1](https://packagist.org/packages/open-telemetry/api#1.10.1)
- [open-telemetry/sdk 1.15.0](https://packagist.org/packages/open-telemetry/sdk#1.15.0)
- open-telemetry/context:
  - PHP 8.1: [1.5.0](https://packagist.org/packages/open-telemetry/context#1.5.0)
  - PHP 8.2: [1.6.0](https://packagist.org/packages/open-telemetry/context#1.6.0)
  - PHP 8.3: [1.6.0](https://packagist.org/packages/open-telemetry/context#1.6.0)
  - PHP 8.4: [1.6.0](https://packagist.org/packages/open-telemetry/context#1.6.0)
  - PHP 8.5: [1.6.0](https://packagist.org/packages/open-telemetry/context#1.6.0)

### Fixes [edot-php-1.9.2-fixes]

- Fixes a fatal error on every request at shutdown on PHP 8.1. EDOT PHP now keeps the polyfilled functions, such as `ini_parse_quantity()`, in the global namespace in the scoped PHP code (upstream PR [#164](https://github.com/open-telemetry/opentelemetry-php-distro/pull/164), upstream issue [#163](https://github.com/open-telemetry/opentelemetry-php-distro/issues/163))

## 1.9.1 [edot-php-1.9.1-release-notes]

Based on [opentelemetry-php-distro v0.7.1](https://github.com/open-telemetry/opentelemetry-php-distro/releases/tag/v0.7.1) (PR [#406](https://github.com/elastic/elastic-otel-php/pull/406)) and the following OpenTelemetry PHP packages:

- [open-telemetry/api 1.10.1](https://packagist.org/packages/open-telemetry/api#1.10.1)
- [open-telemetry/sdk 1.15.0](https://packagist.org/packages/open-telemetry/sdk#1.15.0)
- [open-telemetry/context 1.6.0](https://packagist.org/packages/open-telemetry/context#1.6.0)

### Fixes [edot-php-1.9.1-fixes]

- **Security**: updates bundled PHP dependencies, including Symfony components, to versions that fix security advisories reported by `composer audit` (upstream PR [#162](https://github.com/open-telemetry/opentelemetry-php-distro/pull/162), package changelogs: [api 1.10.0→1.10.1](https://github.com/opentelemetry-php/api/compare/1.10.0...1.10.1), [context 1.5.0→1.6.0](https://github.com/opentelemetry-php/context/compare/1.5.0...1.6.0))

### Other [edot-php-1.9.1-other]

- Updates the OTLP protobuf definitions to v1.11.1 (upstream PR [#162](https://github.com/open-telemetry/opentelemetry-php-distro/pull/162), [gen-otlp-protobuf 1.10.0→1.11.1](https://github.com/opentelemetry-php/gen-otlp-protobuf/compare/1.10.0...1.11.1))
- Pins the Composer version that the build and test tooling uses (upstream PR [#160](https://github.com/open-telemetry/opentelemetry-php-distro/pull/160))

## 1.9.0 [edot-php-1.9.0-release-notes]

Based on [opentelemetry-php-distro v0.7.0](https://github.com/open-telemetry/opentelemetry-php-distro/releases/tag/v0.7.0) and the following OpenTelemetry PHP packages:

- [open-telemetry/api 1.10.0](https://packagist.org/packages/open-telemetry/api#1.10.0)
- [open-telemetry/sdk 1.15.0](https://packagist.org/packages/open-telemetry/sdk#1.15.0)
- [open-telemetry/context 1.5.0](https://packagist.org/packages/open-telemetry/context#1.5.0)

### Features and enhancements [edot-php-1.9.0-features-enhancements]

- **HTTP request and response header capture** — curl, PSR-18, and async HTTP auto-instrumentation now capture HTTP request and response headers as span attributes, configurable via standardized configuration keys (upstream distro PR [#151](https://github.com/open-telemetry/opentelemetry-php-distro/pull/151), package changelogs: [curl 0.2.0→0.4.0](https://github.com/opentelemetry-php/contrib-auto-curl/compare/0.2.0...0.4.0), [psr18 1.2.0→1.4.0](https://github.com/opentelemetry-php/contrib-auto-psr18/compare/1.2.0...1.4.0), [http-async 1.2.0→1.4.0](https://github.com/opentelemetry-php/contrib-auto-http-async/compare/1.2.0...1.4.0))
- **PostgreSQL SQLcommenter support** — `opentelemetry-auto-postgresql` now supports SQLcommenter for `pdo_pgsql` connections ([changelog](https://github.com/opentelemetry-php/contrib-auto-postgresql/releases/tag/0.4.0))
- **OTel SDK self-observability metrics** — `sdk-configuration` now supports OTel SDK self-observability metrics, and the span suppression strategy is configurable via file-based configuration ([sdk-configuration 0.8.0→0.9.0](https://github.com/opentelemetry-php/config-sdk/compare/0.8.0...0.9.0))
- **Laravel context flattening** — Opt-in context flattening for improved faceted log search is now available in Laravel auto-instrumentation ([laravel 1.7.0→1.9.0](https://github.com/opentelemetry-php/contrib-auto-laravel/compare/1.7.0...1.9.0))

### Fixes [edot-php-1.9.0-fixes]

- Deduplicates propagation headers on outgoing curl requests ([curl 0.2.0→0.4.0](https://github.com/opentelemetry-php/contrib-auto-curl/compare/0.2.0...0.4.0))
- Fixes `STATUS_ERROR` not being set for non-zero exit codes in Laravel console `Command::execute` ([laravel 1.7.0→1.9.0](https://github.com/opentelemetry-php/contrib-auto-laravel/compare/1.7.0...1.9.0))
- Prevents span leak in Laravel worker processes by ending spans on empty receive ([laravel 1.7.0→1.9.0](https://github.com/opentelemetry-php/contrib-auto-laravel/compare/1.7.0...1.9.0))
- Corrects span kind to `KIND_SERVER` for Laravel Artisan `Kernel::handle` ([laravel 1.7.0→1.9.0](https://github.com/opentelemetry-php/contrib-auto-laravel/compare/1.7.0...1.9.0))
- Fixes URL path construction in `httpTarget()` and queue name parameter index in `hookLater()` for Laravel ([laravel 1.7.0→1.9.0](https://github.com/opentelemetry-php/contrib-auto-laravel/compare/1.7.0...1.9.0))

### Other [edot-php-1.9.0-other]

- **Security auditing for production dependencies** — Adds automated composer audit for PHP production dependencies (upstream PR [#142](https://github.com/open-telemetry/opentelemetry-php-distro/pull/142))

## 1.8.0 [edot-php-1.8.0-release-notes]

Based on [opentelemetry-php-distro v0.6.1](https://github.com/open-telemetry/opentelemetry-php-distro/releases/tag/v0.6.1) and the following OpenTelemetry PHP packages:

- [open-telemetry/api 1.10.0](https://packagist.org/packages/open-telemetry/api#1.10.0)
- [open-telemetry/sdk 1.15.0](https://packagist.org/packages/open-telemetry/sdk#1.15.0)
- [open-telemetry/context 1.5.0](https://packagist.org/packages/open-telemetry/context#1.5.0)

### Features and enhancements [edot-php-1.8.0-features-enhancements]

- **PHP runtime metrics** — Automatically exports PHP runtime metrics (memory usage, garbage collection, and more) via the native async OTLP transport by bundling `opentelemetry/opentelemetry-metrics-runtime` (upstream PR [#131](https://github.com/open-telemetry/opentelemetry-php-distro/pull/131))
- **Scoped dependencies bridge** (`OTEL_PHP_SCOPED_DEPS_BRIDGE_ENABLED`) — Aliases the unscoped `OpenTelemetry\*` API onto EDOT PHP's scoped implementation before the app's Composer autoloader runs, so app-owned instrumentation and auto-instrumentation packages share EDOT PHP's tracer provider and context instead of silently running against a no-op provider (upstream PR [#126](https://github.com/open-telemetry/opentelemetry-php-distro/pull/126))
- **OpenTelemetry SDK updated to 1.15.0** (upstream PR [#133](https://github.com/open-telemetry/opentelemetry-php-distro/pull/133))

### Fixes [edot-php-1.8.0-fixes]

- `hook()` no longer requires the target class or function to already be declared at hook registration time (upstream PR [#127](https://github.com/open-telemetry/opentelemetry-php-distro/pull/127))
- Shadows the SDK's `Sdk` resource detector to preserve `telemetry.distro.name` after upgrading to SDK 1.15.0 (upstream PR [#133](https://github.com/open-telemetry/opentelemetry-php-distro/pull/133))
- **Security**: bumps `guzzlehttp/guzzle` to fix a security vulnerability (upstream PR [#140](https://github.com/open-telemetry/opentelemetry-php-distro/pull/140))

### Other [edot-php-1.8.0-other]

- **Long-running PHP server support** — Adds guidance and documentation for using EDOT PHP with long-running PHP server frameworks such as Laravel Octane (Swoole and RoadRunner), including recommended configuration adjustments for transaction spans, inferred spans, and span export latency (upstream PR [#138](https://github.com/open-telemetry/opentelemetry-php-distro/pull/138))
- Added Slim and Laravel auto-instrumentation component tests (upstream PR [#128](https://github.com/open-telemetry/opentelemetry-php-distro/pull/128))
- Added support for local Composer package overrides for development (upstream PR [#125](https://github.com/open-telemetry/opentelemetry-php-distro/pull/125))


## 1.7.0 [edot-php-1.7.0-release-notes]

Based on [opentelemetry-php-distro v0.5.1](https://github.com/open-telemetry/opentelemetry-php-distro) (PR [#388](https://github.com/elastic/elastic-otel-php/pull/388)).

### Features and enhancements [edot-php-1.7.0-features-enhancements]

- **PSR-18 auto instrumentation** — HTTP clients implementing PSR-18 (`ClientInterface`) are now automatically instrumented (upstream PR [#111](https://github.com/open-telemetry/opentelemetry-php-distro/pull/111))
- **Attribute-based instrumentation** — Annotate methods and functions with `#[WithSpan]` and `#[SpanAttribute]` to create spans automatically (upstream [#117](https://github.com/open-telemetry/opentelemetry-php-distro/issues/117), PR [#118](https://github.com/open-telemetry/opentelemetry-php-distro/pull/118))
- **File-based declarative configuration** (`OTEL_CONFIG_FILE`) — Supports loading SDK configuration from a YAML file (upstream PR [#106](https://github.com/open-telemetry/opentelemetry-php-distro/pull/106))
- **`earlySetup` support** — Allows registering OTLP transport before SDK initialization (upstream PR [#121](https://github.com/open-telemetry/opentelemetry-php-distro/pull/121))
- **Disabling scoped dependencies through configuration** — Individual scoped dependencies can now be disabled through configuration (upstream PR [#95](https://github.com/open-telemetry/opentelemetry-php-distro/pull/95))

### Fixes [edot-php-1.7.0-fixes]

- **Security**: bumped `guzzlehttp/guzzle` to fix a security vulnerability (upstream PR [#123](https://github.com/open-telemetry/opentelemetry-php-distro/pull/123))
- Fixed deprecated `ResourceAttributes` usage (upstream PR [#96](https://github.com/open-telemetry/opentelemetry-php-distro/pull/96))
- Fixed deprecated `TraceAttributes` usage (upstream PR [#90](https://github.com/open-telemetry/opentelemetry-php-distro/pull/90))
- Fixed passing production options to component tests app code (upstream PR [#107](https://github.com/open-telemetry/opentelemetry-php-distro/pull/107))
- Fixed mock object leak in OpAmp tests (upstream PR [#103](https://github.com/open-telemetry/opentelemetry-php-distro/pull/103))


## 1.6.0 [edot-php-1.6.0-release-notes]

### Features and enhancements [edot-php-1.6.0-features-enhancements]

- Enabled opamp_polling_interval remote configuration option and improved remote configuration handling in native extension ([#272](https://github.com/elastic/elastic-otel-php/issues/272)) (PR [#381](https://github.com/elastic/elastic-otel-php/pull/381))

### Other [edot-php-1.6.0-other]

- ci(docs): scope pull_request triggers to integration branches (PR [#372](https://github.com/elastic/elastic-otel-php/pull/372))


## 1.5.0 [edot-php-1.5.0-release-notes]

### Features and enhancements [edot-php-1.5.0-features-enhancements]

- **Rebased on upstream OpenTelemetry PHP distro** - EDOT PHP is now built on top of the upstream [opentelemetry-php-distro](https://github.com/open-telemetry/opentelemetry-php-distro) (v0.4.0) as a vendor customization layer. This brings full alignment with the OpenTelemetry PHP ecosystem while retaining Elastic-specific features such as remote configuration. ([#352](https://github.com/elastic/elastic-otel-php/issues/352), PR [#367](https://github.com/elastic/elastic-otel-php/pull/367))
- **Configuration options renamed to `OTEL_PHP_*` prefix** - All configuration environment variables now follow the upstream `OTEL_PHP_*` naming convention (e.g. `OTEL_PHP_LOG_LEVEL`, `OTEL_PHP_ENABLED`). The previous `ELASTIC_OTEL_*` names are deprecated but still supported for backward compatibility - they are automatically mapped to their `OTEL_PHP_*` equivalents at startup. ([#352](https://github.com/elastic/elastic-otel-php/issues/352))
- Added support for PHP 8.5 (upstream [#58](https://github.com/open-telemetry/opentelemetry-php-distro/issues/58))
- Added user bootstrap config option (`OTEL_PHP_USER_BOOTSTRAP`) allowing users to specify a custom PHP file to be loaded during the distro bootstrap (upstream PR [#76](https://github.com/open-telemetry/opentelemetry-php-distro/pull/76))
- Updated Laravel instrumentation to 1.7.0 (upstream PR [#65](https://github.com/open-telemetry/opentelemetry-php-distro/pull/65))
- Updated OpenTelemetry SDK and instrumentation modules (upstream PR [#62](https://github.com/open-telemetry/opentelemetry-php-distro/pull/62))
- Dependency shadowing/scoping with `OTelDistroScoped\` prefix to avoid conflicts with user-installed OpenTelemetry packages (upstream PR [#47](https://github.com/open-telemetry/opentelemetry-php-distro/pull/47))

### Fixes [edot-php-1.5.0-fixes]

- Fixed internal inferred spans filtering for scoped namespace (upstream PR [#56](https://github.com/open-telemetry/opentelemetry-php-distro/pull/56))

### Other [edot-php-1.5.0-other]

- Updated documentation for the upstream naming conventions ([#373](https://github.com/elastic/elastic-otel-php/issues/373), PR [#374](https://github.com/elastic/elastic-otel-php/pull/374))
- Upstream PHP dependency notices are now propagated to the EDOT NOTICE file during build ([#375](https://github.com/elastic/elastic-otel-php/issues/375), PR [#376](https://github.com/elastic/elastic-otel-php/pull/376))


## 1.4.0 [edot-php-1.4.0-release-notes]

### Fixes [edot-php-1.4.0-fixes]

- Fixes high CPU usage caused by a futex spin loop by using `system_clock` for Boost.Interprocess `timed_receive` ([#358](https://github.com/elastic/elastic-otel-php/issues/358), [#368](https://github.com/elastic/elastic-otel-php/pull/368)).

### Features and enhancements [edot-php-1.4.0-features-enhancements]

- Adds the `send_logs`, `send_metrics`, and `send_traces` remote configuration options ([#328](https://github.com/elastic/elastic-otel-php/pull/328)).
- Adds the `deactivate_all_instrumentations` remote configuration option ([#327](https://github.com/elastic/elastic-otel-php/pull/327)).
- Adds the `deactivate_instrumentations` remote configuration option ([#326](https://github.com/elastic/elastic-otel-php/pull/326)).

### Other [edot-php-1.4.0-other]

- Adds TLS notes and settings ([#339](https://github.com/elastic/elastic-otel-php/pull/339)).
- Starts using the Snyk service account credentials ([#351](https://github.com/elastic/elastic-otel-php/pull/351)).
- Moves docs workflows to `elastic/docs-actions` ([#359](https://github.com/elastic/elastic-otel-php/pull/359)).
- Adds Vale docs linting support ([#353](https://github.com/elastic/elastic-otel-php/pull/353)).


## 1.3.1 [edot-php-1.3.1-release-notes]

### Fixes [edot-php-1.3.1-fixes]

 - Fixes handling of remote configuration when the file format is unrecognized and post-fork handler is missing for OpAmp (PR [#347](https://github.com/elastic/elastic-otel-php/pull/347))

## 1.3.0 [edot-php-1.3.0-release-notes]

### Features and enhancements [edot-php-1.3.0-features-enhancements]

- Introduce central coordinator for worker telemetry routing and remote config distribution ([#226](https://github.com/elastic/elastic-otel-php/issues/226)) (PR [#294](https://github.com/elastic/elastic-otel-php/pull/294))

### Other [edot-php-1.3.0-other]

- Implemented a safer way of installing internal functions instrumentations (curl, PDO, MySQLi, PostgreSQL) on PHP 8.1 (PR [#305](https://github.com/elastic/elastic-otel-php/pull/305))


## 1.2.0 [edot-php-1.2.0-release-notes]

### Features and enhancements [edot-php-1.2.0-features-enhancements]

- Updated OTel SDK to 1.9.0 (PR [#281](https://github.com/elastic/elastic-otel-php/pull/281))
- Enable PostgreSQL instrumentation (PR [#248](https://github.com/elastic/elastic-otel-php/pull/248))
- Handle secure connection configuration variables in async http exporter and OpAMP client ([#299](https://github.com/elastic/elastic-otel-php/issues/299)) (PR [#300](https://github.com/elastic/elastic-otel-php/pull/300))
- Implemented handling of sampling_rate remote config option (PR [#296](https://github.com/elastic/elastic-otel-php/pull/296))
- Allow to enable inferred spans remotely ([#257](https://github.com/elastic/elastic-otel-php/issues/257)) (PR [#259](https://github.com/elastic/elastic-otel-php/pull/259))

### Fixes [edot-php-1.2.0-fixes]

- Fixed handling of logging_level remote config (PR [#295](https://github.com/elastic/elastic-otel-php/pull/295))
- Fixed attributes for used central configuration in Kibana (PR [#282](https://github.com/elastic/elastic-otel-php/pull/282))

### Other [edot-php-1.2.0-other]

- Capture output from processes spawned by component tests (PR [#290](https://github.com/elastic/elastic-otel-php/pull/290))
- Allow adding tasks to PeriodicTaskExecutor ([#283](https://github.com/elastic/elastic-otel-php/issues/283)) (PR [#284](https://github.com/elastic/elastic-otel-php/pull/284))
- Improved link to docs from root README.md (PR [#292](https://github.com/elastic/elastic-otel-php/pull/292))
- Updated PHPStan to 2.1.31 (PR [#280](https://github.com/elastic/elastic-otel-php/pull/280))
- Documented logging level remote option (PR [#273](https://github.com/elastic/elastic-otel-php/pull/273))
- Fixed missing extension in otel unit tests Dockerfile (PR [#262](https://github.com/elastic/elastic-otel-php/pull/262))
- Scanning for vulnerabilities with Snyk ([#247](https://github.com/elastic/elastic-otel-php/issues/247)) (PR [#258](https://github.com/elastic/elastic-otel-php/pull/258))
- Pinned dependencies (composer's vendor) versions to make build reproducible (PR [#252](https://github.com/elastic/elastic-otel-php/pull/252))

## 1.1.1 [edot-php-1.1.1-release-notes]

### Fixes [edot-php-1.1.1-fixes]

- Controlling the OpAMP activation using the ELASTIC_OTEL_OPAMP_ENDPOINT environment variable ([#245](https://github.com/elastic/elastic-otel-php/issues/245)) (PR [#245](https://github.com/elastic/elastic-otel-php/pull/245))

## 1.1.0 [edot-php-1.1.0-release-notes]

### Features and enhancements [edot-php-1.1.0-features-enhancements]

- OpAMP remote configuration support (Technical preview) (PR [#243](https://github.com/elastic/elastic-otel-php/pull/243))
- Updated opentelemetry-auto-pdo package to 0.1.1  (PR [#233](https://github.com/elastic/elastic-otel-php/pull/233))
- Updated open-telemetry/sdk (PR [#235](https://github.com/elastic/elastic-otel-php/pull/235))
- Added component test for MySQLi auto-instrumentation (PR [#181](https://github.com/elastic/elastic-otel-php/pull/181))

### Other [edot-php-1.1.0-other]

- Enable std::format in logger (PR [#207](https://github.com/elastic/elastic-otel-php/pull/207))
- Added checks to ensure OTLP exporters native implementation is in sync with upstream PHP implementation (PR [#201](https://github.com/elastic/elastic-otel-php/pull/201))
- AutoZval phpt tests ([#202](https://github.com/elastic/elastic-otel-php/issues/202)) (PR [#203](https://github.com/elastic/elastic-otel-php/pull/203))
- Removed direct loading of opcache.so in phpt tests (PR [#237](https://github.com/elastic/elastic-otel-php/pull/237))
- Updated dev packages  (PR [#230](https://github.com/elastic/elastic-otel-php/pull/230))
- Add docs CI files (PR [#227](https://github.com/elastic/elastic-otel-php/pull/227))
- Add release notes files (PR [#218](https://github.com/elastic/elastic-otel-php/pull/218))
- Fixed packages build script and static checks ([#216](https://github.com/elastic/elastic-otel-php/issues/216)) (PR [#220](https://github.com/elastic/elastic-otel-php/pull/220))
- Update EDOT links (PR [#212](https://github.com/elastic/elastic-otel-php/pull/212))

## 1.0.0 [edot-php-1.0.0-release-notes]

### Features and enhancements [edot-php-1.0.0-features-enhancements]

- OTLP protobuf built-in native serialization (PR [#198](https://github.com/elastic/elastic-otel-php/pull/198)).
- Moved EDOT PHP documentation to elastic/opentelemetry (PR [#197](https://github.com/elastic/elastic-otel-php/pull/197)).

## 0.4.0 [edot-php-0.4.0-release-notes]

### Features and enhancements [edot-php-0.4.0-features-enhancements]

- Inferred spans ([#124](https://github.com/elastic/elastic-otel-php/issues/124)) (PR [#152](https://github.com/elastic/elastic-otel-php/pull/152)).
- Improved OTel to Elatic log writer ([#151](https://github.com/elastic/elastic-otel-php/issues/151)) (PR [#154](https://github.com/elastic/elastic-otel-php/pull/154)).
- Dependency composer autoloader guard to force use of EDOT delivered code ([#64](https://github.com/elastic/elastic-otel-php/issues/64)) (PR [#165](https://github.com/elastic/elastic-otel-php/pull/165)).

### Fixes [edot-php-0.4.0-fixes]

- Removed HTTP related attributes from transaction span for CLI script (PR [#153](https://github.com/elastic/elastic-otel-php/pull/153)).
- Included class name into inferred span name (PR [#190](https://github.com/elastic/elastic-otel-php/pull/190)).
- Fixed "tools/build/build_native.sh" implementation of "--conan_user_home"  (PR [#180](https://github.com/elastic/elastic-otel-php/pull/180))
- Fixed calling of original compile function ([#64](https://github.com/elastic/elastic-otel-php/issues/64)) (PR [#170](https://github.com/elastic/elastic-otel-php/pull/170)).
- Fixed error handler when executor is not started  (PR [#159](https://github.com/elastic/elastic-otel-php/pull/159)).
- Fixed supported PHP versions in post-install script  (PR [#163](https://github.com/elastic/elastic-otel-php/pull/163)).
- Fixed inferred spans (PR [#168](https://github.com/elastic/elastic-otel-php/pull/168)).
- Passing fully formatted log to syslog (PR [#172](https://github.com/elastic/elastic-otel-php/pull/172)).

### Other [edot-php-0.4.0-other]

- Added infra/basic component tests  (PR [#120](https://github.com/elastic/elastic-otel-php/pull/120)).
- CI for component tests  (PR [#169](https://github.com/elastic/elastic-otel-php/pull/169)).
- Added component test for Inferred Spans feature  (PR [#182](https://github.com/elastic/elastic-otel-php/pull/182)).
- Run OpenTelemetry Instrumentations tests with EDOT ([#146](https://github.com/elastic/elastic-otel-php/issues/146)) ([#160](https://github.com/elastic/elastic-otel-php/issues/160)) (PR [#160](https://github.com/elastic/elastic-otel-php/pull/160)).
- Debug option ELASTIC_OTEL_DEBUG_PHP_HOOKS_ENABLED to log data from all instrumented hooks (PR [#155](https://github.com/elastic/elastic-otel-php/pull/155))
- Implemented PDOAutoInstrumentationTest (PR [#192](https://github.com/elastic/elastic-otel-php/pull/192)).
- Tests of instrumentation of functions/methods in namespace (PR [#167](https://github.com/elastic/elastic-otel-php/pull/167)).
- Added testing for "has-remote-parent" to curl auto-instrumentation component test (PR [#187](https://github.com/elastic/elastic-otel-php/pull/187)).
- Added supported versions of instrumented frameworks  (PR [#166](https://github.com/elastic/elastic-otel-php/pull/166)).
- Added supported technologies docs, updated limitations ([#148](https://github.com/elastic/elastic-otel-php/issues/148)) ([#164](https://github.com/elastic/elastic-otel-php/issues/164)) (PR [#164](https://github.com/elastic/elastic-otel-php/pull/164)).
- Troubleshooting guide and updated configuration guide ([#148](https://github.com/elastic/elastic-otel-php/issues/148)) ([#162](https://github.com/elastic/elastic-otel-php/issues/162)) (PR [#162](https://github.com/elastic/elastic-otel-php/pull/162)).
- Added missing step to the development guide for adding or removing PHP version support (PR [#161](https://github.com/elastic/elastic-otel-php/pull/161)).

## 0.3.0 [edot-php-0.3.0-release-notes]

### Features and enhancements [edot-php-0.3.0-features-enhancements]

- Added support for PHP 8.4 ([#130](https://github.com/elastic/elastic-otel-php/issues/130)) (PR [#132](https://github.com/elastic/elastic-otel-php/pull/132)).
- Drop PHP 8.0 support due to end of life and lack of security updates ([#128](https://github.com/elastic/elastic-otel-php/issues/128)) (PR [#129](https://github.com/elastic/elastic-otel-php/pull/129)).
- Automatic transaction span with configurable grouping ([#125](https://github.com/elastic/elastic-otel-php/issues/125))  (PR [#126](https://github.com/elastic/elastic-otel-php/pull/126)).
- Enabled curl auto instrumentation ([#121](https://github.com/elastic/elastic-otel-php/issues/121)) (PR [#121](https://github.com/elastic/elastic-otel-php/pull/121)).
- Enabled MySQLi instrumentation ([#135](https://github.com/elastic/elastic-otel-php/issues/135)) (PR [#145](https://github.com/elastic/elastic-otel-php/pull/145)).
- Debug mode to instrument all user functions ([#144](https://github.com/elastic/elastic-otel-php/issues/144)) (PR [#144](https://github.com/elastic/elastic-otel-php/pull/144)).
- Selective logging level per feature ([#103](https://github.com/elastic/elastic-otel-php/issues/103)) (PR [#112](https://github.com/elastic/elastic-otel-php/pull/112)).
- Forced OTLP Exporter to send customized EDOT User-Agent header ([#123](https://github.com/elastic/elastic-otel-php/issues/123))  (PR [#133](https://github.com/elastic/elastic-otel-php/pull/133)).

### Fixes [edot-php-0.3.0-fixes]

- Don't throw exception if instrumented function is missing ([#142](https://github.com/elastic/elastic-otel-php/issues/142)) (PR [#142](https://github.com/elastic/elastic-otel-php/pull/142)).

### Other [edot-php-0.3.0-other]

- Added static check and GitHub workflow for it ([#137](https://github.com/elastic/elastic-otel-php/issues/137)) (PR [#137](https://github.com/elastic/elastic-otel-php/pull/137)).
- Autoloader for Elastic classes ([#115](https://github.com/elastic/elastic-otel-php/issues/115)), Use EDOT logging in OTel logging ([#116](https://github.com/elastic/elastic-otel-php/issues/116)) (PR [#117](https://github.com/elastic/elastic-otel-php/pull/117)).
- Implemented automatic github release notes generator and changlog helper script ([#122](https://github.com/elastic/elastic-otel-php/issues/122)) (PR [#127](https://github.com/elastic/elastic-otel-php/pull/127)).
- Moved ignore platform requirements from build script to composer file. ([#143](https://github.com/elastic/elastic-otel-php/issues/143)) (PR [#143](https://github.com/elastic/elastic-otel-php/pull/143)).
- Adapted code to assume .php.template files converted to .php ([#138](https://github.com/elastic/elastic-otel-php/issues/138)) (PR [#138](https://github.com/elastic/elastic-otel-php/pull/138)).
- Switch ARM64 build from qemu to native runner ([#108](https://github.com/elastic/elastic-otel-php/issues/108))  (PR [#111](https://github.com/elastic/elastic-otel-php/pull/111)).
- Update toolset to latest gcc and conan ([#108](https://github.com/elastic/elastic-otel-php/issues/108)) (PR [#110](https://github.com/elastic/elastic-otel-php/pull/110)).

## 0.2.0 [edot-php-0.2.0-release-notes]

### Features and enhancements [edot-php-0.2.0-features-enhancements]

- Asynchronous (background) transport for traces, logs and metrics ([#101](https://github.com/elastic/elastic-otel-php/issues/101)) (PR [#102](https://github.com/elastic/elastic-otel-php/pull/102)).
- Timeout after which the asynchronous (background) transfer will interrupt data transmission during process termination ([#106](https://github.com/elastic/elastic-otel-php/issues/106)) (PR [#107](https://github.com/elastic/elastic-otel-php/pull/107)).
- Improved documentation.

## 0.1.0 [edot-php-0.1.0-release-notes]

Initial alpha release.
