{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    (python3.withPackages (ps: with ps; [
      ipython
      numpy
      pip
      tokenizers
      torch-bin
      virtualenv
    ]))
    ruff
    pyright
  ];

  shellHook = ''
    export LD_LIBRARY_PATH="/run/opengl-driver/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  '';
}
