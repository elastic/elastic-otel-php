---
navigation_title: Attribute-based instrumentation
description: Create spans automatically using PHP 8 attributes with the Elastic Distribution of OpenTelemetry PHP (EDOT PHP).
applies_to:
  stack:
  serverless:
    observability:
  product:
    edot_php: ga 1.7.0
products:
  - id: cloud-serverless
  - id: observability
  - id: edot-sdk
---

# Attribute-based instrumentation

EDOT PHP supports automatic span creation using PHP attributes. Annotate methods or functions with `#[WithSpan]` to create spans without writing instrumentation code manually.

## Prerequisites

- {applies_to}`edot_php: ga 1.10.0` PHP 8.2 or later.
- {applies_to}`edot_php: ga 1.7.0-1.9.2` PHP 8.1 or later.
- `open-telemetry/api` package installed in your application.
- `OTEL_PHP_ATTR_HOOKS_ENABLED=true` set in the environment (deactivated by default).

## Activate

Attribute-based instrumentation is deactivated by default. Enable it using either an environment variable or the `php.ini` file:

::::{tab-set}

:::{tab-item} Environment variable (preferred)
```bash
export OTEL_PHP_ATTR_HOOKS_ENABLED=true
```
:::

:::{tab-item} Environment variable (deprecated)
```bash
export ELASTIC_OTEL_ATTR_HOOKS_ENABLED=true
```
:::

:::{tab-item} php.ini (preferred)
```ini
opentelemetry_distro.attr_hooks_enabled=true
```
:::

:::{tab-item} php.ini (deprecated)
```ini
elastic_otel.attr_hooks_enabled=true
```
:::

::::

## Basic usage

```php
use OpenTelemetry\API\Instrumentation\WithSpan;

class OrderService
{
    #[WithSpan]
    public function processOrder(int $orderId): string
    {
        // A span named "OrderService::processOrder" is created automatically.
        return "processed-{$orderId}";
    }
}
```

## `#[WithSpan]` options

```php
#[WithSpan(
    span_name: 'custom.span.name',          // default: "ClassName::methodName"
    span_kind: SpanKind::KIND_SERVER,        // default: KIND_INTERNAL
    attributes: ['key' => 'value'],          // static attributes added to the span
)]
```

All arguments are optional. You can pass them positionally or by name.

```php
// Positional
#[WithSpan('payment.charge', SpanKind::KIND_CLIENT, ['db.system' => 'redis'])]

// Named — any subset
#[WithSpan(span_kind: SpanKind::KIND_PRODUCER)]
#[WithSpan(span_name: 'message.publish', span_kind: SpanKind::KIND_PRODUCER)]
```

## Capturing parameter values with `#[SpanAttribute]`

Add `#[SpanAttribute]` to function parameters to include their runtime values as span attributes:

```php
use OpenTelemetry\API\Instrumentation\WithSpan;
use OpenTelemetry\API\Instrumentation\SpanAttribute;

class UserService
{
    #[WithSpan]
    public function createUser(
        #[SpanAttribute] string $username,               // attribute key = "username"
        string                  $password,               // not captured
        #[SpanAttribute('user.email')] string $email,   // attribute key = "user.email"
    ): int {
        // ...
    }
}
```

## Capturing property values with `#[SpanAttribute]`

Apply `#[SpanAttribute]` to class properties to capture their value at the time the method is called:

```php
class InvoiceService
{
    #[SpanAttribute]
    public string $customerId = '';

    #[SpanAttribute('invoice.currency')]
    public string $currency = 'EUR';

    #[WithSpan('invoice.generate')]
    public function generate(): string
    {
        // Span attributes include: customerId, invoice.currency
    }
}
```

## Exception recording

If the annotated method throws an exception, the span automatically records it and sets status to `ERROR`. The exception propagates normally.

```php
#[WithSpan]
public function riskyOperation(): void
{
    throw new \RuntimeException('something went wrong');
    // Span is ended with STATUS_ERROR and exception event attached.
}
```

