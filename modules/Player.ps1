function InitPlayer{
    param(
        [int]$WaitTime = 100
    )
    $Global:Player = [PSCustomObject]@{
        Name = "Player"
        Health = 100
        MaxHealth = 100
        AttackPower = 10
        DefensePower = 5
        WaitTime = $WaitTime
        Timer = [System.Diagnostics.Stopwatch]::StartNew()
        LastMove = 0
        Position = @{ X = 1; Y = 1 }
        Inventory = @()
    }
    
}

function MovePlayer{
    param(
        [string]$Direction
    )

    if (($Global:Player.Timer.ElapsedMilliseconds - $Global:Player.LastMove) -lt $Global:Player.WaitTime) {
        return
    }
    if($Global:TaskActive){
        return
    }
    $Global:Player.LastMove = $Global:Player.Timer.ElapsedMilliseconds

    switch ($Direction) {
        "Up" {
            if ($Global:Player.Position.Y -gt 0 -and $Global:Map[($Global:Player.Position.Y - 1), $Global:Player.Position.X] -eq ".") {
                $Global:Player.Position.Y--
            }
        }
        "Down" {
            if ($Global:Player.Position.Y -lt ($Global:Height - 1) -and $Global:Map[($Global:Player.Position.Y + 1), $Global:Player.Position.X] -eq ".") {
                $Global:Player.Position.Y++
            }
        }
        "Left" {
            if ($Global:Player.Position.X -gt 0 -and $Global:Map[$Global:Player.Position.Y, ($Global:Player.Position.X - 1)] -eq ".") {
                $Global:Player.Position.X--
            }
        }
        "Right" {
            if ($Global:Player.Position.X -lt ($Global:Width - 1) -and $Global:Map[$Global:Player.Position.Y, ($Global:Player.Position.X + 1)] -eq ".") {
                $Global:Player.Position.X++
            }
        }
    }

}

