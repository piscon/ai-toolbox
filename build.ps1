#Requires -Version 7.0
$ErrorActionPreference = 'Stop'

$docs = Join-Path $PSScriptRoot 'docs'
$cards = Join-Path $PSScriptRoot 'tools'
$cardOutput = Join-Path $docs 'tools'
$readme = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'README.md') -Raw
$rules = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'AGENTS.md') -Raw
$headings = @('元数据', '什么时候用', '怎么装', '怎么用', '别用它做什么')

function New-Page($Title, $Prefix, $Content) {
    $safeTitle = [System.Net.WebUtility]::HtmlEncode($Title)
    @"
<!doctype html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$safeTitle</title>
<link rel="stylesheet" href="${Prefix}site.css">
<script defer src="${Prefix}site.js"></script>
</head>
<body>
<header>
<nav aria-label="网站导航">
<a class="brand" href="${Prefix}index.html"><span class="brand-mark" aria-hidden="true">AI</span>工具速查库</a>
<a href="${Prefix}rules.html">收录规则</a>
</nav>
</header>
<main>$Content</main>
</body>
</html>
"@
}

$pages = @{}
$indexed = @([regex]::Matches($readme, '\]\(tools/([a-z0-9]+(?:-[a-z0-9]+)*)\.md\)') |
    ForEach-Object { $_.Groups[1].Value })
$files = @(Get-ChildItem -LiteralPath $cards -Filter '*.md' -File)
if ((($files.BaseName | Sort-Object) -join '|') -cne (($indexed | Sort-Object) -join '|')) {
    throw '请为 tools/ 下的每张卡片在 README.md 中保留恰好一条链接。'
}

foreach ($file in $files) {
    $card = Get-Content -LiteralPath $file.FullName -Raw
    $title = [regex]::Match($card, '\A# ([^\r\n]+)').Groups[1].Value
    $cardHeadings = [regex]::Matches($card, '(?m)^## ([^\r\n]+)') |
        ForEach-Object { $_.Groups[1].Value }
    if (!$title -or ($cardHeadings -join '|') -ne ($headings -join '|')) {
        throw "请检查 $($file.Name) 的标题和五个固定小节。"
    }
    $html = (ConvertFrom-Markdown -InputObject $card).Html
    $plain = [System.Net.WebUtility]::HtmlDecode(($html -replace '<[^>]+>', ' ')).Trim()
    if (($plain -replace '\s', '').Length -gt 300) {
        throw "$($file.Name) 超过 300 字。"
    }
    $html = $html -replace '\[(全局一次|按项目安装)\]', '<span class="install-scope">[$1]</span>'
    $pages["tools/$($file.BaseName).html"] = New-Page "$title · AI 工具速查库" '../' "<article>$html</article>"
}

$indexHtml = (ConvertFrom-Markdown -InputObject $readme).Html
$indexHtml = $indexHtml -replace 'href="(tools/[a-z0-9-]+)\.md"', 'href="$1.html"'
$indexHtml = $indexHtml.Replace('href="AGENTS.md"', 'href="rules.html"')
$indexHtml = $indexHtml -replace '(?s)\A(<h1\b.*?</h1>\s*<p>.*?</p>)', '<section class="hero">$1</section>'
$search = @'
<label class="search-label" for="pain-search">搜索痛点或工具</label>
<input id="pain-search" type="search" placeholder="例如：前端、旧写法" autocomplete="off">
<p id="search-status" role="status"></p>
'@
$indexHtml = $indexHtml.Replace('<table>', "$search`n<table>")
$pages['index.html'] = New-Page 'AI 工具速查库' './' $indexHtml
$rulesHtml = (ConvertFrom-Markdown -InputObject $rules).Html
$pages['rules.html'] = New-Page '收录规则 · AI 工具速查库' './' "<article>$rulesHtml</article>"

New-Item -ItemType Directory -Force -Path $cardOutput | Out-Null
foreach ($page in $pages.GetEnumerator()) {
    Set-Content -LiteralPath (Join-Path $docs $page.Key) -Value $page.Value -Encoding utf8
}
Get-ChildItem -LiteralPath $cardOutput -Filter '*.html' -File |
    Where-Object { !$pages.ContainsKey("tools/$($_.Name)") } |
    Remove-Item
Write-Output "已生成 $($files.Count) 张速查卡。"
