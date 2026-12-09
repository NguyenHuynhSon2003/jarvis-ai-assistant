# J.A.R.V.I.S — Trợ lý AI Tìm Kiếm Web & Đa Phương Thức

Ứng dụng trợ lý AI cá nhân xây dựng bằng **FastAPI**, **Google Gemini**, **Tavily Search/Extract** và **SQLite**, hỗ trợ cài đặt như ứng dụng độc lập (**PWA**).

## Tính năng nổi bật

- **Định tuyến thông minh & Tìm kiếm web đa truy vấn**: Tự quyết định khi nào trả lời trực tiếp và khi nào tìm kiếm web (hỗ trợ chế độ **Tìm sâu** đa góc nhìn), tổng hợp kèm trích dẫn nguồn `[1]`, `[2]`...
- **Streaming theo thời gian thực (SSE)**: Chữ hiện dần từng ký tự, hỗ trợ nút **Dừng (`■`)**, **Sao chép** và **Sửa prompt** đồng bộ lịch sử.
- **Hình ảnh & Đa phương thức**:
  - Tự động tìm hình ảnh liên quan trên web (Tavily Images) kèm Lightbox phóng to.
  - Tạo hình ảnh bằng AI (ưu tiên Gemini Image, tự dự phòng Pollinations AI).
  - Gửi ảnh chụp màn hình (`Ctrl+V`), kéo thả PDF và tệp văn bản/mã nguồn để phân tích.
- **Phân tích Video YouTube & Đọc bài báo qua link**: Dán link YouTube công khai hoặc bất kỳ link bài báo/blog nào để J.A.R.V.I.S xem, đọc và tóm tắt chi tiết.
- **Giọng nói**: Nhập bằng Micro (`vi-VN`) và nghe đọc câu trả lời trực tiếp trên trình duyệt.
- **Lưu lịch sử bền vững (SQLite)**: Tự khôi phục cuộc trò chuyện khi F5, thanh lịch sử bên trái (tìm kiếm, đổi tên, xóa phiên).
- **Cá nhân hóa & Giao diện**: Chuyển đổi model nhanh, cài đặt cách xưng hô / phong cách / bộ nhớ cá nhân, tùy chỉnh Sáng/Tối, 16+ màu chủ đạo tự phối màu nền, và cài thành app **PWA**.

## Cài đặt & Chạy trên máy

1. Lấy API key (đều có gói miễn phí):
   - Gemini: https://aistudio.google.com
   - Tavily: https://tavily.com
2. Cài đặt môi trường:
   - **Windows (nhanh nhất — 1 click)**: Click đúp **`setup.bat`** để tự tạo `.venv`, cài thư viện và mở sẵn file `.env` điền 2 API key.
   - **Thủ công (Windows / macOS / Linux)**:
     ```bash
     python -m venv .venv
     # Windows: .venv\Scripts\activate   |   macOS/Linux: source .venv/bin/activate
     pip install -r requirements.txt
     copy .env.example .env            # macOS/Linux: cp .env.example .env
     ```
3. Mở `.env` và điền `GEMINI_API_KEY`, `TAVILY_API_KEY`.
4. Chạy ứng dụng:
   ```bash
   uvicorn app:app --reload
   ```
   Mở http://127.0.0.1:8000 (trên Windows có thể dùng `start_jarvis.bat` hoặc `start_jarvis_silent.vbs` để chạy ngầm).

## Lưu ý bảo mật

- **Không bao giờ commit file `.env` hoặc `chat_history.db`** (đã được loại trừ sẵn trong `.gitignore`).
- Khi deploy công khai (Render, Railway, Fly.io), khai báo biến môi trường trên dashboard của dịch vụ và nên thêm xác thực + rate limit.
