# BLACKSITE

Import-Module "$PSScriptRoot\modules\Constants.ps1" -Force
Import-Module "$PSScriptRoot\modules\Display.ps1" -Force
Import-Module "$PSScriptRoot\modules\Grid.ps1" -Force
Import-Module "$PSScriptRoot\modules\GameController.ps1" -Force
Import-Module "$PSScriptRoot\modules\Player.ps1" -Force
Import-module "$PSScriptRoot\modules\Tasks.ps1" -Force
DefineConstants -Difficulty "Easy"
# Write-Host "`e[8;40;100t" -NoNewline


GameLoop