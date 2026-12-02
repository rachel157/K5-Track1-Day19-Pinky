$path = Join-Path $PSScriptRoot '..\prototype\option-c.html'
$html = Get-Content $path -Raw
$checks = @(
  @{ Name = 'dashboard summary'; Pattern = 'Needs your decision' },
  @{ Name = 'live status'; Pattern = 'aria-live' },
  @{ Name = 'focus-visible styles'; Pattern = ':focus-visible' },
  @{ Name = 'primary issue label'; Pattern = 'Action Queue' },
  @{ Name = 'recovery reset'; Pattern = 'Reset prototype' },
  @{ Name = 'synthetic disclosure'; Pattern = 'Synthetic prototype' }
)
$failed = @($checks | Where-Object { $html -notmatch [regex]::Escape($_.Pattern) })
if ($failed.Count -gt 0) {
  $failed | ForEach-Object { Write-Output "FAIL: $($_.Name)" }
  exit 1
}
Write-Output "PASS: $($checks.Count) UI redesign checks"
