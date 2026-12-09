{ self, inputs, ... }: {

  flake.nixosModules.cliTools = { pkgs, lib, config, ... }: {
    environment.systemPackages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.copy-safe
      self.packages.${pkgs.stdenv.hostPlatform.system}.copy-validate
    ];
  };

  perSystem = { pkgs, lib, config, ... }: {
    packages.copy-safe = pkgs.writeShellScriptBin "copy-safe" ''
      #!${pkgs.bash}/bin/bash
      set -euo pipefail
      if (( $# < 2 )); then
         echo "Usage: copy-safe <source> <destination>"
         exit 1
      fi

      src=$(${pkgs.coreutils}/bin/realpath -m -- "$1")
      dst=$2

      log_dir="$HOME/.rsync-progress"
      ${pkgs.coreutils}/bin/mkdir -p "$log_dir"

      safe_name=$(
          printf '%s' "$src" |
          ${pkgs.gnused}/bin/sed -E 's/[^A-Za-z0-9._-]+/_/g; s/^_+|_+$//g'
      )

      log_file="$log_dir/copy-$safe_name.log"
      ${pkgs.util-linux}/bin/setsid \
             ${pkgs.rsync}/bin/rsync -rltc \
             --info=progress2 \
             --partial \
             --no-inc-recursive \
             "$src" "$dst" \
             >>"$log_file" 2>&1 < /dev/null &

      job_pid=$!
      echo "Started rsync in background (PID: $job_pid)"
      echo "Progress log: $log_file"
      echo "Press Ctrl+C to stop watching (transfer continues in background)…"
      ${pkgs.coreutils}/bin/tail -f "$log_file"
    '';

    packages.copy-validate = pkgs.writeShellScriptBin "copy-validate" ''
      #!${pkgs.bash}/bin/bash
      set -euo pipefail
      if (( $# != 2 )); then
        echo "Usage: copy-validate <file1> <file2>"
        exit 1
      fi
      file1=$1
      file2=$2

      checksum1=$(${pkgs.coreutils}/bin/sha256sum "$file1" |
          ${pkgs.coreutils}/bin/awk '{print $1}')
      checksum2=$(${pkgs.coreutils}/bin/sha256sum "$file2" |
          ${pkgs.coreutils}/bin/awk '{print $1}')

      echo "Checksum of file1: $checksum1"
      echo "Checksum of file2: $checksum2"

      if [ "$checksum1" = "$checksum2" ]; then
        echo "Checksums match"
        exit 0
      else
        echo "Checksums differ"
        exit 1
      fi
    '';
  };
}
