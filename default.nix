{ rustPlatform }:

rustPlatform.buildRustPackage {
  pname = "allynx";
  version = "0.1.0";
  src = ./.;

  cargoLock.lockFile = ./Cargo.lock;

  meta = {
    description = "a.llynx";
    mainProgram = "allynx";
  };
}
