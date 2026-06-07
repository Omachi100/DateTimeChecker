$baseUrl = "http://localhost:5000"

$total = 0
$passed = 0
$failed = 0

$tests = @(
    @{
        Id = "API-DIM-01"
        Description = "Get days in February of leap year"
        Url = "/api/datetime/days-in-month?year=2024&month=2"
        Property = "days"
        Expected = 29
    },
    @{
        Id = "API-DIM-02"
        Description = "Get days in February of non-leap year"
        Url = "/api/datetime/days-in-month?year=2023&month=2"
        Property = "days"
        Expected = 28
    },
    @{
        Id = "API-DIM-03"
        Description = "Get days in month with 31 days"
        Url = "/api/datetime/days-in-month?year=2024&month=1"
        Property = "days"
        Expected = 31
    },
    @{
        Id = "API-DIM-04"
        Description = "Get days in month with 30 days"
        Url = "/api/datetime/days-in-month?year=2024&month=4"
        Property = "days"
        Expected = 30
    },
    @{
        Id = "API-CD-01"
        Description = "Check valid leap year date"
        Url = "/api/datetime/check-date?year=2024&month=2&day=29"
        Property = "isValid"
        Expected = $true
    },
    @{
        Id = "API-CD-02"
        Description = "Check invalid non-leap year date"
        Url = "/api/datetime/check-date?year=2023&month=2&day=29"
        Property = "isValid"
        Expected = $false
    },
    @{
        Id = "API-CD-03"
        Description = "Check invalid April 31"
        Url = "/api/datetime/check-date?year=2024&month=4&day=31"
        Property = "isValid"
        Expected = $false
    },
    @{
        Id = "API-CD-04"
        Description = "Check valid maximum boundary date"
        Url = "/api/datetime/check-date?year=3000&month=12&day=31"
        Property = "isValid"
        Expected = $true
    },
    @{
        Id = "API-CD-05"
        Description = "Check invalid month above range"
        Url = "/api/datetime/check-date?year=2024&month=13&day=1"
        Property = "isValid"
        Expected = $false
    },
    @{
        Id = "API-CD-06"
        Description = "Check invalid day below range"
        Url = "/api/datetime/check-date?year=2024&month=1&day=0"
        Property = "isValid"
        Expected = $false
    }
)

Write-Host "=============================================="
Write-Host " DATE TIME CHECKER - AUTOMATED API TEST DEMO "
Write-Host "=============================================="
Write-Host ""

foreach ($test in $tests) {
    $total++

    try {
        $response = Invoke-RestMethod -Uri ($baseUrl + $test.Url) -Method Get
        $actual = $response.PSObject.Properties[$test.Property].Value

        if ($actual -eq $test.Expected) {
            $passed++
            Write-Host "[PASS] $($test.Id) - $($test.Description)" -ForegroundColor Green
        }
        else {
            $failed++
            Write-Host "[FAIL] $($test.Id) - $($test.Description)" -ForegroundColor Red
        }

        Write-Host "       URL      : $($test.Url)"
        Write-Host "       Expected : $($test.Expected)"
        Write-Host "       Actual   : $actual"
        Write-Host ""
    }
    catch {
        $failed++
        Write-Host "[FAIL] $($test.Id) - $($test.Description)" -ForegroundColor Red
        Write-Host "       Error: $($_.Exception.Message)"
        Write-Host ""
    }
}

Write-Host "=============================================="
Write-Host " API TEST SUMMARY "
Write-Host "=============================================="
Write-Host "Total API test cases : $total"
Write-Host "Passed               : $passed"
Write-Host "Failed               : $failed"
Write-Host "=============================================="

if ($failed -gt 0) {
    Write-Host "Some API test cases failed." -ForegroundColor Red
    exit 1
}
else {
    Write-Host "All API test cases passed." -ForegroundColor Green
    exit 0
}