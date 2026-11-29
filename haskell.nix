{ src, mkDerivation, base, containers, data-fix, lens, mtl, multiset, recursion-schemes, transformers, stdenv, lib, markdown-unlit }:
mkDerivation {
  pname = "blog";
  version = "0.1.0.0";
  inherit src;
  libraryHaskellDepends = [ base containers data-fix lens mtl multiset recursion-schemes transformers ];
  libraryToolDepends = [ markdown-unlit ];
  description = "Blog";
  license = lib.licenses.mit;
}
