# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

LIBRETRO_CORE_NAME='fbneo'
LIBRETRO_CORE_MAKEFILE_DIR='src/burner/libretro'
LIBRETRO_CORE_MAKEFILE='Makefile'

inherit git-r3 libretro-core

DESCRIPTION="Libretro implementation of FinalBurn Neo, an arcade emulator"
HOMEPAGE="https://github.com/libretro/FBNeo"
EGIT_REPO_URI="https://github.com/libretro/FBNeo.git"

LICENSE="all-rights-reserved free-noncomm XMAME"
SLOT="0"

RDEPEND="
	virtual/zlib
"
DEPEND="${RDEPEND}"

DOCS=(
	'README.md'
)

src_compile() {
	libretro-core_emake \
		EXTERNAL_ZLIB=1
}

src_install() {
	libretro-core_src_install

	insinto /usr/share/libretro/database/dat/FBNeo
	doins dats/*

	einstalldocs
	dodoc src/license.txt
}
