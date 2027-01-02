$ESC = [char]27
# $esc = "`e"
$HideText = "$ESC[8m"
$ShowText = "$ESC[28m"
$Green = "$ESC[32m"
$Blue = "$ESC[34m"
$Reset = "$ESC[0m"

$Password = -join (1..6 | ForEach-Object { 'A'.Length.'Z' |Get-Random})
$CurrentGuess = "AAAAAA"
$Index = 0
$Global:TaskActive = $false
$Global:TaskPassword = $false



function Get-Letter{
    param(
        [char]$letter,
        [bool]$Inc = $false,
        [bool]$Dec = $false
    )

    if ($Inc){
        if ($letter -eq 'Z'){
            return 'A'
        }
        else{
            return [char]([int][char]$letter + 1)
        }
    }

    if ($Dec){
        if ($letter -eq 'A'){
            return 'Z'
        }
        else{
            return [char]([int][char]$letter - 1)
        }
    }
}
function GuessPassword{
    param (
        [bool]$UpArrow = $false,
        [bool]$DownArrow = $false,
        [bool]$LeftArrow = $false,
        [bool]$RightArrow = $false
        )

    if(-not $Global:TaskPassword){
        return 
    }

    if ($LeftArrow -and $Index -gt 0){
        $script:Index--
    }
    if ($RightArrow -and $Index -lt ($CurrentGuess.Length - 1)){
        $script:Index++
    }
    if ($UpArrow){
        $TempHold = $CurrentGuess.ToCharArray()
        $TempHold[$Index] = Get-Letter -letter $TempHold[$Index] -Inc $true

        $script:CurrentGuess = -join $TempHold
    }
    if ($DownArrow){
        $TempHold = $CurrentGuess.ToCharArray()
        $TempHold[$Index] = Get-Letter -letter $TempHold[$Index] -Dec $true
        $script:CurrentGuess = -join $TempHold
    }
}


# function Get-TaskDisplay{
#     $OutputForm = "`n"
#     $Text = ""
#     foreach($letter in $CurrentGuess.ToCharArray()){
#         $Text += (Exchange-Letter -letter $letter)
#     }
#     if($Global:TaskPassword){
#         $OutputForm += "$HideText$($script:CurrentGuess.substring(0,$script:Index))$ShowText$Blue↑`n$Green$Text`n$HideText$($script:CurrentGuess.substring(0,$script:Index))$ShowText$Blue↓`n$Green" 

#     }
    
#     return $OutputForm
# }

function Get-TaskDisplay {
    if (-not $Global:TaskPassword) { return "`n" }

    $chars = $script:CurrentGuess.ToCharArray()
    
    $letterBlocks = foreach ($letter in $chars) {
        $lines = ((Exchange-Letter -letter $letter) -split "`r?`n") | Where-Object { $_.Trim() -ne "" }
        ,$lines
    }

    $rowCount = $letterBlocks[0].Count
    $combinedLines = for ($row = 0; $row -lt $rowCount; $row++) {
        ($letterBlocks | ForEach-Object { $_[$row] }) -join " "
    }
    $bigText = $combinedLines -join "`n"

    $padWidth = 0
    for ($i = 0; $i -lt $script:Index; $i++) {
        $padWidth += $letterBlocks[$i][0].Length + 1
    }
    $currentLetterWidth = $letterBlocks[$script:Index][0].Length
    $arrowOffset = [math]::Max(0, $padWidth + [math]::Floor(($currentLetterWidth - 5) / 2))
    $pad = " " * $arrowOffset

    $upArrow = @(
        "$pad$Blue ▄█▄  "
        "$pad$Blue█████ "
        "$pad$Blue  █   "
    ) -join "`n"

    $downArrow = @(
        "$pad$Blue  █   "
        "$pad$Blue█████ "
        "$pad$Blue ▀█▀  "
    ) -join "`n"

    return "`n$upArrow`n`n$Green$bigText`n`n$downArrow`n$Green"
}

