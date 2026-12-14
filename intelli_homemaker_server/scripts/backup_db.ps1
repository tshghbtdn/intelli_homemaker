<#
    backup_db.ps1

    Dump toan bo database (schema + data) ra 1 file .sql duy nhat bang
    pg_dump. Dump dung --clean --if-exists nen file ket qua co the chay lai
    truc tiep de tao/khoi phuc lai schema + du lieu tu dau (giong 1 file
    init.sql), vi du: psql <connection> -f <file>.sql

    Script nay CHI DOC du lieu tu DB (pg_dump), khong sua/xoa gi tren
    server that.

    Cach dung (chay tu trong thu muc intelli_homemaker_server):
        .\scripts\backup_db.ps1                    # dung config "development"
        .\scripts\backup_db.ps1 -Environment staging
        .\scripts\backup_db.ps1 -Environment production

    Yeu cau: pg_dump phai co trong PATH (di kem PostgreSQL client tools;
    neu chua co, them "...\PostgreSQL\<version>\bin" vao PATH).

    Khoi phuc lai tu file dump:
        psql "host=<host> port=<port> dbname=<name> user=<user>" -f <file>.sql
#>

param(
    [string]$Environment = "development",
    [string]$OutDir = "$PSScriptRoot\..\backups"
)

$ErrorActionPreference = "Stop"

function Get-YamlScalar {
    param([string]$Content, [string]$Key)
    $m = [regex]::Match($Content, "(?m)^\s*$Key\s*:\s*'?([^'\r\n#]+)'?\s*(#.*)?$")
    if (-not $m.Success) { return $null }
    return $m.Groups[1].Value.Trim().Trim("'").Trim('"')
}

$configDir = Join-Path $PSScriptRoot "..\config"
$envYamlPath = Join-Path $configDir "$Environment.yaml"
$passwordsYamlPath = Join-Path $configDir "passwords.yaml"

if (-not (Test-Path $envYamlPath)) {
    throw "Khong thay $envYamlPath"
}
if (-not (Test-Path $passwordsYamlPath)) {
    throw "Khong thay $passwordsYamlPath (file nay khong nam trong git, phai co san tren may ban)"
}

$configContent = Get-Content $envYamlPath -Raw
$dbBlockMatch = [regex]::Match($configContent, "(?ms)^database:\s*\r?\n(.*?)(?=^\S|\z)")
if (-not $dbBlockMatch.Success) {
    throw "Khong tim thay muc 'database:' trong $envYamlPath"
}
$dbBlock = $dbBlockMatch.Groups[1].Value

$dbHost = Get-YamlScalar $dbBlock "host"
$dbPort = Get-YamlScalar $dbBlock "port"
$dbName = Get-YamlScalar $dbBlock "name"
$dbUser = Get-YamlScalar $dbBlock "user"

if (-not $dbHost -or -not $dbPort -or -not $dbName -or -not $dbUser) {
    throw "Thieu host/port/name/user trong $envYamlPath (doc duoc: host=$dbHost port=$dbPort name=$dbName user=$dbUser)"
}

$passwordsContent = Get-Content $passwordsYamlPath -Raw
$envBlockMatch = [regex]::Match($passwordsContent, "(?ms)^${Environment}:\s*\r?\n(.*?)(?=^\S|\z)")
if (-not $envBlockMatch.Success) {
    throw "Khong tim thay muc '$Environment`:' trong config/passwords.yaml"
}
$dbPassword = Get-YamlScalar $envBlockMatch.Groups[1].Value "database"
if (-not $dbPassword) {
    throw "Khong doc duoc password database cho moi truong '$Environment' tu config/passwords.yaml"
}

if (-not (Get-Command pg_dump -ErrorAction SilentlyContinue)) {
    throw "Khong tim thay pg_dump trong PATH. Cai PostgreSQL client tools roi thu lai."
}

if (-not (Test-Path $OutDir)) {
    New-Item -ItemType Directory -Path $OutDir | Out-Null
}

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$outFile = Join-Path $OutDir "intelli_homemaker_${Environment}_${timestamp}.sql"

Write-Host "Dang dump database '$dbName' tren ${dbHost}:${dbPort} (moi truong: $Environment) ..."

$env:PGPASSWORD = $dbPassword
try {
    & pg_dump --host=$dbHost --port=$dbPort --username=$dbUser --dbname=$dbName `
        --no-owner --no-privileges --clean --if-exists --format=plain `
        --file=$outFile
    if ($LASTEXITCODE -ne 0) {
        throw "pg_dump thoat voi ma loi $LASTEXITCODE"
    }
} finally {
    Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue
}

Write-Host "Da dump xong: $outFile"
