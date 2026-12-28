{ lib
, stdenv
, requireFile
, unzip
, winePackages
, makeWrapper
, makeDesktopItem
, copyDesktopItems
, bash
, findutils
, coreutils
, zenity
}:

let
  pname = "vectorcandb++";
  version = "3.1.034-SP7";
  installerName = "VectorCANdb++Installer_3.1.034_SP7.exe";
in stdenv.mkDerivation {
  inherit pname version;

  src = requireFile {
    name = "VectorCANdb++Installer_3.1.034_SP7.zip";
    url = "local:/home/rares/STM32Cube/Archives/VectorCANdb++Installer_3.1.034_SP7.zip";
    sha256 = "01svy8d8k11fdz9vdgn6g3rvdbrpm6ndrbdji4ipv1s6kl8xpv45";
  };

  nativeBuildInputs = [ unzip makeWrapper copyDesktopItems ];

  unpackPhase = ''
    runHook preUnpack
    unzip -q "$src" -d source
    chmod +x "source/${installerName}"
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/libexec/vectorcandb $out/bin $out/share/applications
    cp "source/${installerName}" "$out/libexec/vectorcandb/${installerName}"

    cat > $out/bin/${pname} <<'EOF'
#!${bash}/bin/bash
set -euo pipefail

export PATH="${lib.makeBinPath [ coreutils findutils winePackages.stableFull ]}:$PATH"
base_dir="$(dirname "$(dirname "$(readlink -f "$0")")")"
export WINEPREFIX="$HOME/.local/share/vectorcandb/wine"
export WINEARCH=win32
# A previous launcher ran winetricks forcemono, setting mscoree to native-only.
# Wine Mono needs Wine's builtin loader; do not override a native .NET install.
if [[ -f "$WINEPREFIX/drive_c/windows/mono/mono-2.0/bin/libmono-2.0-x86.dll" ]] \
  && [[ ! -f "$WINEPREFIX/drive_c/windows/Microsoft.NET/Framework/v4.0.30319/mscoree.dll" ]]; then
  export WINEDLLOVERRIDES="mscoree=b''${WINEDLLOVERRIDES:+;$WINEDLLOVERRIDES}"
fi
state_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/vectorcandb"
mkdir -p "$WINEPREFIX" "$state_dir"
log="$state_dir/launcher.log"
exec >>"$log" 2>&1
echo "--- Vector CANdb++ launch $(date) ---"

fail() {
  echo "Error: $1"
  ${zenity}/bin/zenity --error --title="Vector CANdb++" \
    --text="$1\n\nSee $log for details." || true
  exit 1
}

find_exe() {
  if [[ -d "$WINEPREFIX/drive_c" ]]; then
    find "$WINEPREFIX/drive_c" -type f \
      \( -iname 'candb*.exe' -o -iname 'vectorcandb*.exe' \) \
      ! -iname '*setup*' ! -iname '*installer*' ! -iname '*uninstall*' \
      -print -quit
  fi
}

exe="$(find_exe)"
if [[ -z "$exe" ]]; then
  echo "CANdb++ not installed; starting the Vector installer."
  if ! ${winePackages.stableFull}/bin/wine "$base_dir/libexec/vectorcandb/${installerName}"; then
    fail "The Vector installer could not start or did not complete successfully."
  fi
  exe="$(find_exe)"
fi

if [[ -z "$exe" ]]; then
  fail "CANdb++ was not found. Complete the Vector installer and try again."
fi

echo "Starting $exe"
if ! ${winePackages.stableFull}/bin/wine "$exe" "$@"; then
  fail "CANdb++ exited with an error."
fi
EOF
    chmod +x $out/bin/${pname}

    makeWrapper $out/bin/${pname} $out/bin/vectorcandb \
      --prefix PATH : ${lib.makeBinPath [ coreutils findutils winePackages.stableFull ]}

    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = pname;
      exec = "vectorcandb %F";
      desktopName = "Vector CANdb++";
      genericName = "CAN database editor";
      comment = "Edit and manage CAN database files";
      categories = [ "Development" "Utility" ];
      terminal = false;
    })
  ];

  meta = with lib; {
    description = "Vector CANdb++ CAN database editor";
    homepage = "https://www.vector.com/int/en/products/products-a-z/software/candb/";
    license = licenses.unfree;
    platforms = [ "x86_64-linux" ];
  };
}
