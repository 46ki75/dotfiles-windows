# Contributing

- Keep Windows configuration in `home/`. Put repository documentation and tooling outside it. The Unix repository is independent.
- Prefer regular files. Edit `home/AGENTS.md` once for all four agent integrations; their `.tmpl` files [include](https://www.chezmoi.io/reference/templates/functions/include/) it instead of using symlinks.
- Add individual settings files, not entire application data directories. Review `git diff --cached` for credentials, machine-specific paths, and generated state.

From the repository root on Windows, check `chezmoi --source . managed` and `chezmoi --source . apply --dry-run --verbose`. Test the affected application before committing.

On macOS or Linux, [the ignore rule](home/.chezmoiignore) should leave `chezmoi --source . managed` empty. To preview Windows paths without deploying anything:

```sh
chezmoi --source . --override-data '{"chezmoi":{"os":"windows"}}' managed
```

This overrides template data only. It does not emulate Windows.
