---
name: viet-sach-lap-trinh
description: Biên tập, kiểm thử và cập nhật sách lập trình tiếng Việt trong repo này; dùng khi sửa chương, code mẫu, lệnh cài đặt, phiên bản hoặc bản HTML/PDF.
---

# Biên tập sách từ góc nhìn người học

1. Đọc chương trước/sau, nguồn Markdown và ví dụ liên quan từ checkout. Mở bản HTML như người đọc. Chọn một câu hỏi thực tế để mở mỗi phần. Sau giải thích, cho một đoạn nhỏ có thể chạy hoặc một bài tự kiểm; nói kết quả kỳ vọng và cách xử lý lỗi hay gặp. Viết tiếng Việt tự nhiên, xưng “bạn” nhất quán. Giải nghĩa thuật ngữ lần đầu; không rút bản thảo thành danh sách tính năng, không thêm câu chuyện hoặc số liệu không có căn cứ.
2. Tách lệnh **tạo project mới** khỏi **chạy project trong repo**. Trước mỗi lệnh, ghi rõ thư mục, SDK tối thiểu, hệ điều hành hoặc dịch vụ cần có. Không trình bày nhiều lệnh thay thế bằng dấu pipe trong block có thể sao chép.
3. Phân loại block: chạy được, cố ý báo lỗi, đoạn trích cần ngữ cảnh, hoặc minh họa lý thuyết. Chạy đúng lệnh hiển thị, đối chiếu stdout/exit/diagnostic. Test code mẫu không thay việc xác minh các nhận định trong văn bản.
4. Thông tin dễ đổi phải có nguồn chính thức cạnh nhận định và mốc ngày rà. Phân biệt **phiên bản dùng cho sách**, **phiên bản còn hỗ trợ** và **phiên bản mới phát hành**. Không tự đổi toolchain, nâng dependency hoặc tuyên bố các chapter cũ tương thích nếu chưa kiểm.
5. Dựng lại HTML từ nguồn, kiểm liên kết trang-mã, mục lục và màn hình hẹp. PDF dựng riêng; chỉ ghi “đã cập nhật PDF” khi thực sự dựng và xác minh PDF. Không thay đổi artifact lớn không liên quan.
6. Khi duyệt, báo commit, toolchain, lệnh thực chạy, số nhóm đạt và phần bỏ qua. Nếu chỉ kiểm smoke thì ghi đúng “smoke”, không tuyên bố chạy cả sách. Không commit/push/release nếu tác giả chưa yêu cầu.

## Hiểu cấu trúc Java

- Nguồn: `book/<phần>/chNN-*.md`, mục lục: `book/manifest.json`, ví dụ: `code/chNN-*/`; không biên tập `dist/` bằng tay.
- Mốc Java 21. Bản JDK mới hơn phải chỉ rõ `--release 21` khi xác minh Java SE; chạy cả runtime 21 khi khẳng định tương thích đầu-cuối. Đọc [Java SE Support Roadmap](https://www.oracle.com/java/technologies/java-se-support-roadmap.html), JEP hoặc API đúng phiên bản cho nội dung JDK thay đổi.
- `npm ci && npm run build`; `bash tools/smoke-code.sh` cho ví dụ Java SE đại diện. Maven/JUnit/JDBC là phạm vi kiểm riêng với dependency và dữ liệu thử nghiệm; không chạy trên CSDL thật.
