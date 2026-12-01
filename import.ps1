param([Parameter(Mandatory)][string]$Archive)
$ErrorActionPreference = "Stop"
$name = "LKB-" + [Guid]::NewGuid().ToString("N")
# WSL2 VHD storage needs NTFS, independent of the checkout volume.
$location = Join-Path $env:LOCALAPPDATA $name
try {
    wsl.exe --import $name $location (Resolve-Path $Archive).Path --version 2
    if ($LASTEXITCODE) { throw "WSL import returned $LASTEXITCODE" }
    wsl.exe -d $name -- /bin/sh -ec 'uname -m; if test -s /etc/lfs-release; then cat /etc/lfs-release; else cat /etc/os-release; fi'
    if ($LASTEXITCODE) { throw "WSL userspace returned $LASTEXITCODE" }
} finally {
    if (Test-Path $location) { wsl.exe --unregister $name }
}
