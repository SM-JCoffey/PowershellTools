# script runs when detection script flags issue
# this will check if the currwent time is during work hours and if not reboot 
# if durring work hours a notification will be sent to the user stating their current uptime aswell as a reminder to reboot.

$StartTime = 05 #default 5am 
$EndTime = 20   #Default 8pm 

$hour = (Get-Date).ToString("HH")
if ($hour -gt 20 -or $hour -lt 05){
    
    Restart-Computer -Force
}
else{
$Uptime = (Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
$wshell = New-Object -ComObject Wscript.Shell
# Arguments: "Message Text", SecondsToWait (0 for infinite), "Title", Type
$wshell.Popup("Your computer has been online for "+$uptime.Days+" Days, please reboot soon", 0, "You need to reboot!", 0x1)

}

return 1