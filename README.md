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
