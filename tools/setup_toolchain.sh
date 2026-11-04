#!/bin/bash

set -eu

declare -r VENTI_HOME='/var/tmp/dragonfly-gcc-cross-toolchain'

if [ -d "${VENTI_HOME}" ]; then
	PATH+=":${VENTI_HOME}/bin"
	export VENTI_HOME \
		PATH
	return 0
fi

declare -r VENTI_CROSS_TAG="$(jq --raw-output '.tag_name' <<< "$(curl --retry 10 --retry-delay 3 --silent --url 'https://api.github.com/repos/AmanoTeam/dragonfly-gcc-cross/releases/latest')")"
declare -r VENTI_CROSS_TARBALL='/var/tmp/dragonfly-gcc-cross.tar.xz'
declare -r VENTI_CROSS_URL="https://github.com/AmanoTeam/dragonfly-gcc-cross/releases/download/${VENTI_CROSS_TAG}/x86_64-unknown-linux-gnu.tar.xz"

curl --retry 10 --retry-delay 3 --silent --location --url "${VENTI_CROSS_URL}" --output "${VENTI_CROSS_TARBALL}"
tar --directory="$(dirname "${VENTI_CROSS_TARBALL}")" --extract --file="${VENTI_CROSS_TARBALL}"

rm "${VENTI_CROSS_TARBALL}"

mv '/var/tmp/dragonfly-gcc-cross' "${VENTI_HOME}"

PATH+=":${VENTI_HOME}/bin"

export VENTI_HOME \
	PATH
