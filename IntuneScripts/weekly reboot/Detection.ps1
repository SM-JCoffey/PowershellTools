#intune detection script to detect how long an end point has been online and force a reboot if on for longer than set limit.
# the detection will call for a reboot when uptime is at or above the limit.. by default a reboot will be called on the 6th day of uptime.
$DaysLimit=6  # default is 6 

$Uptime = (Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime

if($uptime.Days -ge $DaysLimit){
    exit 1
}

