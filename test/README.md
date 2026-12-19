# Regression checks

Run these commands from the repository root with Lua 5.4:

```sh
for file in test/*.lua; do lua "$file" || break; done
```

The fixtures exercise bridge code with dependency/native doubles. They do not start FiveM or certify installed provider versions. Some runtime files use FiveM-specific Lua syntax that stock Lua cannot compile.

CI also checks standard-Lua fixture syntax, every runtime Lua file with FiveM-aware LuaLS, release metadata and resource packaging. See [CONTRIBUTING.md](../CONTRIBUTING.md) for setup and the diagnostic-baseline policy.

User-facing contracts and integration guidance live in the [documentation](https://conceptstudio.store/docs/concept-bridge).
