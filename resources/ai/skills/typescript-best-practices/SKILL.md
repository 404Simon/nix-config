---
name: typescript-best-practices
description: TypeScript rules for types, narrowing, and boundaries. Use when writing or reviewing .ts or .tsx files.
---

# TypeScript best practices

Apply the type-system-discipline skill first.

- **Variants.** Use discriminated unions with one discriminant name, such as `kind`.
- **Exhaustiveness.** End a switch over a union with `default: return value satisfies never`, or without `return` in a void switch.
- **External data.** Type it `unknown` and parse it with the repo's schema library. Infer the type from the schema, such as `z.infer`. Do not add a schema library for one guard.
- **No `any`, `as`, or `!`.** Fix the type that forces them. `as const` is fine. Use `satisfies` to check a literal without widening it.
- **Narrowing.** Prefer the discriminant, then `in`, then `typeof` or `instanceof`, then a type guard. A guard must verify everything it claims.
- **Branded types.** Use `string & { readonly __brand: "UserId" }` for ids that could be mixed up. Create them only through a type guard or parser.
- **Non-empty arrays.** Use `[T, ...T[]]` only where `T[]` would force a `!` or an impossible throw.
- **Derived types.** Use `Pick`, `Omit`, `ReturnType`, `Awaited`, or `typeof` before declaring a new type.
- **Arguments.** Pass an object when positional arguments could be swapped. Skip this on hot paths.
- **Tests.** Mock only what you cannot run locally.
- **Logging.** Use the repo's structured logger, not `console.log`.
