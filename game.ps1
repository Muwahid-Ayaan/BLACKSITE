# BLACKSITE

Import-Module "$PSScriptRoot\modules\Constants.ps1" -Force
Import-Module "$PSScriptRoot\modules\Display.ps1" -Force
Import-Module "$PSScriptRoot\modules\Grid.ps1" -Force

DefineConstants -Difficulty "Easy"

GenerateMap
Display