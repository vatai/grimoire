#!/bin/bash

# set -x

cd "$(dirname "$(readlink -f "$0")")" || exit 1

if [ ! -d system ]; then
	echo "Missing 'system' symlink, create it with e.g.: ln -s arch system"
	exit 1
fi

if [ ! -d "${HOME}/Sync" ]; then
	echo "${HOME}/Sync is not mounted"
	exit 1
fi

function link_entries {
	SRC="$1"
	TGT="$2"
	shift 2
	for ENTRY in "$@"; do
		mkdir -p "$(dirname "${TGT}/${ENTRY}")" "$(dirname "${SRC}/${ENTRY}")"
		adopt_or_create "${SRC}/${ENTRY}" "${TGT}/${ENTRY}"
		rm -rf "${TGT:?}/${ENTRY}"
		ln -sfn "${SRC}/${ENTRY}" "${TGT}/${ENTRY}"
	done
}

function adopt_or_create {
	SRC_ENTRY="$1"
	TGT_ENTRY="$2"
	if [ -e "${SRC_ENTRY}" ] || [ -L "${SRC_ENTRY}" ]; then
		return
	fi
	if [ -e "${TGT_ENTRY}" ] && [ ! -L "${TGT_ENTRY}" ]; then
		mv "${TGT_ENTRY}" "${SRC_ENTRY}"
	else
		mkdir -p "${SRC_ENTRY}"
	fi
}

function do_dotfiles {
	mapfile -t DOT_FILES < \
		<(
			find . -maxdepth 1 -type f -name '.*' ! -name '.git*' ! -name '*~' -or -name '.gitconfig'
			find .config -mindepth 1 -maxdepth 1
			echo .ssh/config
		)
	link_entries "$(pwd)" "${HOME}" "${DOT_FILES[@]}"
}

function do_syncfiles {
	SYNC_FILES=(
		org
		.authinfo.gpg
		.password-store
	)

	for FILE in "${SYNC_FILES[@]}"; do
		ln -sfn "${HOME}/Sync/${FILE}" "${HOME}/${FILE}"
	done
}

function do_files {
	SRCDIR="$1"
	TGTDIR="$2"
	mapfile -t FILES < <(cd "${SRCDIR}" && find . -type f -printf '%P\n')
	link_entries "$(pwd)/${SRCDIR}" "${TGTDIR}" "${FILES[@]}"
}

function do_claude {
	link_entries "$(pwd)/clankers/home/.claude" "${HOME}/.claude" \
		CLAUDE.md settings.json skills agents commands hooks output-styles
}

function do_codex {
	link_entries "$(pwd)/clankers/home/.codex" "${HOME}/.codex" \
		AGENTS.md config.toml agents rules
}

function do_agy {
	link_entries "$(pwd)/clankers/home/.gemini" "${HOME}/.gemini" \
		GEMINI.md settings.json antigravity-cli/settings.json \
		config/skills config/plugins config/global_workflows config/mcp_config.json
}

function do_opencode_crush {
	link_entries "$(pwd)/clankers/home/.config" "${HOME}/.config" \
		opencode/AGENTS.md opencode/skills opencode/opencode.json opencode/opencode.jsonc crush/crushrc
}

function do_clankers {
	ln -sfn "$(pwd)/clankers" "${HOME}/.agents"
	do_claude
	do_codex
	do_agy
	do_opencode_crush
}

function check_geoclue_conf {
	GEOCLUE_CONF=/etc/geoclue/geoclue.conf
	for APP in gammastep darkman; do
		if ! grep -q "^\[${APP}\]$" "${GEOCLUE_CONF}"; then
			printf '%s\n%s\n' \
				"Missing [${APP}] section in ${GEOCLUE_CONF}, add it with:" \
				"printf '\\n[${APP}]\\nallowed=true\\nsystem=false\\nusers=\\n' | sudo tee -a ${GEOCLUE_CONF}"
		fi
	done
}

function check_packages {
	PACKAGES=(
		# used by .config/sway/config
		sway swaybg swayidle swaylock swaync swayosd waybar
		kitty firefox fuzzel ranger emacs-wayland
		fcitx5 gnome-keyring network-manager-applet blueman playerctl
		geoclue gammastep darkman
		# used by .config/sway/scripts
		grim slurp wl-clipboard jq libnotify
	)
	MISSING_PKGS=()
	for PKG in "${PACKAGES[@]}"; do
		pacman -Qq "${PKG}" >/dev/null 2>&1 || MISSING_PKGS+=("${PKG}")
	done
	if [ "${#MISSING_PKGS[@]}" -gt 0 ]; then
		echo "Missing packages, install them with:"
		echo "sudo pacman -S ${MISSING_PKGS[*]}"
	fi
}

do_dotfiles
do_syncfiles

do_files system/home "${HOME}"
do_clankers

mkdir -p ~/.local/share
ln -fsn ~/.config/darkman/scripts ~/.local/share/darkman

check_geoclue_conf
check_packages
