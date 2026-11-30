# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

LIBRETRO_CORE_NAME='genesis_plus_gx'

inherit git-r3 libretro-core

DESCRIPTION="Libretro implementation of Genesis Plus GX, a Sega 8/16-bit emulator"
HOMEPAGE="https://github.com/libretro/Genesis-Plus-GX"
EGIT_REPO_URI="https://github.com/libretro/Genesis-Plus-GX.git"

LICENSE="all-rights-reserved free-noncomm"
SLOT="0"

src_install() {
	libretro-core_src_install

	einstalldocs
	dodoc LICENSE.txt
}
