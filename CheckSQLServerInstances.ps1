# Script PowerShell để kiểm tra các SQL Server instances có sẵn
# Chạy script này trong PowerShell với quyền Administrator

Write-Host "=== Kiểm tra SQL Server Instances ===" -ForegroundColor Green
Write-Host ""

# Kiểm tra LocalDB instances
Write-Host "1. Kiểm tra LocalDB instances:" -ForegroundColor Yellow
try {
    $localdbInfo = & sqllocaldb info
    if ($localdbInfo) {
        Write-Host "   LocalDB instances được tìm thấy:" -ForegroundColor Cyan
        foreach ($instance in $localdbInfo) {
            $status = & sqllocaldb info $instance 2>&1
            Write-Host "   - $instance" -ForegroundColor White
        }
    } else {
        Write-Host "   Không tìm thấy LocalDB instances" -ForegroundColor Red
    }
} catch {
    Write-Host "   LocalDB không được cài đặt hoặc không có trong PATH" -ForegroundColor Red
}

Write-Host ""

# Kiểm tra SQL Server services
Write-Host "2. Kiểm tra SQL Server services:" -ForegroundColor Yellow
$services = Get-Service | Where-Object { $_.Name -like "*SQL*" -or $_.DisplayName -like "*SQL*" }
if ($services) {
    foreach ($service in $services) {
        $statusColor = if ($service.Status -eq "Running") { "Green" } else { "Red" }
        Write-Host "   - $($service.DisplayName): $($service.Status)" -ForegroundColor $statusColor
        if ($service.Status -eq "Running") {
            Write-Host "     Service Name: $($service.Name)" -ForegroundColor Gray
        }
    }
} else {
    Write-Host "   Không tìm thấy SQL Server services" -ForegroundColor Red
}

Write-Host ""

# Thử kết nối với các connection strings phổ biến
Write-Host "3. Gợi ý các connection strings để thử:" -ForegroundColor Yellow
Write-Host "   - (localdb)\MSSQLLocalDB (LocalDB mặc định)" -ForegroundColor Cyan
Write-Host "   - .\SQLEXPRESS (SQL Server Express)" -ForegroundColor Cyan
Write-Host "   - . (SQL Server mặc định trên máy local)" -ForegroundColor Cyan
Write-Host "   - localhost (SQL Server trên máy local)" -ForegroundColor Cyan

Write-Host ""
Write-Host "=== Hướng dẫn ===" -ForegroundColor Green
Write-Host "1. Nếu thấy LocalDB instance, dùng: (localdb)\MSSQLLocalDB" -ForegroundColor White
Write-Host "2. Nếu thấy SQL Server Express đang chạy, dùng: .\SQLEXPRESS" -ForegroundColor White
Write-Host "3. Nếu thấy SQL Server service đang chạy, dùng: . hoặc localhost" -ForegroundColor White
Write-Host "4. Cập nhật connection string trong Web.config với giá trị phù hợp" -ForegroundColor White

