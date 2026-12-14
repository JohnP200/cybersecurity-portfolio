$TestEvents = @(
    [PSCustomObject]@{ TestID=1; ParentImage="C:\Lab\EXCEL.EXE"; Image="C:\Lab\powershell.exe"; CommandLine="Get-Process"; Expected="Detect" }
    [PSCustomObject]@{ TestID=2; ParentImage="C:\Lab\EXCEL.EXE"; Image="C:\Lab\cmd.exe"; CommandLine="whoami"; Expected="Detect" }
    [PSCustomObject]@{ TestID=3; ParentImage="C:\Lab\EXCEL.EXE"; Image="C:\Lab\powershell.exe"; CommandLine="Get-Date"; Expected="Exclude" }
    [PSCustomObject]@{ TestID=4; ParentImage="C:\Lab\notepad.exe"; Image="C:\Lab\powershell.exe"; CommandLine="Get-Process"; Expected="Exclude" }
    [PSCustomObject]@{ TestID=5; ParentImage="C:\Lab\EXCEL.EXE"; Image="C:\Lab\notepad.exe"; CommandLine="notepad.exe"; Expected="Exclude" }
)

$Results = foreach ($Event in $TestEvents) {
    $ParentMatch = $Event.ParentImage -like '*\EXCEL.EXE'
    $ChildMatch = ($Event.Image -like '*\powershell.exe' -or $Event.Image -like '*\cmd.exe')
    $FilterMatch = $Event.CommandLine -like '*Get-Date*'
    if ($ParentMatch -and $ChildMatch -and (-not $FilterMatch)) { $Actual = "Detect" } else { $Actual = "Exclude" }
    [PSCustomObject]@{ TestID=$Event.TestID; ParentMatch=$ParentMatch; ChildMatch=$ChildMatch; FilterMatch=$FilterMatch; Expected=$Event.Expected; Actual=$Actual; Passed=($Actual -eq $Event.Expected) }
}
$Results | Format-Table -AutoSize
$TotalTests = @($Results).Count
$PassedTests = @($Results | Where-Object { $_.Passed -eq $true }).Count
$FailedTests = $TotalTests - $PassedTests
$PassRate = ($PassedTests / $TotalTests) * 100
[PSCustomObject]@{ TotalTests=$TotalTests; PassedTests=$PassedTests; FailedTests=$FailedTests; PassRate="$PassRate%" }
$Comparison = foreach ($Event in $TestEvents) {
    $ParentMatch = $Event.ParentImage -like '*\EXCEL.EXE'
    $ChildMatch = ($Event.Image -like '*\powershell.exe' -or $Event.Image -like '*\cmd.exe')
    $FilterMatch = $Event.CommandLine -like '*Get-Date*'
    $V1 = $ParentMatch -and $ChildMatch -and (-not $FilterMatch)
    $V2 = $ParentMatch -and $ChildMatch
    [PSCustomObject]@{ TestID=$Event.TestID; Command=$Event.CommandLine; Version1=$V1; Version2=$V2; Changed=($V1 -ne $V2) }
}
$Comparison | Format-Table -AutoSize
