$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
$temp = [IO.Path]::GetTempFileName()
try {
    $repos = @()
    $page = 1
    do {
        $batch = Invoke-RestMethod "https://api.github.com/users/santjsx/repos?type=owner&per_page=100&page=$page"
        $repos += $batch
        $page++
    } while ($batch.Count -eq 100)
    $languages = @($repos.language | Where-Object { $_ } | Sort-Object -Unique)
    $commits = Invoke-RestMethod 'https://api.github.com/search/commits?q=author:santjsx&per_page=1'
    if ($commits.incomplete_results) { throw 'Incomplete GitHub commit count' }
    $source = Get-Content readme.source.md -Raw -Encoding UTF8
    $source = $source.Replace('  {{button}}', (Get-Content assets/social-button.jsx -Raw).TrimEnd())
    $source = $source.Replace('{{repos}}', [string]$repos.Count).Replace('{{languages}}', [string]$languages.Count).Replace('{{commits}}', [string]$commits.total_count)
    $gif = [Convert]::ToBase64String([IO.File]::ReadAllBytes("$PSScriptRoot/assets/batman-im.gif"))
    # https://thesvg.org/icons/{slug}/mono.svg (default.svg for Portfolio and VS Code)
    $colors = @{typescript='#71baff'; javascript='#ffe37b'; html5='#ff9274'; css='#bd9aff'
        react='#69def8'; nextdotjs='#fff'; astro='#ffaf88'; vite='#c599ff'; git='#ff896e'; github='#fff'; gmail='#97e8db'; x='#a9c8ff'; instagram='#bfafff'; lastdotfm='#d2b2ff'}
    $source = [regex]::Replace($source, '\{\{icon:([a-z0-9-]+)\}\}', {
        param($match)
        $slug = $match.Groups[1].Value
        $mark = Get-Content "assets/icons/$slug.svg" -Raw -Encoding UTF8
        $color = if ($colors[$slug]) { $colors[$slug] } else { '#f4f6ff' }
        $mark = $mark.Replace('<svg role=', "<svg fill=`"$color`" role=")
        'data:image/svg+xml;base64,' + [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($mark))
    })
    [IO.File]::WriteAllText($temp, $source.Replace('{{portrait}}', "data:image/gif;base64,$gif"))
    npm.cmd exec --yes --ignore-scripts --package=readme-aura@1.0.20 -- readme-aura build --source $temp
    if ($LASTEXITCODE) { throw 'Aura build failed' }

    # Aura generates separate SVGs. Keep each social link clickable and allow wrapping.
    $blocks = [regex]::Matches($source, '(?m)^```aura [^\r\n]+')
    $markdown = Get-Content README.md -Raw -Encoding UTF8
    $cards = for ($i = 0; $i -lt $blocks.Count; $i++) {
        $file = [regex]::Match($markdown, "\.github/assets/readme-aura-component-$i-[\w]+\.svg").Value
        $link = [regex]::Match($blocks[$i].Value, 'link="([^"]+)"').Groups[1].Value
        $alt = [regex]::Match($blocks[$i].Value, 'alt="([^"]+)"').Groups[1].Value
        if (!$file -or !$alt -or !(Test-Path -LiteralPath $file)) { throw "Check Aura component $i" }
        # Aura applies parent coordinates to nested icon masks. The SVG viewport
        # already bounds each icon, so discard those offset clips.
        $svg = Get-Content -LiteralPath $file -Raw -Encoding UTF8
        $fixed = $svg -replace '(<svg x="[^"]+" y="[^"]+"[^>]*?) clip-path="url\(#satori_cp-[^"]+\)" mask="url\(#satori_om-[^"]+\)"', '$1'
        if ($i -lt 2) {
            $motion = @'
@keyframes tide{from{transform:translate(-165px,40px)}to{transform:translate(194px,-55px)}}
@keyframes drift{from{transform:translate(105px,-58px)}to{transform:translate(-242px,90px)}}
@keyframes bloom{from{transform:translate(85px,90px)}to{transform:translate(-275px,-42px)}}
#glow0{animation:tide 4.6s ease-in-out -1s infinite alternate}
#glow1{animation:drift 5.4s ease-in-out -4s infinite alternate}
#glow2{animation:bloom 6.2s ease-in-out -2s infinite alternate}
'@
        } else {
            $delay = 400 * ($i - 2)
            $motion = "@keyframes glide{from{transform:translateX(-38px)}to{transform:translateX(38px)}}#wash{animation:glide 4s ease-in-out -${delay}ms infinite alternate}"
        }
        if ($i -eq 0) {
            $fixed = $fixed.Replace('id="squircle"', 'id="squircle" pathLength="640"')
            $motion += '@keyframes orbit{to{stroke-dashoffset:-640}}#glint{animation:orbit 9s linear infinite}'
        }
        $style = "<style>@media (prefers-reduced-motion:no-preference){$motion}</style>"
        $fixed = $fixed.Insert($fixed.LastIndexOf('</svg>'), $style)
        if ($fixed -ne $svg) {
            [void][xml]$fixed
            [IO.File]::WriteAllText((Resolve-Path -LiteralPath $file).Path, $fixed)
        }
        $width = if ($i -lt 2) { ' width="100%"' } else { '' }
        $image = '<img src="./{0}" alt="{1}"{2} />' -f $file, $alt, $width
        if ($link) { '<a href="{0}">{1}</a>' -f $link, $image } else { $image }
    }
    $result = ($cards[0..1] -join "`n`n") + "`n`n<p align=`"center`">`n  " + ($cards[2..($cards.Count-1)] -join "`n  ") + "`n</p>`n"
    [IO.File]::WriteAllText("$PSScriptRoot/README.md", $result)
}
finally {
    [IO.File]::Delete($temp)
    Pop-Location
}
