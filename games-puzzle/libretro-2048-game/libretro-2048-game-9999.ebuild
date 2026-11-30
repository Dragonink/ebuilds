# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

LIBRETRO_CORE_NAME='2048'

inherit git-r3 libretro-core

DESCRIPTION="Libretro implementation of 2048, a puzzle game"
HOMEPAGE="https://github.com/libretro/libretro-2048"
EGIT_REPO_URI="https://github.com/libretro/libretro-2048.git"

LICENSE="Unlicense"
SLOT="0"

src_install() {
	libretro-core_src_install

	einstalldocs
}
