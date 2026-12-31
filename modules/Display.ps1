function Display{



$ESC = [char]27
$Green = "$ESC[32m"
$Reset = "$ESC[0m"

# Clear-Host
[Console]::CursorVisible = $false


$Stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
$FrameCount = 0

try {
    while($true){
        $FrameStart = $Stopwatch.Elapsed.TotalMilliseconds
        
        $TempMap = MapToString

        $FrameCount++
        $FrameBuffer = "$Green$Banner`n$TempMap$Reset`n"
         
        [Console]::SetCursorPosition(0,0)
        [Console]::Write($FrameBuffer)

        $Elapsed = $Stopwatch.Elapsed.TotalMilliseconds-$FrameStart
        
        $SleepTime = [Math]::Max(0, [int]($TargetFrameTimeMs - $Elapsed))
        if ($SleepTime -gt 0){
            Start-Sleep -Milliseconds $SleepTime
        }
    }
}
finally {
    [Console]::CursorVisible = $true
}

}