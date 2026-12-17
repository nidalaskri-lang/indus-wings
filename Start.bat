@echo off
setlocal
title Indus Wings - Local Server
pushd "%~dp0" || exit /b 1

rem Use the Windows HTTP listener. A second launch reuses the same folder and port.
powershell.exe -NoLogo -NoProfile -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$root = (Get-Location).Path;" ^
  "$id = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($root));" ^
  "$types = @{'.html'='text/html; charset=utf-8'; '.js'='text/javascript; charset=utf-8'; '.css'='text/css; charset=utf-8'; '.jpg'='image/jpeg'};" ^
  "foreach ($port in 8080..8090) {" ^
  "  $url = 'http://localhost:' + $port + '/';" ^
  "  $server = New-Object System.Net.HttpListener;" ^
  "  $server.Prefixes.Add($url);" ^
  "  try { $server.Start(); break } catch {" ^
  "    $server.Close();" ^
  "    try {" ^
  "      $probe = Invoke-WebRequest -Uri $url -UseBasicParsing -Method Head -TimeoutSec 1;" ^
  "      if ($probe.Headers['X-Indus-Wings'] -eq $id) { Start-Process $url; exit 0 }" ^
  "    } catch { continue }" ^
  "  }" ^
  "}" ^
  "if (!$server.IsListening) { exit 1 };" ^
  "try {" ^
  "  Write-Host ('Indus Wings   ' + $url);" ^
  "  Write-Host 'Keep this window open. Close it to stop the server.';" ^
  "  Start-Process $url;" ^
  "  while ($server.IsListening) {" ^
  "    $ctx = $server.GetContext();" ^
  "    $reply = $ctx.Response;" ^
  "    try {" ^
  "      $path = $ctx.Request.Url.AbsolutePath;" ^
  "      if ($path -eq '/') { $path = '/index.html' };" ^
  "      $page = $path -match '^/(index|booking|tickets|about|contact)\.html$';" ^
  "      $asset = $path -match '^/(css|js|images)/[\w.-]+\.(css|js|jpg)$';" ^
  "      if (![Net.IPAddress]::IsLoopback($ctx.Request.RemoteEndPoint.Address)) { $reply.StatusCode = 403; continue };" ^
  "      if ($path -eq '/favicon.ico') { $reply.StatusCode = 204; continue };" ^
  "      if (!$page -and !$asset) { $reply.StatusCode = 404; continue };" ^
  "      $file = Join-Path $root $path.TrimStart('/');" ^
  "      if (![IO.File]::Exists($file)) { $reply.StatusCode = 404; continue };" ^
  "      $reply.ContentType = $types[[IO.Path]::GetExtension($file)];" ^
  "      $reply.Headers['Cache-Control'] = 'no-cache';" ^
  "      $reply.Headers['X-Indus-Wings'] = $id;" ^
  "      $bytes = [IO.File]::ReadAllBytes($file);" ^
  "      $reply.ContentLength64 = $bytes.Length;" ^
  "      if ($ctx.Request.HttpMethod -ne 'HEAD') { $reply.OutputStream.Write($bytes,0,$bytes.Length) }" ^
  "    } catch [System.Net.HttpListenerException] { } finally { $reply.Close() }" ^
  "  }" ^
  "} finally { $server.Close() }"
if errorlevel 1 (
    echo Localhost unavailable. Opening the offline site.
    start "" "%~dp0index.html"
)
popd
endlocal
