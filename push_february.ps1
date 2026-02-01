# ============================================================
# February 2026 - GitHub Commit Script (Fixed)
# Repo  : https://github.com/daniellopez882/2026-Febuary.git
# Email : daniellopezorta39@gmail.com
# Days  : 1-28 Feb 2026  |  Commits/day: 20-25
# ============================================================

$repoPath = "c:\Users\Wajiz.pk\Desktop\2026-Febuary"
$repoUrl = "https://github.com/daniellopez882/2026-Febuary.git"
$authorName = "daniellopez882"
$authorEmail = "daniellopezorta39@gmail.com"

Set-Location $repoPath

# Suppress CRLF warnings
git config core.autocrlf false
git config core.safecrlf false

# Git identity
git config user.name  $authorName
git config user.email $authorEmail

# Remote
git remote remove origin 2>$null
git remote add origin $repoUrl

# Make sure we are on main
$branch = git rev-parse --abbrev-ref HEAD 2>$null
if ($branch -ne "main") {
    git branch -M main
}

# Commit messages (30 options)
$messages = @(
    "feat: add new utility function",
    "fix: correct logic error in parser",
    "refactor: clean up variable names",
    "docs: update README section",
    "style: fix indentation and spacing",
    "test: add unit test for edge case",
    "chore: update dependencies",
    "perf: optimise loop performance",
    "feat: implement data validation",
    "fix: handle null pointer exception",
    "refactor: extract helper method",
    "docs: add inline comments",
    "style: remove trailing whitespace",
    "test: add integration test",
    "chore: clean up temp files",
    "feat: add error handling",
    "fix: resolve merge conflict artifact",
    "refactor: simplify conditional logic",
    "docs: update API documentation",
    "style: apply consistent formatting",
    "test: improve test coverage",
    "chore: update .gitignore",
    "perf: cache repeated calculations",
    "feat: add logging support",
    "fix: correct off-by-one error",
    "refactor: split large function",
    "docs: add usage examples",
    "style: align code structure",
    "test: mock external dependency",
    "chore: bump version number"
)

# Commits per day (20-25) for 28 days
$commitsPerDay = @(22, 20, 24, 21, 23, 25, 22, 20, 21, 24, 23, 25, 22, 21, 20, 24, 23, 22, 25, 21, 20, 23, 24, 22, 21, 25, 20, 23)

$totalCommits = 0

for ($day = 1; $day -le 28; $day++) {
    $count = $commitsPerDay[$day - 1]
    Write-Host "==> Feb $day 2026 : $count commits" -ForegroundColor Cyan

    for ($c = 1; $c -le $count; $c++) {
        # Spread commits 07:00 - 22:00
        $hour = [int][Math]::Floor(7 + ($c - 1) * (15.0 / $count))
        $minute = (($c * 7) % 60).ToString("D2")
        $second = (($c * 13) % 60).ToString("D2")

        $dateStr = "2026-02-{0:D2}T{1:D2}:{2}:{3}+00:00" -f $day, $hour, $minute, $second

        $msg = $messages[$totalCommits % $messages.Count]

        # Write something to commit
        $line = "Feb $day 2026 | commit $c | $msg"
        [System.IO.File]::AppendAllText("$repoPath\daily_progress.txt", "$line`n")

        $env:GIT_AUTHOR_DATE = $dateStr
        $env:GIT_COMMITTER_DATE = $dateStr
        $env:GIT_AUTHOR_NAME = $authorName
        $env:GIT_AUTHOR_EMAIL = $authorEmail
        $env:GIT_COMMITTER_NAME = $authorName
        $env:GIT_COMMITTER_EMAIL = $authorEmail

        git add -A
        git commit -m $msg

        $totalCommits++
    }
}

Write-Host ""
Write-Host "Total commits created: $totalCommits" -ForegroundColor Green
Write-Host "Pushing to GitHub (force)..." -ForegroundColor Yellow

git push -u origin main --force

Write-Host "DONE! All Feb 2026 commits pushed." -ForegroundColor Green
