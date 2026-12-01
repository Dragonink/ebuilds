# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

LIBRETRO_CORE_NAME='jumpnbump'
LIBRETRO_CORE_MAKEFILE='Makefile'

inherit git-r3 libretro-core

DESCRIPTION="Libretro implementation of Jump 'n Bump, an arcade game"
HOMEPAGE="https://github.com/libretro/jumpnbump-libretro"
EGIT_REPO_URI="https://github.com/libretro/jumpnbump-libretro.git"

LICENSE="GPL-2+"
SLOT="0"

src_install() {
	libretro-core_src_install

	einstalldocs
}
