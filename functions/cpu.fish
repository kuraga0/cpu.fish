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

