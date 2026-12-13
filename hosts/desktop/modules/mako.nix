{ inputs, pkgs, ... }:

# MAKO Renderer: Vulkan frame generation/scaling layer (mako-ui, mako-cli, mako-launch).
# The overlay builds it against our nixpkgs; its fixes only override mako-renderer.
# MAKO FG is unfree (CC-BY-NC), covered by the global allowUnfree.
{
  nixpkgs.overlays = [ inputs.mako-nix.overlays.default ];

  environment.systemPackages = [ pkgs.mako-renderer ];
}
