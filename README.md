# Homebrew tap

## nanokern

Run isolated Linux workloads and agent sessions on Apple silicon Macs.

```sh
brew install tjorvi/tap/nanokern
nanokern doctor
```

The formula installs the signed Swift runner and the nanoagent MCP server.
Borderguard and its catalog are private to the installation.

Point your MCP client at `nanoagent mcp`. The first session pulls the guest
runtime and requested CLI. Use `nanoagent pull` to prefetch both or
`nanoagent mcp --no-pull` to disable downloads. Live agents require
[host policy and login](https://github.com/tjorvi/nanokern/blob/v0.1.8/docs/agent-workflows.md#host-configuration).
Run `nanoagent login codex` or `nanoagent login claude` to sign in through your browser.
The standalone `nanokern workload` command still requires
[separate guest data](https://github.com/tjorvi/nanokern/blob/v0.1.8/README.md#build-a-local-tap-for-development).
