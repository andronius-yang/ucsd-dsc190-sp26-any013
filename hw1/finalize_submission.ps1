$ErrorActionPreference = "Stop"

$miktexBin = "C:\Users\andrew\AppData\Local\Programs\MiKTeX\miktex\bin\x64"
$pdflatex = Join-Path $miktexBin "pdflatex.exe"
$pdfunite = Join-Path $miktexBin "pdfunite.exe"
$hwDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$auxPatterns = @("*.aux", "*.log", "*.out", "*.toc", "*.lof", "*.lot", "*.fls", "*.fdb_latexmk", "*.synctex.gz")

Push-Location $hwDir
try {
  & $pdflatex -interaction=nonstopmode -halt-on-error "solutions.tex"
  & $pdflatex -interaction=nonstopmode -halt-on-error "solutions.tex"
  & $pdflatex -interaction=nonstopmode -halt-on-error "implementation_report.tex"
  & $pdflatex -interaction=nonstopmode -halt-on-error "implementation_report.tex"
  & $pdfunite "solutions.pdf" "implementation_report.pdf" "hw1_submission_bundle.pdf"

  foreach ($pattern in $auxPatterns) {
    Get-ChildItem -Path (Join-Path $hwDir $pattern) -File -ErrorAction SilentlyContinue |
      Remove-Item -Force -ErrorAction SilentlyContinue
  }
}
finally {
  Pop-Location
}
