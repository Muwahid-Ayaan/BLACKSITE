$Bold    = "$ESC[1m"
$Inverse = "$ESC[7m"
$Yellow  = "$ESC[93m"

# Highlights the currently selected letter in inverse yellow
$chars = "AAAAAAAAA".ToCharArray()
$chars[$script:Index] = "$Bold$Inverse$Yellow$($chars[6])$Reset"
$HighlightedGuess = -join $chars
$HighlightedGuess 