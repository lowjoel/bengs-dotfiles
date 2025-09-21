if (-Not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))
{
  if (Get-Command sudo)
  {
    sudo pwsh "$($MyInvocation.MyCommand.Path)"
  } else
  {
    $CommandLine = "-NoExit -NoProfile -File `"" + $MyInvocation.MyCommand.Path + "`""
    Start-Process -Wait -FilePath powershell -Verb Runas -ArgumentList $CommandLine
  }
  Exit
}

$isMobile = (Get-CimInstance -Class Win32_ComputerSystem -Property PCSystemType).PCSystemType -eq 2

$wingetPackageIds = @(
  'Google.Chrome'
  'EpicGames.EpicGamesLauncher'
  'ExpressVPN.ExpressVPN'
  'Mozilla.Firefox'
  'LLVM.LLVM'
  'ManicTime.ManicTime'
  'Microsoft.Office'
  'Amazon.SessionManagerPlugin'
  'Transmission.Transmission'
  'VideoLAN.VLC'
  'equalsraf.win32yank'
  'Highresolution.X-MouseButtonControl'
  'OlegShparber.Zeal'
  'Zoom.Zoom'
)

if (!$isMobile)
{
  $wingetPackageIds += @(
    'BinaryFortress.DisplayFusion'
    'Kensington.KensingtonWorks'
    'Logitech.OptionsPlus'
    'EclipseFoundation.Mosquitto'
    'VirtualDesktop.Streamer'
  )
}

winget install --exact --no-upgrade --silent $wingetPackageIds

foreach ($shortcutPath in $shortcutArguments.Keys)
{
  if ((Test-Path $shortcutPath))
  {
    $shortcut = (New-Object -ComObject WScript.Shell).CreateShortCut($shortcutPath)
    $shortcut.Arguments = $shortcutArguments[$shortcutPath]
    $shortcut.Save()
  }
}
