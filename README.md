# POK CI image

Ubuntu 26.04 toolchain for POK CI: GCC for x86, PowerPC and SPARC;
QEMU for all three; Meson/Ninja; pinned Rust/Cargo; Java 21; Ada build
tools for Ocarina; and the formatting, Python and XML tools used by POK.

POK retains its existing pinned, cached Ocarina and OSATE/RAMSES
installers. The image does not redistribute those toolchains or copy
POK source. The independent workflow audit does not need this image.

Pull requests build the image without package write permissions. After
configuring the GHCR package, set the Actions repository variable
`PUBLISH_POK_CI=true`. Pushes to `main` then build and publish to
`ghcr.io/pok-kernel/pok-ci:sha-<commit>`. A manual dispatch on `main`
can bootstrap publication after the switch is enabled. Keep `main`
protected and require review of changes. Confirm `ci-images` has Write
package access and `pok` has Read under the package's Manage Actions
access settings. Consumer workflows should pin the manifest digest
printed by the push, not the tag.

## Specialized images

Build each image with `docker build toolchains/ocarina` or
`docker build toolchains/ramses` after authenticating to GHCR to pull
the digest-pinned base. The installers come from POK commit
`8cc4b136ad69d76197ee2041adf572a6f6f9f4ae`.

- `pok-ci-ocarina` includes the patched Ocarina 2021.1 toolchain and
  the GNAT 15 i686 cross-compiler. Ocarina's corresponding upstream
  archive, patch, and build script are in `/usr/share/ocarina-source`.
- `pok-ci-ramses` includes OSATE 2.13.0 and RAMSES
  2.0.1.202307092238 at `/opt/osate`. OSATE includes licensing and
  copyright notices in that directory. The installer records the
  upstream Eclipse p2 repositories for RAMSES and its dependencies.

Grant `pok-kernel/pok` Read separately on each private package under
**Package settings → Manage Actions access**.

## Ccache layer

Apply `toolchains/ccache/Dockerfile` to an existing image with
`docker build --build-arg BASE=ghcr.io/pok-kernel/IMAGE@sha256:DIGEST toolchains/ccache`.
Meson detects ccache for native builds. The layer also wraps the two
explicit cross compiler names without requiring ccache on developer hosts.
