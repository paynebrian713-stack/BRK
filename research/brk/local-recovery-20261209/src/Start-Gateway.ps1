$ErrorActionPreference = 'Stop'
$workspace = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))
$python = Join-Path $workspace 'outputs\brk_preview_mcp_20261209\test-env\Scripts\python.exe'
$control = Join-Path $workspace 'outputs\brk_local_recovery_20261209\control.py'
& $python $control broker
if ($LASTEXITCODE -ne 0) { throw 'Local recovery service failed to start; original archive was not used.' }
& $python $control tunnel
if ($LASTEXITCODE -ne 0) { throw 'Local broker is retained; tunnel needs diagnosis.' }
