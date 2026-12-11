---
navigation_title: Supported Technologies
description: Supported technologies for the Elastic Distribution of OpenTelemetry PHP.
applies_to:
  stack:
  serverless:
    observability:
  product:
    edot_php: ga
products:
  - id: cloud-serverless
  - id: observability
  - id: edot-sdk
---

# Technologies supported by EDOT PHP

EDOT PHP is a [distribution](https://opentelemetry.io/docs/concepts/distributions/) of OpenTelemetry PHP. It inherits all the [supported](opentelemetry://reference/compatibility/nomenclature.md) technologies of the OpenTelemetry PHP.

:::{note} - Understanding auto-instrumentation scope

Auto-instrumentation automatically captures telemetry for the frameworks and libraries listed on this page. However, it cannot instrument:

- Custom or proprietary frameworks and libraries
- Closed-source components without instrumentation support
- Application-specific business logic

If your application uses technologies not covered by auto-instrumentation, you have two options:

1. **Native OpenTelemetry support** — Some frameworks and libraries include built-in OpenTelemetry instrumentation provided by the vendor.
2. **Manual instrumentation** — Use the [OpenTelemetry API](https://opentelemetry.io/docs/languages/php/instrumentation/) to add custom spans, metrics, and logs for unsupported components.
:::

## EDOT Collector and Elastic Stack versions

EDOT PHP sends data through the OpenTelemetry protocol (OTLP). While OTLP ingest works with later 8.16+ versions of the EDOT Collector, for full support use either [EDOT Collector](elastic-agent://reference/edot-collector/index.md) versions 9.x or [{{serverless-full}}](docs-content://deploy-manage/deploy/elastic-cloud/serverless.md) for OTLP ingest.

:::{note}
Ingesting data from EDOT SDKs through EDOT Collector 9.x into Elastic Stack versions 8.18+ is supported.
:::

Refer to [EDOT SDKs compatibility](opentelemetry://reference/compatibility/sdks.md) for support details.

## PHP versions

- {applies_to}`edot_php: ga 1.11.0` EDOT PHP supports PHP versions 8.2 to 8.6.
- {applies_to}`edot_php: ga =1.10.0` EDOT PHP supports PHP versions 8.2 to 8.5.
- {applies_to}`edot_php: ga 1.0.0-1.9.2` EDOT PHP supports PHP versions 8.1 to 8.5.

Unlike the OpenTelemetry PHP agent, EDOT PHP supports extension-level instrumentation starting from the oldest PHP version that it supports. This allows you to capture detailed traces from libraries such as cURL, PDO, and MySQLi.

## Supported PHP SAPIs

The following SAPIs are supported:

- php-cli
- php-fpm
- php-cgi/fcgi
- mod_php (prefork)

EDOT PHP supports all popular variations of using PHP in combination with a web server, such as Apache with mod_php, Apache with php_fpm or cgi, NGINX with php_fpm or cgi, and others.

## Supported operating systems

The following operating systems are supported:
- Linux
   - Architectures: x86_64 and ARM64
   - glibc-based systems: Packages available as DEB and RPM
   - musl libc-based systems (Alpine Linux): Packages available as APK

## Instrumented frameworks

The following frameworks are supported:

- Laravel `6.x` to `13.x`
- Slim `4.x`

## Instrumented libraries

The following libraries are supported:

- Curl versions:
  - {applies_to}`edot_php: ga 1.11.0` 8.2 to 8.6
  - {applies_to}`edot_php: ga =1.10.0` 8.2 to 8.5
  - {applies_to}`edot_php: ga 1.0.0-1.9.2` 8.1 to 8.5
- HTTP Async (php-http/httplug) version 2.x
- MySQLi versions:
  - {applies_to}`edot_php: ga 1.11.0` 8.2 to 8.6
  - {applies_to}`edot_php: ga =1.10.0` 8.2 to 8.5
  - {applies_to}`edot_php: ga 1.0.0-1.9.2` 8.1 to 8.5
- PDO versions:
  - {applies_to}`edot_php: ga 1.11.0` 8.2 to 8.6
  - {applies_to}`edot_php: ga =1.10.0` 8.2 to 8.5
  - {applies_to}`edot_php: ga 1.0.0-1.9.2` 8.1 to 8.5
- PSR-18 HTTP Client (`psr/http-client`)

## Instrumentations

The following instrumentations are included in EDOT PHP.

| Name  | Included from EDOT PHP version | Link to packagist.org |
| ----- | ------------------------------ | --------------------- |
| curl | 1.0 | [open-telemetry/opentelemetry-auto-curl](https://packagist.org/packages/open-telemetry/opentelemetry-auto-curl) |
| http-async-client | 1.0 | [open-telemetry/opentelemetry-auto-http-async](https://packagist.org/packages/open-telemetry/opentelemetry-auto-http-async) |
| laravel | 1.0 | [open-telemetry/opentelemetry-auto-laravel](https://packagist.org/packages/open-telemetry/opentelemetry-auto-laravel) |
| mysqli | 1.0 | [open-telemetry/opentelemetry-auto-mysqli](https://packagist.org/packages/open-telemetry/opentelemetry-auto-mysqli) |
| pdo | 1.0 | [open-telemetry/opentelemetry-auto-pdo](https://packagist.org/packages/open-telemetry/opentelemetry-auto-pdo) |
| postgresql | 1.2 | [open-telemetry/opentelemetry-auto-postgresql](https://packagist.org/packages/open-telemetry/opentelemetry-auto-postgresql) |
| psr18 | 1.7.0 | [open-telemetry/opentelemetry-auto-psr18](https://packagist.org/packages/open-telemetry/opentelemetry-auto-psr18) |
| slim | 1.0 | [open-telemetry/opentelemetry-auto-slim](https://packagist.org/packages/open-telemetry/opentelemetry-auto-slim) |


## Included metrics packages

```{applies_to}
product:
  edot_php: ga 1.8.0
```

| Included from EDOT PHP version | Package | Emitted metrics |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------------- | ---------------------------------------- |
| 1.8.0 | [open-telemetry/opentelemetry-metrics-runtime](https://packagist.org/packages/open-telemetry/opentelemetry-metrics-runtime) | PHP memory usage, GC cycles, peak memory |

## Additional features and improvements
### Truly zero-config auto-instrumentation

Unlike the OpenTelemetry PHP agent, EDOT PHP works fully automatically. There is no need to modify your application code, add Composer packages, or adjust deployment scripts. Once the system package is installed, EDOT PHP automatically detects your application and injects the instrumentation code at runtime, without requiring manual integration.

### Automatic Root/Transaction Span

EDOT PHP automatically creates the root span for each incoming request, providing a consistent entry point for trace data without requiring manual instrumentation.

### Root/Transaction Span URL Grouping

Transaction spans are grouped by URL patterns to reduce cardinality and improve readability in dashboards and trace views.

### Inferred Spans

```{applies_to}
product: preview
```

EDOT PHP automatically detects and generates spans for common operations like database queries or HTTP calls, even when no manual instrumentation is present.

### Attribute-based instrumentation

```{applies_to}
product:
  edot_php: ga 1.7.0
```

EDOT PHP can automatically create spans from PHP attributes (`#[WithSpan]`, `#[SpanAttribute]`) without writing instrumentation code. This feature is deactivated by default. Activate it by setting `OTEL_PHP_ATTR_HOOKS_ENABLED=true`. For details, refer to [Attribute-based instrumentation](attribute-instrumentation.md).

### PHP runtime metrics

```{applies_to}
product:
  edot_php: ga 1.8.0
```

EDOT PHP automatically exports PHP runtime metrics — memory usage, garbage collection cycles, and peak memory — via the native async OTLP transport. EDOT PHP requires no configuration to emit these metrics. It starts exporting as soon as it loads.

### Asynchronous data sending

Telemetry data is sent in the background to avoid impacting application performance. This ensures minimal latency and efficient resource usage.

:::{note}
EDOT PHP supports background data transmission (non-blocking export), but only when the exporter is set to `http/protobuf` (OTLP over HTTP), which is the default configuration.
If you change the exporter or the transport protocol, for example to gRPC or another format, telemetry will be sent synchronously, potentially impacting request latency.
:::