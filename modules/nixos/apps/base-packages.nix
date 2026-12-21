{pkgs, ...}: {
  environment.systemPackages = with pkgs;
    [
      (python3.withPackages (ps:
        with ps; [
          requests
        ]))
      curl
      wget
      jq
      gitFull
      unzip
      cachix
      btop
      dnsutils
      netcat-gnu
      net-tools
      python3
      python3Packages.pip
      gnumake
      cacert
      pipx
    ]
    # Add linux-specific packages
    ++ pkgs.lib.optionals pkgs.stdenv.isLinux [
      # pipx 1.14.0: pytest 9 fails collecting tests/test_inject.py (parametrize)
      (pipx.overridePythonAttrs (old: {
        disabledTestPaths =
          (old.disabledTestPaths or [])
          ++ [
            "tests/test_inject.py"
          ];
      }))
      iotop
      powertop
      lm_sensors
      acpi
      usbutils
      pciutils
    ];
}
