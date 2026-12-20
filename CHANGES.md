# Changes in this revision

- Moved the Terraform out of README.md into real files (`versions.tf`, `variables.tf`, `main.tf`, `outputs.tf`).
- Removed the hardcoded username and password. AWS now generates the master password and stores it
  in Secrets Manager, so no password is in the code or the Terraform state.
- Updated the engine from `oracle-se` (retired) to `oracle-se2` with `license-included`.
- Turned on storage encryption, turned off public access, and set seven days of backups with a
  final snapshot on destroy.
- Added a `.gitignore` so state files and variable files are never committed.

Note: the old example credentials remain in this repository's git history. If they were ever
used on a real instance, change them there.
