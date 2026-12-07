using WebTraSua.Models;

namespace WebTraSua.Data
{
    public static class DbSeeder
    {
        public static void SeedIfEmpty(AppDbContext db)
        {
            db.Database.EnsureCreated();

            if (!db.Users.Any())
            {
                db.Users.AddRange(
                    new User { Username = "admin", Password = "123456", FullName = "Quản Trị Viên" },
                    new User { Username = "khachhang", Password = "123456", FullName = "Nguyễn Văn A" }
                );
                db.SaveChanges();
            }

            if (!db.Products.Any())
            {
                db.Products.AddRange(
                    new Product
                    {
                        Name = "Trà Sữa Trân Châu Đường Đen",
                        Price = 35000,
                        Description = "Sự kết hợp hoàn hảo giữa hồng trà ủ lạnh đậm vị, sữa tươi thanh béo và trân châu đường đen nấu chậm dẻo mềm thơm lừng. Vị ngọt vừa phải, thích hợp dùng kèm đá mát lạnh.",
                        ImageUrl = "/images/trasua-duongden.svg"
                    },
                    new Product
                    {
                        Name = "Trà Sữa Matcha Kem Cheese",
                        Price = 42000,
                        Description = "Bột trà xanh Matcha Nhật Bản nguyên chất hòa quyện cùng sữa tươi mềm mịn, phủ lớp kem phô mai mặn béo thơm ngậy phía trên tạo nên hậu vị thanh mát khó quên.",
                        ImageUrl = "/images/trasua-matcha.svg"
                    },
                    new Product
                    {
                        Name = "Trà Sữa Ô Long Rang",
                        Price = 38000,
                        Description = "Trà Ô Long tuyển chọn được rang thơm dịu nhẹ, pha cùng sữa béo chuẩn vị Đài Loan. Hương trà đậm đà, ít ngọt, mang lại cảm giác thư giãn dễ chịu.",
                        ImageUrl = "/images/trasua-olong.svg"
                    },
                    new Product
                    {
                        Name = "Trà Sữa Khoai Môn Nghiền",
                        Price = 40000,
                        Description = "Khoai môn tươi hấp chín nghiền mịn kết hợp cùng trà sữa thơm béo, tạo nên màu tím tự nhiên bắt mắt và độ bùi béo đặc trưng trong từng ngụm trà.",
                        ImageUrl = "/images/trasua-khoaimon.svg"
                    },
                    new Product
                    {
                        Name = "Trà Sữa Socola Trân Châu",
                        Price = 39000,
                        Description = "Socola nguyên chất đậm đà hòa quyện với lớp sữa mịn màng cùng trân châu dai giòn. Lựa chọn lý tưởng cho tín đồ yêu thích vị ngọt béo nồng nàn.",
                        ImageUrl = "/images/trasua-socola.svg"
                    },
                    new Product
                    {
                        Name = "Trà Sữa Dâu Tây Kem Sữa",
                        Price = 45000,
                        Description = "Mứt dâu tây tươi chua ngọt tự nhiên kết hợp với trà sữa thanh mát và lớp milkfoam mịn nhẹ. Hương vị tươi mới, ngọt dịu và cực kỳ bắt vị.",
                        ImageUrl = "/images/trasua-dautay.svg"
                    }
                );
                db.SaveChanges();
            }
        }
    }
}
