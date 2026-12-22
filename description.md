Красное в main на Linux: docker build .

The test `docker build .` is red in main on the Machine lab (Linux), on commit 181f70bab11f980d53d855f0c09719560d2e493f.

Runs on that Machine saw it red, then ran it alone on main: red there too. Until it is fixed, those Runs do not count it as theirs.

Test command: `docker build .`

Criteria:
1. `docker build .` passes on Linux.
2. The test still checks what it checked: fix the cause, not the test.

Output on main:

```text
ERROR: permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Head "http://%2Fvar%2Frun%2Fdocker.sock/_ping": dial unix /var/run/docker.sock: connect: permission denied
```