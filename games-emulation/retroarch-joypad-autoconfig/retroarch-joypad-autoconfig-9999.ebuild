# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

DESCRIPTION="RetroArch joypad autoconfig files"
HOMEPAGE="https://github.com/libretro/retroarch-joypad-autoconfig"

if [[ "${PV}" == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/libretro/retroarch-joypad-autoconfig.git"
else
	SRC_URI="https://github.com/libretro/retroarch-joypad-autoconfig/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
fi

LICENSE="MIT"
SLOT="0"
IUSE="
	hid
	sdl
	udev
"

DOCS=(
	'README.md'
	'retropad_layout.png'
)

src_install() {
	insinto /usr/share/retroarch/autoconfig
	doins -r \
		linuxraw \
		parport
	while read -r flag; do
		flag="$(tr --delete '[:space:]+' <<< "${flag}")"
		case "${flag}" in
			'') continue ;;
			'sdl') local dir='sdl2' ;;
			*) local dir="${flag}" ;;
		esac
		if use "${flag}"; then
			doins -r "${dir}"
		fi
	done <<< "${IUSE}"

	einstalldocs
}
