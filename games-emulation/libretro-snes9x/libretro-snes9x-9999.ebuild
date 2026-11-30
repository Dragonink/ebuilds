# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

LIBRETRO_CORE_NAME='snes9x'
LIBRETRO_CORE_MAKEFILE_DIR='libretro'
LIBRETRO_CORE_MAKEFILE='Makefile'

inherit git-r3 libretro-core

DESCRIPTION="Libretro implementation of Snes9x, a SNES emulator"
HOMEPAGE="https://github.com/libretro/snes9x"
EGIT_REPO_URI="https://github.com/libretro/snes9x.git"

LICENSE="all-rights-reserved free-noncomm"
SLOT="0"

src_install() {
	libretro-core_src_install

	einstalldocs
	dodoc LICENSE
}
