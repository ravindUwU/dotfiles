<#
.SYNOPSIS
	Resets the PATH environment variable of the current session.
#>
function Reset-Path {
	# https://stackoverflow.com/a/31845512

	$userPath = [System.Environment]::GetEnvironmentVariable('PATH', [System.EnvironmentVariableTarget]::User).Trim(';')
	$machinePath = [System.Environment]::GetEnvironmentVariable('PATH', [System.EnvironmentVariableTarget]::Machine).Trim(';')
	$env:PATH = "$userPath;$machinePath"
}

& ((Get-Command 'Export-DotfilesFunction' -ErrorAction Ignore) ?? {}) 'Reset-Path'
