function GenerateMap{

    $Global:Map = New-Object 'string[,]' $Global:Height,$Global:Width
    for($y = 0; $y -lt $Global:Height; $y++){
        $Global:Map[$y,0] = "#"
        for($x = 1; $x -lt $Global:Width-1; $x++){
            if($y -eq 0 -or $y -eq ($Global:Height-1)){
                $Global:Map[$y,$x] = "#"
            }
            else{
            $Global:Map[$y,$x] =  "."}
        }
        $Global:Map[$y,($Global:Width-1)]  = "#"
}    

}



function MapTOString{
    
    if($Global:TaskActive){
        return ""
    }
    $DisplayForm = ""
    for($y = 0; $y -lt $Global:Height; $y++){
        for($x = 0; $x -lt $Global:Width; $x++){
            if ($Global:Player.Position.X -eq $x -and $Global:Player.Position.Y -eq $y){
                $DisplayForm += "P "
                continue
            }

            $DisplayForm += "$($Global:Map[$y,$x]) " 
        }
        $DisplayForm += "`n"
        }
       
    return $DisplayForm
}    




