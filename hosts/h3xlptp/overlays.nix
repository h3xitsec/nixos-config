# Platform-specific VS Code extension fixes for aarch64-darwin.
{
  nixpkgs.overlays = [
    (final: prev: {
      vscode-extensions =
        prev.vscode-extensions
        // {
          hashicorp.terraform = prev.vscode-utils.buildVscodeMarketplaceExtension {
            mktplcRef = {
              name = "terraform";
              publisher = "hashicorp";
              version = "2.40.0";
              hash = "sha256-UsyKO7zTSDovproPUaIWfqmJxIjZfNTwhaQuH2xIzyE=";
              arch = "intel-x64";
            };
            inherit (prev.vscode-extensions.hashicorp.terraform) postInstall passthru meta;
          };
        };
    })
  ];
}
