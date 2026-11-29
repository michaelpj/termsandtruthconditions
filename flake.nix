{
  description = "Terms and Truth-Conditions, Michael Peyton Jones' blog";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      blog = import ./default.nix { inherit pkgs; };
    in
    {
      packages.x86_64-linux = {
        default = blog.blog;
        blog = blog.blog;
      };

      # The literate Haskell posts compile.
      checks.x86_64-linux.haskell = blog.haskell;
    };
}
