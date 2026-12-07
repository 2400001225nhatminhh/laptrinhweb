using Microsoft.EntityFrameworkCore;
using WebTraSua.Data;

var builder = WebApplication.CreateBuilder(args);

// Tự động lắng nghe biến môi trường PORT khi deploy trên Render
var port = Environment.GetEnvironmentVariable("PORT");
if (!string.IsNullOrEmpty(port))
{
    builder.WebHost.UseUrls($"http://0.0.0.0:{port}");
}

// Add services to the container.
builder.Services.AddControllersWithViews();

// Mặc định dùng SQL Server localhost (DB: webtrasua).
// Khi deploy demo trên Render (USE_SQLITE=true) tự dùng SQLite không cần cấu hình SQL Server cloud.
var useSqlite = string.Equals(
    Environment.GetEnvironmentVariable("USE_SQLITE"),
    "true",
    StringComparison.OrdinalIgnoreCase);

if (useSqlite)
{
    var sqlitePath = Path.Combine(Path.GetTempPath(), "webtrasua.db");
    builder.Services.AddDbContext<AppDbContext>(options =>
        options.UseSqlite($"Data Source={sqlitePath}"));
}
else
{
    builder.Services.AddDbContext<AppDbContext>(options =>
        options.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));
}

// Cấu hình Session lưu thông tin đăng nhập
builder.Services.AddDistributedMemoryCache();
builder.Services.AddSession(options =>
{
    options.IdleTimeout = TimeSpan.FromMinutes(60);
    options.Cookie.HttpOnly = true;
    options.Cookie.IsEssential = true;
});

var app = builder.Build();

// Khởi tạo sẵn bảng & dữ liệu mẫu khi chạy chế độ demo cloud (SQLite)
if (useSqlite)
{
    using var scope = app.Services.CreateScope();
    var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();
    DbSeeder.SeedIfEmpty(db);
}

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
}

app.UseStaticFiles();

app.UseRouting();

app.UseSession();
app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
