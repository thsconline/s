
param(
    
    [string]$BaseUrl = "https://www.thsconline.net",

    [string]$RootPath = "..",

    [string]$OutputFile = "..\sitemap.xml"
)

$ErrorActionPreference = "Stop"

$BaseUrl = $BaseUrl.TrimEnd("/")
$RootPath = (Resolve-Path $RootPath).Path

$Extensions = @(".html", ".js", ".css")

$ExcludedDirectories = @(
    "node_modules",
    ".git",
    ".next",
    ".nuxt",
    "dist",
    "build",
    "coverage",
    "vendor",
    "bin",
    "obj"
)

Write-Host "Scanning repository: $RootPath" -ForegroundColor Cyan

$Files = Get-ChildItem -Path $RootPath -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object {
        $File = $_

        $ValidExtension = $Extensions -contains $File.Extension.ToLower()

        $RelativePath = $File.FullName.Substring($RootPath.Length)

        $Excluded = $false

        foreach ($Directory in $ExcludedDirectories) {
            if ($RelativePath -match "(^|[\\/])$([regex]::Escape($Directory))([\\/]|$)") {
                $Excluded = $true
                break
            }
        }

        $ValidExtension -and -not $Excluded
    }

Write-Host "HTML/JS/CSS files found: $($Files.Count)" -ForegroundColor Yellow

$Xml = New-Object System.Xml.XmlDocument

$Declaration = $Xml.CreateXmlDeclaration("1.0", "UTF-8", $null)
$Xml.AppendChild($Declaration) | Out-Null

$Namespace = "http://www.sitemaps.org/schemas/sitemap/0.9"

$UrlSet = $Xml.CreateElement("urlset", $Namespace)
$Xml.AppendChild($UrlSet) | Out-Null

foreach ($File in $Files) {

    $RelativePath = $File.FullName.Substring(
        $RootPath.Length
    ).TrimStart("\", "/")

    $RelativePath = $RelativePath -replace "\\", "/"

    # Skip JS and CSS for Google sitemap.
    # Keep HTML pages only.
    if ($File.Extension -ne ".html") {
        continue
    }

    if ($RelativePath -eq "index.html") {
        $RelativePath = ""
    }
    elseif ($RelativePath.EndsWith("/index.html")) {
        $RelativePath = $RelativePath -replace "/index\.html$", "/"
    }

    $EncodedPath = (
        $RelativePath -split "/" |
        ForEach-Object { [Uri]::EscapeDataString($_) }
    ) -join "/"

    $PageUrl = "$BaseUrl/$EncodedPath"

    $Url = $Xml.CreateElement("url", $Namespace)

    $Loc = $Xml.CreateElement("loc", $Namespace)
    $Loc.InnerText = $PageUrl
    $Url.AppendChild($Loc) | Out-Null

    $LastMod = $Xml.CreateElement("lastmod", $Namespace)
    $LastMod.InnerText = $File.LastWriteTimeUtc.ToString("yyyy-MM-dd")
    $Url.AppendChild($LastMod) | Out-Null

    $UrlSet.AppendChild($Url) | Out-Null
}

$Settings = New-Object System.Xml.XmlWriterSettings
$Settings.Indent = $true
$Settings.Encoding = [System.Text.UTF8Encoding]::new($false)

$Writer = [System.Xml.XmlWriter]::Create($OutputFile, $Settings)

try {
    $Xml.Save($Writer)
}
finally {
    $Writer.Dispose()
}

$PageCount = $UrlSet.ChildNodes.Count

Write-Host ""
Write-Host "Sitemap generated successfully!" -ForegroundColor Green
Write-Host "HTML files found: $($Files | Where-Object Extension -eq '.html' | Measure-Object | Select-Object -ExpandProperty Count)"
Write-Host "URLs in sitemap: $PageCount"
Write-Host "Output: $OutputFile"
