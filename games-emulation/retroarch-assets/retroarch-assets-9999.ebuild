# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

DESCRIPTION="Assets needed for RetroArch"
HOMEPAGE="https://github.com/libretro/retroarch-assets"

if [[ "${PV}" == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/libretro/retroarch-assets.git"
else
	SRC_URI="https://github.com/libretro/retroarch-assets/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
fi

LICENSE="CC-BY-4.0"
SLOT="0"
IUSE="
	materialui
	+ozone
	+rgui
	xmb
"

src_install() {
	insinto /usr/share/retroarch/assets
	doins -r \
		branding \
		ctr \
		fonts \
		nxrgui \
		pkg \
		sounds \
		switch \
		wallpapers
	while read -r flag; do
		flag="$(tr --delete '[:space:]+' <<< "${flag}")"
		case "${flag}" in
			'') continue ;;
			'materialui') local dir='glui' ;;
			*) local dir="${flag}" ;;
		esac
		if use "${flag}"; then
			doins -r "${dir}"
		fi
	done <<< "${IUSE}"

	einstalldocs
}
