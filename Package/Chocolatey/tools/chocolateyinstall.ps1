$ErrorActionPreference = 'Stop';
$packageName= 'smartsystemmenu'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url        = 'https://github.com/AlexanderPro/SmartSystemMenu/releases/download/v2.34.1/SmartSystemMenu_v2.34.1.zip'

$packageArgs = @{
  packageName   = $packageName
  destination   = $toolsDir
  fileType      = 'zip'
  url           = $url
  softwareName  = 'SmartSystemMenu*'
  checksum      = 'd468493abfa98564ceb78e0911e1c10d0b32459eeb8d60aae3800d00db69d502'
  checksumType  = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
