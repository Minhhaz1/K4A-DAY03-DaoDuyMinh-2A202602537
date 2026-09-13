# 📊 BÁO CÁO THU HOẠCH NGHIỆM THU BÀI LAB 3 (BƯỚC 3 — SUBMISSION ARTIFACT)

> **Họ và Tên Học viên:** [Đào Duy Minh]  
> **Mã Sinh Viên / Mã Học viên:** [2A202602537]  
> **Chủ đề Lựa chọn:** [Trợ lý Quản lý Thư viện & Tài liệu]

---

## 1. BẢNG CHẤM ĐIỂM AGENTIC FIT SCORING MATRIX (ĐÁNH GIÁ CHỦ ĐỀ)

| Tiêu chí Đánh giá           | Mức độ (1 - 5) | Giải trình chi tiết lý do chọn điểm                                                                                                                                                       |
| :-------------------------- | :------------: | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1. Multi-step Reasoning** |     4 / 5      | Một yêu cầu có thể cần nhiều bước: xác định tài liệu -> tìm vị trí/kệ -> kiểm tra tình trạng -> kiểm tra người dùng có đủ điều kiện mượn/gia hạn -> thực hiện gia hạn -> xác nhận kết quả |
| **2. Tool Interaction**     |     5 / 5      | Cần tương tác với các hệ thống bên ngoài như CSDL thư viện/MCP Server để tra cứu sách, thông tin người dùng, lịch sử mượn-trả và thực hiện gia hạn                                        |
| **3. Dynamic Decision**     |     5 / 5      | QUyết định tiếp theo phụ thuộc vào kết quả trước. Ví dụ sách đang được muợn -> kiểm tra ngày mượn ngày phải trả, nếu nguoi dùng đủ điều kiện mượn tiếp -> tieesp tục gia hạn              |
| **4. Long Horizon Goal**    |     2 / 5      | Có mục tieu xuyên suốt là hoàn thành yêu cầu của người dùng nhưng tác vụ chỉ kéo dài trong vài bước và thường hoàn thành trong luot tương tác chưa phải Long horizon lắm                  |
| **TỔNG ĐIỂM AGENTIC FIT**   |    16 / 20     | Phù hợp để triển khai Agentic System vì có tool interaction mạnh, quết định động và quy trình nhieu bước                                                                                  |

---

## 2. TRÍCH XUẤT KẾT QUẢ WATERFALL TRACE LOG (SAU KHI CHẠY TEST SUITE TRÊN API THẬT)

> ⚠️ **YÊU CẦU NGHIỆM THU:** Mở tệp `.env` điền `GEMINI_API_KEY` (hoặc `OPENAI_API_KEY`) để kết nối LLM thật trước khi thực thi `python src/app.py --all`. Bài nộp chỉ dùng Mock Offline Provider sẽ không đạt điểm nghiệm thực tế.

Dán 1 đoạn trích xuất log tiêu biểu từ file `docs/trace_waterfall.json` sinh ra từ phản hồi LLM API thật:

```json
[
  {
    "step": 1,
    "query": "bạn có những sách gì",
    "action_type": "FINAL_ANSWER",
    "thought": "Gemini phản hồi trực tiếp bằng văn bản (không cần gọi công cụ).",
    "output": "Tôi không thể liệt kê toàn bộ danh mục sách của thư viện cùng một lúc, nhưng tôi có thể giúp bạn:\n\n1. **Tra cứu sách theo tên**: Kiểm tra tác giả, vị trí kệ sách và tình trạng còn/hết sách (ví dụ: *\"Tìm sách Lập trình Python\"* hoặc *\"Sách Cấu trúc dữ liệu có sẵn không?\"*).\n2. **Kiểm tra lịch sử mượn trả**: Tra cứu các tài liệu bạn đang mượn bằng mã độc giả.\n3. **Gia hạn mượn sách**: Gia hạn thời gian mượn sách trực tuyến.\n\nBạn đang muốn tìm quyển sách hoặc chủ đề cụ thể nào? Hãy cung cấp tên sách để tôi tra cứu giúp bạn nhé!",
    "latency_ms": 3699.95
  }
]
```

---

## 3. TỔNG KẾT KẾT QUẢ NGHIỆM THU & NỘP BÀI

- [ ] Đã điền API Key thật trong `.env` và xác nhận Agent chạy mượt mà trên LLM API thật (Gemini/OpenAI).
- **Tổng số Test Cases đã chạy thành công:** 5 / 5 test cases.
- **Số lượt gọi Tool qua MCP Server chính xác:** 5 lượt.
- **Kết quả đẩy Repo nộp bài:** [ ] Đã Commit và Push mã nguồn thành công lên GitHub cá nhân.

---

> ✅ **HOÀN TẤT NỘP BÀI:** Sao chép đường link GitHub Repository cá nhân của bạn và dán vào ô nộp bài trên hệ thống LMS VLearn để hoàn tất Bài Lab 3!
