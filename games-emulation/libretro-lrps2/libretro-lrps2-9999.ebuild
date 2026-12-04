# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

LIBRETRO_CORE_NAME='pcsx2'
LIBRETRO_CORE_MAKEFILE='Makefile'

inherit git-r3 libretro-core

DESCRIPTION="Libretro fork of PCSX2, a PS2 emulator"
HOMEPAGE="https://github.com/libretro/parallel-ps2"
EGIT_REPO_URI="https://github.com/libretro/parallel-ps2.git"

LICENSE="GPL-3"
SLOT="0"
IUSE="
	opengl
	vulkan
"

src_compile() {
	libretro-core_emake \
		LINK_STATIC_LIBCPLUSPLUS=0 \
		HAVE_OPENGL="$(usex opengl '1' '0')" \
		HAVE_VULKAN="$(usex vulkan '1' '0')"
}

src_install() {
	libretro-core_src_install

	einstalldocs
}
