$ErrorActionPreference = 'Stop'
$outputDirectory = Join-Path (Get-Location) 'content\fixtures\synthetic-panorama-v1\assets'
New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
Add-Type -AssemblyName System.Speech
$synthesizer = [System.Speech.Synthesis.SpeechSynthesizer]::new()
try {
    $outputPath = Join-Path $outputDirectory 'narration-en.wav'
    $synthesizer.SetOutputToWaveFile($outputPath)
    $synthesizer.Speak('This is a synthetic engineering demonstration. It does not depict a real place, historical period, or archaeological reconstruction. Use touch to look around, and open Sources to review its artistic confidence label.')
} finally {
    $synthesizer.Dispose()
}

