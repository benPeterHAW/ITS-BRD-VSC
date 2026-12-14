### What the Problem Was

* **Windows line endings (`CRLF` / `\r`)** in the shell scripts (`createNewProjectASM.sh` and `createGenericProject.sh`).
* In `createNewProjectASM.sh`, trailing `\r` characters broke script parsing and caused the `syntax error: unexpected end of file` at line 11.
* In `createGenericProject.sh`, a trailing `\r` on `#!/bin/bash` caused Linux to look for `/bin/bash\r` instead of `/bin/bash`, triggering `cannot execute: required file not found`.
* Initially, running `./createNewProjectASM` also missed the `.sh` extension.

### What You Changed

* Stripped trailing `\r` (`^M`) characters from `createNewProjectASM.sh` and `createGenericProject.sh` using `sed -i 's/\r$//' ...` (converting `CRLF` to `LF`).
* Verified script syntax with `bash -n` and checked the shebang line with `cat -A`.
* Ran `./createNewProjectASM.sh` (with or without a project name argument) from the `bin` directory.

