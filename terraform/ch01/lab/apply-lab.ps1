# Run this for the first deployment of the lab, with the intended Azure account selected.
# Use terraform apply directly for updates after a successful deployment.
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false
$terraform = (Get-Command terraform -CommandType Application).Source
$labDirectory = "-chdir=$PSScriptRoot"

function Get-ManagedResourceCount {
    $stateJson = & $terraform $labDirectory state pull
    if ($LASTEXITCODE -ne 0) {
        throw 'Could not read the lab state. Resolve the Terraform error before continuing.'
    }

    if (-not $stateJson) {
        return 0
    }

    $state = ($stateJson -join "`n") | ConvertFrom-Json
    return @($state.resources | Where-Object { $_.mode -eq 'managed' }).Count
}

# Terraform locks state per command. Hold a local lock across the wrapper's commands.
$lockName = 'Local\TerraformLab-' + ($PSScriptRoot.ToUpperInvariant() -replace '[^A-Z0-9]', '_')
$createdLock = $false
$deploymentLock = [System.Threading.Mutex]::new($true, $lockName, [ref]$createdLock)
try {
    if (-not $createdLock) {
        throw 'This lab deployment script is already running.'
    }

    & $terraform $labDirectory init -input=false
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }

    if ((Get-ManagedResourceCount) -gt 0) {
        throw 'The lab already has managed resources. Use terraform apply directly to update them.'
    }

    Write-Host 'Review the plan before approving. If apply fails, this script will destroy resources recorded in the lab state.'
    & $terraform $labDirectory apply
    $applyExitCode = $LASTEXITCODE
    if ($applyExitCode -eq 0) {
        Write-Host 'Apply succeeded. The lab resources are still deployed.'
        exit 0
    }

    if ((Get-ManagedResourceCount) -gt 0) {
        Write-Warning 'Apply failed. Destroying resources recorded in the lab state.'
        & $terraform $labDirectory destroy -auto-approve -input=false
        if ($LASTEXITCODE -ne 0) {
            throw 'Apply and cleanup both failed. Check the Terraform output and the Azure resource groups for leftovers.'
        }

        Write-Host 'Terraform finished cleaning up the tracked resources.'
    }

    exit $applyExitCode
}
finally {
    if ($createdLock) {
        $deploymentLock.ReleaseMutex()
    }

    $deploymentLock.Dispose()
}
