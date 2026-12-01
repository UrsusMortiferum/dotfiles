{ ... }: {
  hardware.cpu.amd.updateMicrocode = true;
  hardware.graphics.enable = true;

  services.xserver.videoDrivers = [ "amdgpu" ];
  hardware.amdgpu.initrd.enable = true;
}
