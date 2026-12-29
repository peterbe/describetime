# describetime

Example use:

```text
➜ describetime December 31, 1969 at 7:00:00 PM EST
IN LONG FORMAT     December 31, 1969 at 7:00:00 PM EST in Eastern Standard Time
IN SHORT FORMAT    12/31/69, 7:00 PM in EST
DISTANCE           57 years ago
IN ISO FORMAT      1970-01-01T00:00:00.000Z
IN RFC3339 FORMAT  1969-12-31T19:00:00-05:00
IN RFC7231 FORMAT  Thu, 01 Jan 1970 00:00:00 GMT
```

or, interactive:

```text
➜ describetime
✔ Enter a date time value: asdasd
That's not a valid date
✔ Do you want to try again? Yes
✔ Enter a date time value: December 31, 1969 at 7:00:00 PM EST
IN LONG FORMAT     December 31, 1969 at 7:00:00 PM EST in Eastern Standard Time
IN SHORT FORMAT    12/31/69, 7:00 PM in EST
DISTANCE           57 years ago
IN ISO FORMAT      1970-01-01T00:00:00.000Z
IN RFC3339 FORMAT  1969-12-31T19:00:00-05:00
IN RFC7231 FORMAT  Thu, 01 Jan 1970 00:00:00 GMT
```

Wrote a blog post about this CLI on my blog:

<https://www.peterbe.com/plog/describetime>

## Upgrade

If you have a previous install of `describetime` you can upgrade by running:

```sh
describetime upgrade
```

## Install

Run this in a terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/peterbe/describetime/main/install.sh | bash
```

The [`install.sh`](install.sh) script:

1. Figures out your operating system and CPU architecture (e.g. macOS on
   Apple Silicon → `describetime-darwin-arm64`, Linux on Intel/AMD → `describetime-linux-x64`).
2. Looks up the latest version on
   [GitHub releases](https://github.com/peterbe/describetime/releases).
3. Downloads the matching binary to `~/bin/describetime` and makes it executable,
   creating `~/bin/` if it doesn't already exist.
4. If `~/bin` isn't already on your `$PATH`, appends
   `export PATH="$HOME/bin:$PATH"` to your shell config (`~/.zshrc`,
   `~/.bashrc`/`~/.bash_profile`, or `~/.profile`).

New terminals will find `describetime` automatically. In the terminal where you ran
the installer, run the `source ...` command it prints (or just open a new
terminal).

To upgrade, run `describetime upgrade`. To uninstall, delete `~/bin/describetime`.

If you'd rather read the script before running it:

```sh
curl -fsSL https://raw.githubusercontent.com/peterbe/describetime/main/install.sh -o install.sh
less install.sh
bash install.sh
```

## Dev

```sh
just install
just dev
```

and then run, in another terminal:

```sh
./out/describetime October 11, 2026 at 11:23:00 AM EDT
```
