# J.A.R.V.I.S — Trợ lý AI Tìm Kiếm Web & Đa Phương Thức

Ứng dụng trợ lý AI cá nhân xây dựng bằng **FastAPI**, **Google Gemini**, **Tavily Search/Extract** và **SQLite**, hỗ trợ cài đặt như ứng dụng độc lập (**PWA**).

## Tính năng nổi bật

- **Định tuyến thông minh & Tìm kiếm web đa truy vấn**: Phân biệt rõ câu hỏi vs lệnh thực thi, tự động thử lại & chuyển model dự phòng khi Gemini quá tải (`503/429`), tổng hợp kèm trích dẫn nguồn `[1]`, `[2]`...
- **Streaming mượt 60fps (SSE)**: Hỗ trợ **Dừng (`■`)**, **Tạo lại (`↻`)**, **Sao chép**, **Sửa prompt**, **Đánh dấu lưu tin nhắn (`★`)**, và nút tinh chỉnh nhanh 1-click (**Ngắn hơn / Sâu hơn / Dịch**).
- **Hình ảnh, Tạo tệp & Sơ đồ trực quan**:
  - Tự động kèm hình ảnh liên quan trên web ở mọi câu trả lời; khi yêu cầu tìm ảnh cụ thể sẽ lọc AI chuẩn sắc thái và hiển thị bộ ảnh cỡ lớn.
  - Tạo hình ảnh bằng AI, tạo & tải trực tiếp file **Word (`.docx`), Excel (`.xlsx`), PDF (`.pdf`)** và mã nguồn; tự dựng sơ đồ **Mermaid** và xem trước trực tiếp **HTML/SVG**.
  - Gửi ảnh chụp màn hình (`Ctrl+V`), kéo thả PDF và tệp văn bản/mã nguồn để phân tích.
- **Phân tích Video YouTube, Đọc bài báo & Kho tài liệu cá nhân (RAG)**: Dán link YouTube/bài báo hoặc tải tài liệu riêng vào kho RAG để J.A.R.V.I.S tra cứu xuyên suốt mọi cuộc trò chuyện.
- **Giọng nói & Hội thoại rảnh tay 100% (`🎧`)**: Tự bật micro nghe → tự gửi → tự đọc câu trả lời → tự nghe tiếp liên tục.
- **Năng suất & Quản lý dữ liệu (SQLite)**: Tìm kiếm toàn văn trong mọi tin nhắn (`Ctrl+Shift+F`), **Thư viện Prompt mẫu (`⭐`)**, **Sổ việc cần làm**, **Auto-Memory**, ghim phiên, xuất Markdown, bảng thống kê & **Sao lưu / Khôi phục JSON 1-click**.
- **Giao diện tương tác sống động**: 5 bộ giao diện 1-click, 16+ màu chủ đạo tự phối nền, tùy chỉnh cỡ chữ (`Nhỏ/Vừa/Lớn`), thanh tiến độ đọc, **Đồng hồ Trái Đất thời gian thực + Pomodoro 25 phút**, cùng **7 nhân vật siêu anh hùng/hoạt hình + tải ảnh/GIF riêng** có ánh mắt dõi theo chuột, kéo-thả đổi quỹ đạo và mini-game bắt vật biểu tượng về Trái Đất!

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
