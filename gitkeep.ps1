Get-ChildItem -Path . -Recurse -Directory | Where-Object {
    $_.FullName -notmatch '[\\/]\.git([\\/]|$)'
} | ForEach-Object {
    $gitkeepPath = Join-Path -Path $_.FullName -ChildPath ".gitkeep"
    $otherItems = @(Get-ChildItem -LiteralPath $_.FullName -Force | Where-Object { $_.Name -ne ".gitkeep" })
    if ($otherItems.Count -eq 0) {
        if (-not (Test-Path -PathType Leaf -LiteralPath $gitkeepPath)) {
            try {
            [System.IO.File]::WriteAllText($gitkeepPath, "")
            Write-Host "Created .gitkeep in $($_.FullName)"
            }
            catch {
                Write-Host "Failed to create .gitkeep in $($_.FullName): $($_.Exception.Message)"
            }
        }
    }
    elseif (Test-Path -PathType Leaf -LiteralPath $gitkeepPath) {
        try {
            [System.IO.File]::Delete($gitkeepPath)
            Write-Host "Removed .gitkeep from $($_.FullName)"
        }
        catch {
            Write-Host "Failed to remove .gitkeep from $($_.FullName): $($_.Exception.Message)"
        }
    }
}
Read-Host "Press Enter to exit..."
