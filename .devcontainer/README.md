# Lean 4 Dev Container

Open this repository in VS Code using the Dev Containers extension. The container
uses Ubuntu 24.04 and installs the dependencies documented in `doc/make`.

On first creation, the container runs:

````bash
cmake --preset dev-release
````

Build Lean with:

````bash
make -C build/release -j$(nproc)
````

After the first successful build, configure elan for the local stage binaries:

````bash
bash .devcontainer/setup-elan.sh
````

This links `lean4` to `build/release/stage1`, links `lean4-stage0` to
`build/release/stage0`, and sets elan directory overrides so `src/` uses stage0
while the rest of the repository uses stage1.
