---
name: type-system-discipline
description: Make the compiler reject invalid states. Use when designing types or function signatures in any statically typed language.
---

# Type system discipline

- **Illegal states.** Model variants as a tagged union, not as flags and optional fields. Handle every variant.
- **Distinct meanings.** Give two values that share a primitive type but mean different things their own types.
- **External data.** Parse it once at the boundary into a typed model, then trust the type inside.
- **Existing schemas.** Derive types from the schema that owns the shape. Never write a parallel type by hand.

In TypeScript, also use the typescript-best-practices skill.
