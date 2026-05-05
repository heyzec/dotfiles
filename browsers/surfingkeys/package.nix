{
  lib,
  buildNpmPackage,
}:
buildNpmPackage (finalAttrs: {
  pname = "surfingkeys-conf";
  version = "0.0.0";

  src = lib.sourceByRegex ./. [
    "^package.json$"
    "^package-lock.json$"
    "^serve.js$"
  ];

  npmDepsHash = "sha256-OyglRDWlKpJZC0Ro8r2DCMG6dKWmOR0Zkx8t26/FMdE=";
  dontNpmBuild = true;

  meta.mainProgram = "serve";
})
