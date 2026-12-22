# Homebrew tap

## nanokern

Run isolated Linux workloads and agent sessions on Apple silicon Macs.

```sh
brew install tjorvi/tap/nanokern
nanokern doctor
```

The formula installs the signed Swift runner and the nanoagent MCP server.
Borderguard and its catalog are private to the installation. Workloads and
agent sessions require [separate guest data](https://github.com/tjorvi/nanokern/blob/v0.1.2/README.md#install-with-homebrew).
