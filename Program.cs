var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => "Date Time Checker API is running.");

// API 1: DayInMonth
app.MapGet("/api/datetime/days-in-month", (int year, int month) =>
{
    if (year < 1000 || year > 3000)
    {
        return Results.Ok(new DaysInMonthResponse(
            year,
            month,
            0,
            false,
            "Year is out of range. Year must be from 1000 to 3000."
        ));
    }

    if (month < 1 || month > 12)
    {
        return Results.Ok(new DaysInMonthResponse(
            year,
            month,
            0,
            false,
            "Month is out of range. Month must be from 1 to 12."
        ));
    }

    int days = DayInMonth(year, month);

    return Results.Ok(new DaysInMonthResponse(
        year,
        month,
        days,
        true,
        $"Month {month} in year {year} has {days} days."
    ));
});

// API 2: CheckDate
app.MapGet("/api/datetime/check-date", (int year, int month, int day) =>
{
    if (year < 1000 || year > 3000)
    {
        return Results.Ok(new CheckDateResponse(
            year,
            month,
            day,
            false,
            "Year is out of range. Year must be from 1000 to 3000."
        ));
    }

    if (month < 1 || month > 12)
    {
        return Results.Ok(new CheckDateResponse(
            year,
            month,
            day,
            false,
            "Month is out of range. Month must be from 1 to 12."
        ));
    }

    if (day < 1 || day > 31)
    {
        return Results.Ok(new CheckDateResponse(
            year,
            month,
            day,
            false,
            "Day is out of range. Day must be from 1 to 31."
        ));
    }

    bool isValid = CheckDate(year, month, day);

    if (isValid)
    {
        return Results.Ok(new CheckDateResponse(
            year,
            month,
            day,
            true,
            $"{day}/{month}/{year} is correct date time!"
        ));
    }

    int maxDay = DayInMonth(year, month);

    return Results.Ok(new CheckDateResponse(
        year,
        month,
        day,
        false,
        $"{day}/{month}/{year} is NOT correct date time! Month {month} in year {year} has only {maxDay} days."
    ));
});

app.Run();

static int DayInMonth(int year, int month)
{
    switch (month)
    {
        case 1:
        case 3:
        case 5:
        case 7:
        case 8:
        case 10:
        case 12:
            return 31;

        case 4:
        case 6:
        case 9:
        case 11:
            return 30;

        case 2:
            return IsLeapYear(year) ? 29 : 28;

        default:
            return 0;
    }
}

static bool CheckDate(int year, int month, int day)
{
    if (month < 1 || month > 12)
    {
        return false;
    }

    if (day < 1)
    {
        return false;
    }

    int maxDay = DayInMonth(year, month);

    return day <= maxDay;
}

static bool IsLeapYear(int year)
{
    if (year % 400 == 0)
    {
        return true;
    }

    if (year % 100 == 0)
    {
        return false;
    }

    if (year % 4 == 0)
    {
        return true;
    }

    return false;
}

record DaysInMonthResponse(
    int Year,
    int Month,
    int Days,
    bool IsValidInput,
    string Message
);

record CheckDateResponse(
    int Year,
    int Month,
    int Day,
    bool IsValid,
    string Message
);