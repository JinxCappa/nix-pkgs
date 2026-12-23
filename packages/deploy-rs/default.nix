{
  lib,
  rustPlatform,
  sources,
}:

rustPlatform.buildRustPackage {
  pname = sources.deploy-rs.pname;
  version = "0-unstable-${sources.deploy-rs.date}";
  src = sources.deploy-rs.src;

  # cargoHash needs to be updated when source changes
  # Build will fail with correct hash if outdated
  cargoHash = "sha256-ZpaXWP1VcIg2xtloMsz+xvx+zirmG7BhJK6a/0q3vx4=";

  meta = {
    description = "Multi-profile Nix-flake deploy tool";
    homepage = "https://github.com/serokell/deploy-rs";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [
      teutat3s
      jk
    ];
    mainProgram = "deploy";
  };
}
