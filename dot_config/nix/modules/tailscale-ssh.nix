{ ... }:
{
  # Open-source tailscaled as a launchd daemon: the only macOS variant that can
  # be a Tailscale SSH server. Remove Tailscale.app first; the two conflict.
  # Then, once: sudo tailscale up --ssh --hostname=<host>
  services.tailscale.enable = true;
}
