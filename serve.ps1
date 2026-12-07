$root = "C:\Users\9F14\.gemini\antigravity\scratch\agent-course-cards"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:8765/")
$listener.Start()
Write-Output "Serving $root at http://localhost:8765/"
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $reqPath = [System.Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
  if ([string]::IsNullOrEmpty($reqPath)) { $reqPath = "index.html" }
  $fullPath = Join-Path $root ($reqPath -replace '/', '\')
  if ((Test-Path $fullPath -PathType Leaf)) {
    $ext = [System.IO.Path]::GetExtension($fullPath).ToLower()
    switch ($ext) {
      ".html" { $ctx.Response.ContentType = "text/html; charset=utf-8" }
      ".png"  { $ctx.Response.ContentType = "image/png" }
      ".jpg"  { $ctx.Response.ContentType = "image/jpeg" }
      ".css"  { $ctx.Response.ContentType = "text/css; charset=utf-8" }
      ".js"   { $ctx.Response.ContentType = "application/javascript; charset=utf-8" }
      ".svg"  { $ctx.Response.ContentType = "image/svg+xml" }
      default { $ctx.Response.ContentType = "application/octet-stream" }
    }
    $bytes = [System.IO.File]::ReadAllBytes($fullPath)
    $ctx.Response.ContentLength64 = $bytes.Length
    $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  } else {
    $ctx.Response.StatusCode = 404
    $msg = [System.Text.Encoding]::UTF8.GetBytes("Not Found: $reqPath")
    $ctx.Response.OutputStream.Write($msg, 0, $msg.Length)
  }
  $ctx.Response.OutputStream.Close()
}
