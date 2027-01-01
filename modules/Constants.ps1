
$ESC = [char]27
$Green = "$ESC[32m"
$_Banner = @"
    $Green                                           
 ___  ___  ___  ___  ___  ___  ___  ___  ___  ___  ___  
(___)(___)(___)(___)(___)(___)(___)(___)(___)(___)(___) 
   ____  __     __    ___  __ _  ____  __  ____  ____   
  (  _ \(  )   / _\  / __)(  / )/ ___)(  )(_  _)(  __)  
   ) _ (/ (_/\/    \( (__  )  ( \___ \ )(   )(   ) _)   
  (____/\____/\_/\_/ \___)(__\_)(____/(__) (__) (____)  
 ___  ___  ___  ___  ___  ___  ___  ___  ___  ___  ___  
(___)(___)(___)(___)(___)(___)(___)(___)(___)(___)(___) 
                                                        
"@

function DefineConstants{
    param(
        [string]$Difficulty = "Easy",
        [double]$fps = 60.0
    )
    $TempHeight = $null
    $TempWidth = $null
    switch ($Difficulty) {
        "Easy" { $TempHeight = 10;$TempWidth = 10}
        "Medium" { $TempHeight = 20;$TempWidth = 20}
        "Hard" { $TempHeight = 30;$TempWidth = 30}
        Default {Write-Host "Difficulty undefined, Defaulting to easy";$TempHeight = 10;$TempWidth = 10}
    }
    $TargetTime = [double](1000.0/$fps)

    New-Variable -Name "Height" -Value $TempHeight -Option ReadOnly -Scope Global -Force
    New-Variable -Name "Width" -Value  $TempWidth -Option ReadOnly -Scope Global -Force
    New-Variable -Name "Banner" -Value $_Banner -Option ReadOnly -Scope Global -Force
    New-Variable -Name "TargetMs" -Value $TargetTime -Option ReadOnly -Scope Global -Force
}