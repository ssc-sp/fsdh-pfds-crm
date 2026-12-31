# Requires Node.js with npx. Mermaid CLI numbers diagrams in Markdown from 1.
# ./scripts/render_mermaid_files.ps1 -All
# ./scripts/render_mermaid_files.ps1 workflow_flow_chart.md
# ./scripts/render_mermaid_files.ps1 -Files workflow_flow_chart.md, another.mmd
[CmdletBinding()]
param(
    [Parameter(Mandatory, ParameterSetName = 'All')]
    [switch]$All,

    [Parameter(Mandatory, ParameterSetName = 'Selected', Position = 0)]
    [string[]]$Files
)

$ErrorActionPreference = 'Stop'
$diagramDir = Join-Path (Split-Path -Parent $PSScriptRoot) 'docs/mermaid'
$sources = Get-ChildItem -LiteralPath $diagramDir -File |
    Where-Object { $_.Extension -in '.md', '.mmd', '.mermaid' }

if (-not $All) {
    foreach ($name in $Files) {
        if ($name -notin $sources.Name) {
            throw "No .md, .mmd or .mermaid file named '$name' in $diagramDir"
        }
    }
    $sources = $sources | Where-Object { $_.Name -in $Files }
}

$npx = (Get-Command npx -CommandType Application | Select-Object -First 1).Source
foreach ($source in $sources) {
    $output = [System.IO.Path]::ChangeExtension($source.FullName, '.png')
    & $npx --yes --package '@mermaid-js/mermaid-cli@12.2.0' mmdc -i $source.FullName -o $output
    if ($LASTEXITCODE -ne 0) {
        throw "Mermaid failed to render $($source.Name)"
    }
}
