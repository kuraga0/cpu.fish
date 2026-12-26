# POWER
function cpu
	if test $argv[1] = "set"
		echo $argv[2] | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor >/dev/null
	else if test $argv[1] = "get"
		cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_available_governors
	else if test $argv[1] = "current"
		cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor
	end
end

complete -c cpu -f
complete -c cpu --condition __fish_use_subcommand -a set
complete -c cpu --condition "__fish_seen_subcommand_from set" -a (cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors)

complete -c cpu --condition __fish_use_subcommand -a get
complete -c cpu --condition __fish_use_subcommand -a current
