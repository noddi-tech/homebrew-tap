# 🚗 Noddi & Dekkfix in your terminal

Book a tire change, check your tire hotel or move a visit, without opening a
browser. This is the public Homebrew tap for the **`noddi`**, **`dekkfix`** and **`navio`**
commands. No GitHub account needed. ✨

## 📦 Install

**🍺 macOS and Linux (Homebrew)**

```bash
brew install noddi-tech/tap/noddi
brew install noddi-tech/tap/dekkfix   # if you are a Dekkfix customer
```

👷 Working at Navio or a partner? `brew install noddi-tech/tap/navio` gives
you the `navio` command, with the same commands plus staff tools.

**🪟 Windows (Scoop)**

```powershell
scoop bucket add noddi https://github.com/noddi-tech/scoop-bucket
scoop install noddi/noddi
scoop install noddi/navio   # Navio staff and partners
```

**🐧 Debian and Ubuntu (apt)**

```bash
curl -fsSL https://europe-north1-apt.pkg.dev/doc/repo-signing-key.gpg \
  | sudo gpg --dearmor -o /usr/share/keyrings/noddi-apt.gpg
echo 'deb [signed-by=/usr/share/keyrings/noddi-apt.gpg] https://europe-north1-apt.pkg.dev/projects/noddi-prod apt-public-en1 main' \
  | sudo tee /etc/apt/sources.list.d/noddi.list
sudo apt-get update
sudo apt-get install -y noddi   # or dekkfix, or navio
```

## 🔐 Sign in

```bash
noddi auth login            # opens your browser
noddi auth login --device   # no browser here? approve with a code on your phone
noddi auth status
```

Sign in with your phone number, a passkey, or email and password, just like
in the app. 🔒 The command never sees your password: never type it in the
terminal.

## 🛠️ What you can do

The examples use `noddi`; `dekkfix` works the same way.

```bash
# 🚙 Your cars and addresses
noddi car add AB12345
noddi car list
noddi address list

# 🔎 What can be done for this car, and when?
noddi service options --address 123 --plate AB12345
noddi delivery-window list --address 123 --service 11

# 💸 Price it first, with your discounts and coupons
noddi coupon check VINTER26
noddi booking quote --address 123 --car AB12345:11 --window 456 \
  --starts-at 2026-12-01T08:00:00+01:00 --ends-at 2026-12-01T10:00:00+01:00

# 📅 Book, move or cancel
noddi booking create --address 123 --car AB12345:11 --window 456 \
  --starts-at 2026-12-01T08:00:00+01:00 --ends-at 2026-12-01T10:00:00+01:00
noddi booking list
noddi booking cancel 789

# 🛞 Tires in storage
noddi wheel-storage list

# 🏪 Prefer a garage? Find one with free time
noddi station garages
```

Every command answers in JSON, so it works well in scripts and with AI
assistants. Changes ask for confirmation first; add `--yes` to skip that in a
script. Add `--help` to any command to see its options. 💡

## 🔄 Keep it up to date

```bash
brew upgrade noddi
```

`noddi update` tells you the right command for how you installed it.

## 🙋 Need help?

Contact Noddi customer service through the app or at
[noddi.no](https://noddi.no), or Dekkfix at [dekkfix.no](https://dekkfix.no).

---

<sub>🏗️ The source lives in a private repository. Each release attaches the
binaries to a `navio-cli-<version>` release here, and the
[`update-formula`](.github/workflows/update-formula.yml) workflow sets the
formula's version and checksums from it.</sub>
