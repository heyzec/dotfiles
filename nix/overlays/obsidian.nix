final: prev: {
  # Fix launch bug, see https://github.com/NixOS/nixpkgs/pull/595024
  obsidian = prev.obsidian.override {
    electron = prev.electron_43;
  };
}
