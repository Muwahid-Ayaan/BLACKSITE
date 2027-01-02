

$ESC = [char]27
$Green = "$ESC[32m"
$Blue = "$ESC[34m"
$Reset = "$ESC[0m"
$Red = "$ESC[31m"
$ClearToEnd = "$ESC[J"
$ClearLine = "$ESC[K"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function Display{


        $TempMap = MapToString
        $TaskDisplay = Get-TaskDisplay
        $FrameBuffer = "$Global:Banner$TempMap$TaskDisplay$Reset`n"
         
        $PlainFrame = $FrameBuffer -replace "$ESC\[[0-9;]*[a-zA-Z]", ""
        $FrameLines = $PlainFrame -split "`r?`n"
        $ReqHeight = $FrameLines.Count + 1
        $ReqWidth = ($FrameLines | Measure-Object -Property Length -Maximum).Maximum + 1
        
        $ConsoleWidth = [Console]::WindowWidth
        $ConsoleHeight = [Console]::WindowHeight
        
        if ($ReqWidth -gt $ConsoleWidth -or $ReqHeight -gt $ConsoleHeight) {
            $FrameBuffer = "$($Red)Console window is too small. Please resize the window to at least $ReqWidth x $ReqHeight.$Reset" 
            
          
        }

        $CleanBuffer = ($FrameBuffer -replace "`r?`n", "$ClearLine`n") +  "$ClearLine$ClearToEnd"

        [Console]::SetCursorPosition(0,0)
        [Console]::Write($CleanBuffer)

    }