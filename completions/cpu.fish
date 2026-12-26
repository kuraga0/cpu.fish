complete -c cpu -f
complete -c cpu --condition __fish_use_subcommand -a set
complete -c cpu --condition "__fish_seen_subcommand_from set" -a (cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors)

complete -c cpu --condition __fish_use_subcommand -a get
complete -c cpu --condition __fish_use_subcommand -a current
