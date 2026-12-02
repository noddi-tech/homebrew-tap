# Noddi and Dekkfix command line

Public Homebrew tap for the `noddi` and `dekkfix` commands: sign in and
manage your car-service bookings from a terminal. No GitHub account needed.

```bash
brew install noddi-tech/cli/noddi
brew install noddi-tech/cli/dekkfix
```

Then sign in. The first command opens the browser; the second prints a code
to approve on another device.

```bash
noddi auth login
noddi auth login --device
```

Upgrade with `brew upgrade noddi`.

Other platforms:

- Windows (Scoop): `scoop bucket add noddi https://github.com/noddi-tech/scoop-cli`,
  then `scoop install noddi/noddi` or `scoop install noddi/dekkfix`.
- Debian and Ubuntu (apt):

  ```bash
  curl -fsSL https://europe-north1-apt.pkg.dev/doc/repo-signing-key.gpg \
    | sudo gpg --dearmor -o /usr/share/keyrings/noddi-apt.gpg
  echo 'deb [signed-by=/usr/share/keyrings/noddi-apt.gpg] https://europe-north1-apt.pkg.dev/projects/noddi-prod apt-public-en1 main' \
    | sudo tee /etc/apt/sources.list.d/noddi.list
  sudo apt-get update
  sudo apt-get install -y noddi
  ```

## How releases get here

The source lives in a private repository. Its release workflow builds the
binaries, attaches them to a `navio-cli-<version>` release in this
repository, and sends `update-formula`. [`update-formula.yml`](.github/workflows/update-formula.yml)
then sets the formula's version and checksums from that release.
