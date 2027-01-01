{
  flake.modules.homeManager = {
    noctalia = {
      programs.noctalia = {
        settings = {
          audio = {
            enable_notification_sounds = false;
            enable_power_sounds = false;
            enable_screenshot_sounds = false;
            enable_sounds = false;
            enable_volume_sounds = false;
          };

          battery = {
            warning_threshold = 30;
            device."/org/freedesktop/UPower/devices/mouse_dev_FB_04_7F_A8_44_2C".warning_threshold = 25;
            device."/org/freedesktop/UPower/devices/headset_dev_2C_BE_EE_B8_1B_C9".warning_threshold = 20;
          };
          bluetooth.connect_when_enabled = true;

          calendar.enabled = true;
          location.address = "Trento, Italy";

          system.monitor = {
            cpu_poll_seconds = 1;
            cpu_temp_critical_threshold = 82;
            gpu_poll_seconds = 1;
            gpu_temp_critical_threshold = 82;
            memory_poll_seconds = 1;
          };
        };
      };
    };
  };
}
