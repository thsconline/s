@ECHO OFF
CD %~dp0

powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode AllAvailable
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_trueup_feed.ps1
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_create_jsx.ps1
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 1821 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 1822 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 1823 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 1826 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 1828 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 2718 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 2727 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 2728 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5221 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5222 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5223 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5226 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5228 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5231 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5232 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5233 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5236 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5238 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5311 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5312 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5313 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5316 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5318 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5321 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5322 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5323 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5324 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5326 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5328 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5331 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5332 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5333 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5334 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5336 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5338 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5341 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5342 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5343 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5344 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5346 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 5348 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 6521 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 6522 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 6523 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 6526 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode 6528 -SkipFeed
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_update_listing.ps1 -PDFTemplateCode AllAvailable
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_trueup_feed.ps1
powershell.exe -ExecutionPolicy Bypass -File .\thsc_paper_create_jsx.ps1

pause