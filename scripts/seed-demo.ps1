param(
    [string]$EnvFile = (Join-Path $PSScriptRoot '..\.env.local')
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
if (-not (Test-Path -LiteralPath $EnvFile)) {
    throw "Create $EnvFile from backend/.env.example and set DB_PASSWORD first."
}

$passwordLine = Get-Content -LiteralPath $EnvFile | Where-Object { $_ -match '^DB_PASSWORD=' } | Select-Object -Last 1
if (-not $passwordLine) { throw 'DB_PASSWORD is missing.' }
$password = $passwordLine.Substring('DB_PASSWORD='.Length)
$container = 'electroshop-sqlserver-1'

function Invoke-Sql([string]$query) {
    & docker exec -e "SQLCMDPASSWORD=$password" $container /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -b -d shop_system_electronics -h -1 -W -Q $query
    if ($LASTEXITCODE -ne 0) { throw "SQL command failed: $query" }
}

foreach ($seed in @(@('product', 'catalog_seed.sql'), @('branch_product_stock', 'stock_seed.sql'))) {
    $count = [int]((Invoke-Sql "SET NOCOUNT ON; SELECT COUNT(*) FROM dbo.$($seed[0])") | Select-Object -First 1)
    if ($count -gt 0) {
        Write-Output "$($seed[0]): $count rows already present; skipped."
        continue
    }
    $source = Join-Path $repo "backend\data\$($seed[1])"
    & docker cp $source "${container}:/tmp/$($seed[1])"
    if ($LASTEXITCODE -ne 0) { throw "Could not copy $source" }
    & docker exec -e "SQLCMDPASSWORD=$password" $container /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -b -d shop_system_electronics -i "/tmp/$($seed[1])"
    if ($LASTEXITCODE -ne 0) { throw "Could not apply $($seed[1])" }
    Write-Output "Applied $($seed[1])."
}
