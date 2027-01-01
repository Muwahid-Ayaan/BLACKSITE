function GameLoop {

GenerateMap
Clear-Host
[Console]::CursorVisible = $false
InitPlayer

$Stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
$FrameCount = 0

try {
    while($true){
        $FrameStart = $Stopwatch.Elapsed.TotalMilliseconds
        
        $FrameCount++
       
        Display
        KeyPressHandler
        $Elapsed = $Stopwatch.Elapsed.TotalMilliseconds-$FrameStart
        
        $SleepTime = [Math]::Max(0, [int]($Global:TargetMs - $Elapsed))
        if ($SleepTime -gt 0){
            Start-Sleep -Milliseconds $SleepTime
        }
    }
}
finally {
    [Console]::CursorVisible = $true
}

}

function ContainsKey {
    param(
        [System.Collections.Generic.List[ConsoleKey]]$PressedKeys,
        [ConsoleKey]$Key
    )
    return $PressedKeys.Contains($Key)
}

function KeyPressHandler {
    $timer_ = [System.Diagnostics.Stopwatch]::StartNew()
    if ([Console]::KeyAvailable) {
        $PressedKeys  = [System.Collections.Generic.List[ConsoleKey]]::new()
        while ([Console]::KeyAvailable) {
            [void]$PressedKeys.Add([Console]::ReadKey($true).Key)
        }
        
        if(ContainsKey -PressedKeys $PressedKeys -Key ([ConsoleKey]::W)) {MovePlayer -Direction "Up"}
        if(ContainsKey -PressedKeys $PressedKeys -Key ([ConsoleKey]::A)) {MovePlayer -Direction "Left"}
        if(ContainsKey -PressedKeys $PressedKeys -Key ([ConsoleKey]::D)) {MovePlayer -Direction "Right"}
        if(ContainsKey -PressedKeys $PressedKeys -Key ([ConsoleKey]::S)) {MovePlayer -Direction "Down"}

        
    }
    Write-Host $timer_.Elapsed.TotalMilliseconds  


}