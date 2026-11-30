# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: libretro-core.eclass
# @MAINTAINER:
# Dragonink <Dragonink@users.noreply.github.com>
# @AUTHOR:
# Dragonink <Dragonink@users.noreply.github.com>
# @VCSURL: https://github.com/Dragonink/ebuilds.git
# @BLURB: shared functions for Libretro cores

inherit toolchain-funcs

IUSE+="
	debug
"

RDEPEND+="
	games-emulation/libretro-info
"

# @ECLASS_VARIABLE: LIBRETRO_CORE_NAME
# @PRE_INHERIT
# @REQUIRED
# @DESCRIPTION:
# Name of the Libretro core.
[[ -n "${LIBRETRO_CORE_NAME:-}" ]] || die 'LIBRETRO_CORE_NAME is not defined'

# @ECLASS_VARIABLE: LIBRETRO_CORE_MAKEFILE_DIR
# @PRE_INHERIT
# @DESCRIPTION:
# Path to the directory of the Makefile used to compile the Libretro core.
# Defaults to ".".
LIBRETRO_CORE_MAKEFILE_DIR="${LIBRETRO_CORE_MAKEFILE_DIR:-.}"

# @ECLASS_VARIABLE: LIBRETRO_CORE
# @DESCRIPTION:
# Path to the compiled Libretro core.
# Defaults to "${LIBRETRO_CORE_MAKEFILE_DIR}/${LIBRETRO_CORE_NAME}_libretro.so".
LIBRETRO_CORE="${LIBRETRO_CORE_MAKEFILE_DIR}/${LIBRETRO_CORE_NAME}_libretro.so"

# @VARIABLE: LIBRETRO_CORE_MAKEFILE
# @DESCRIPTION:
# Path to the Makefile used to compile the Libretro core.
# Defaults to "Makefile.libretro".

# @FUNCTION: libretro-core_emake
# @USAGE: [additional-args]
# @DESCRIPTION:
# emake wrapper with common configuration for Libretro cores.
# Additional arguments will be passed to emake.
#shellcheck disable=2120
libretro-core_emake() {
	LIBRETRO_CORE_MAKEFILE="${LIBRETRO_CORE_MAKEFILE:-Makefile.libretro}"

	emake \
		--directory="${LIBRETRO_CORE_MAKEFILE_DIR}" \
		--file="${LIBRETRO_CORE_MAKEFILE}" \
		CC="$(tc-getCC)" CXX="$(tc-getCXX)" \
		"$(usev debug 'DEBUG=1')" \
		"$@"
}

# @FUNCTION: libretro-core_src_compile
# @DESCRIPTION:
# Compiles the Libretro core.
libretro-core_src_compile() {
	debug-print-function "${FUNCNAME[0]}" "$@"

	libretro-core_emake
}

# @FUNCTION: libretro-core_src_install
# @DESCRIPTION:
# Installs the compiled Libretro core.
libretro-core_src_install() {
	debug-print-function "${FUNCNAME[0]}" "$@"

	insinto "/usr/$(get_libdir)/libretro"
	doins "${LIBRETRO_CORE}"
}

EXPORT_FUNCTIONS src_compile src_install
