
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
                                                        
`n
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
    New-Variable -Name "Difficulty" -Value $Difficulty -Option ReadOnly -Scope Global -Force
    New-Variable -Name "Height" -Value $TempHeight -Option ReadOnly -Scope Global -Force
    New-Variable -Name "Width" -Value  $TempWidth -Option ReadOnly -Scope Global -Force
    New-Variable -Name "Banner" -Value $_Banner -Option ReadOnly -Scope Global -Force
    New-Variable -Name "TargetMs" -Value $TargetTime -Option ReadOnly -Scope Global -Force
}


function Exchange-Letter{
    param(
        [char]$letter
    )
    $_output = ""
    switch ($letter) {
        "A" { $_output = "       
       
▄████▄ 
██▄▄██ 
██  ██ 
       " }
        "B" { $_output = "       
       
█████▄ 
██▄▄██ 
██▄▄█▀ 
       " }
        "C" { $_output = "       
       
▄█████ 
██     
▀█████ 
       " }
        "D" { $_output = "       
       
████▄  
██  ██ 
████▀  
       " }
        "E" { $_output = "       
       
██████ 
██▄▄   
██▄▄▄▄ 
       "}
        "F" { $_output = "       
       
██████ 
██▄▄   
██     
       " }
        "G" { $_output = "        
        
 ▄████  
██  ▄▄▄ 
 ▀███▀  
        " }
        "H" { $_output = "       
       
██  ██ 
██████ 
██  ██ 
       " }
        "I" { $_output = "   
   
██ 
██ 
██ 
   " }
        "J" { $_output = "      
      
   ██ 
   ██ 
████▀ 
      " }                        
        "K" { $_output = "       
       
██ ▄█▀ 
████   
██ ▀█▄ 
       " }
        "L" { $_output = "       
       
██     
██     
██████ 
       " }
        "M" { $_output = "         
         
██▄  ▄██ 
██ ▀▀ ██ 
██    ██ 
         " }
        "N" { $_output = "        
        
███  ██ 
██ ▀▄██ 
██   ██ 
        " }
        "O" { $_output = "       
       
██████ 
██  ██ 
██████ 
       " }
        "P" { $_output = "       
       
█████▄ 
██▄▄█▀ 
██     
       " }
        "Q" { $_output = "        
        
▄█████▄ 
██ ▄ ██ 
▀█████▀ 
     ▀▀ " }
        "R" { $_output = "        
        
█████▄  
██▄▄██▄ 
██   ██ 
        " }
        "S" { $_output = "       
       
▄█████ 
▀▀▀▄▄▄ 
█████▀ 
       " }
        "T" { $_output = "       
       
██████ 
  ██   
  ██   
       " }
        "U" { $_output = "       
       
██  ██ 
██  ██ 
██████ 
       " }
        "V" { $_output = "       
       
██  ██ 
██▄▄██ 
 ▀██▀  
       " }
        "W" { $_output = "          
          
██     ██ 
██ ▄█▄ ██ 
 ▀██▀██▀  
          " }
        "X" { $_output = "       
       
██  ██ 
 ████  
██  ██ 
       " }
        "Y" { $_output = "       
       
██  ██ 
 ▀██▀  
  ██   
       " }
        "Z" { $_output = "       
       
██████ 
 ▄▄▀▀  
██████ 
       " }
        Default {}
    }
    return $_output

}


