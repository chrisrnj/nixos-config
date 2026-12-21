{ ... }:

{
  imports = [
    ./sunshine
    ./gaming/vr
  ];

  services.wivrn.autoStart = true;
}
