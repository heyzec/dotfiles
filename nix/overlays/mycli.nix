# nixpkgs' mycli 2.20.0 pins pycryptodomex~=3.23.0, but nixpkgs ships 3.24.1
# and does not relax it, so the pythonRuntimeDepsCheck fails.
# Remove once nixpkgs relaxes the dependency or mycli is updated.
final: prev: let
  name = "mycli";
in {
  ${name} = prev.${name}.overridePythonAttrs (old: {
    pythonRelaxDeps = (old.pythonRelaxDeps or []) ++ ["pycryptodomex"];
  });
}