## Nested spans

Calling one `#[WithSpan]` method from another creates nested spans automatically:

```php
class Pipeline
{
    #[WithSpan('pipeline.run')]
    public function run(): void
    {
        $this->step1(); // child span: "pipeline.step1"
        $this->step2(); // child span: "pipeline.step2"
    }

    #[WithSpan('pipeline.step1')]
    private function step1(): void {}

    #[WithSpan('pipeline.step2')]
    private function step2(): void {}
}
```

## Standalone functions

`#[WithSpan]` works on standalone functions, not only methods:

```php
#[WithSpan('compute.result')]
function computeResult(#[SpanAttribute] int $input): int
{
    return $input * 2;
}
```

## Rules [edot-php-attribute-rules]

```{applies_to}
product:
  edot_php: ga 1.11.0
```

The following rules apply to `#[WithSpan]` and `#[SpanAttribute]`:

- **Interfaces.** `#[WithSpan]` and `#[SpanAttribute]` on an interface method apply to the methods that implement it. EDOT PHP uses the interfaces of the class that declares the method. A subclass that inherits a method from a parent that doesn't implement the interface gets no span when only the subclass implements the interface. The `opentelemetry-php-instrumentation` extension has the same limitation. An attribute that EDOT PHP inherits for a parameter the implementation doesn't declare (for example, when the implementation is variadic) needs an explicit name, such as `#[SpanAttribute('name')]`.
- **Values.** `#[SpanAttribute]` records only strings, integers, floats, booleans, and arrays. EDOT PHP skips `null`, objects, and closures. EDOT PHP passes the entries of `WithSpan(attributes: [...])` on as they are and ignores entries with an integer key, such as `['a', 'b']`. EDOT PHP records a by-reference parameter with its value at the time of the call.
- **Names.** The name of `#[SpanAttribute]` must be a non-empty string. If you leave it out, EDOT PHP uses the parameter or property name. Any other name, such as an empty one or a constant that EDOT PHP can't evaluate, drops the attribute. A numeric name (`'123'`) stays a string key in the array that the handler gets. PHP code looks up such a key as an integer, so `isset($attributes['123'])` doesn't find it. You only see it when you iterate over the array.
- **Variadic parameters.** `#[SpanAttribute]` on a variadic parameter records its first argument.
- **Evaluating arguments.** EDOT PHP evaluates attribute arguments that are constant expressions (`SomeClass::CONST`, `new`) at run time. It evaluates the name, the kind, and the names of `#[SpanAttribute]` once per function in a request, and the `attributes` of `#[WithSpan]` on every call. An exception or `exit()` in this code never reaches the application. EDOT PHP logs it and skips the attribute.
- **Properties.** EDOT PHP reads `#[SpanAttribute]` on a property from `$this` when the method is called. It doesn't record static properties, or a private property of a parent class when a subclass declares the method. Reading a property runs `__get()` or a property `get` hook, so any output or logging in them happens on every call of the method.
- **Handlers.** An exception that the `#[WithSpan]` handlers throw doesn't reach the application. EDOT PHP logs the first exception of `pre()` and the first of `post()` for a function. It drops later ones for that function in the request without a log line.
- **Together with `hook()`.** A function can have `#[WithSpan]` and hooks that you register with `hook()`. EDOT PHP creates the `#[WithSpan]` span after the pre hooks and ends it before the post hooks. Post hooks run in reverse order of their registration.

## Standard span attributes

Every `#[WithSpan]` span includes these attributes from the declaration site:

| Attribute | Value |
| --- | --- |
| `code.function` | Function or method name |
| `code.namespace` | Class name (empty for standalone functions) |
| `code.filepath` | Source file path |
| `code.lineno` | Line number of the declaration |

## Compatibility

`#[WithSpan]` and `#[SpanAttribute]` are the same PHP attributes used by the official [opentelemetry-php-instrumentation](https://github.com/open-telemetry/opentelemetry-php-instrumentation) extension. Applications already using that extension can activate this feature without code changes.
