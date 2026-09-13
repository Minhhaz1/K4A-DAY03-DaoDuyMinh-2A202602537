"""Tool schemas and mock execution backend for the library assistant."""
import json
from typing import Any, Dict

TOOLS_SCHEMA = [
    {"name": "search_book", "description": "Tra cứu sách theo tên để biết tác giả, vị trí và tình trạng còn sách.", "parameters": {"type": "object", "properties": {"title": {"type": "string", "description": "Tên sách cần tra cứu"}}, "required": ["title"]}},
    {"name": "get_borrowing_record", "description": "Tra cứu các tài liệu mà độc giả đang mượn bằng mã độc giả.", "parameters": {"type": "object", "properties": {"member_id": {"type": "string", "description": "Mã độc giả, ví dụ SV2026001"}}, "required": ["member_id"]}},
    {"name": "renew_loan", "description": "Gia hạn một sách đang được độc giả mượn nếu sách đủ điều kiện.", "parameters": {"type": "object", "properties": {"member_id": {"type": "string", "description": "Mã độc giả"}, "title": {"type": "string", "description": "Tên sách cần gia hạn"}}, "required": ["member_id", "title"]}},
]

BOOKS = {
    "clean code": {"title": "Clean Code", "author": "Robert C. Martin", "location": "Kệ CNTT-A12", "available_copies": 2, "total_copies": 3},
    "design patterns": {"title": "Design Patterns", "author": "Erich Gamma và cộng sự", "location": "Kệ CNTT-A15", "available_copies": 1, "total_copies": 2},
}
LOANS = {
    "SV2026001": [{"title": "Clean Code", "due_date": "20/09/2026", "renewals_remaining": 1}],
    "SV2026002": [{"title": "Design Patterns", "due_date": "18/09/2026", "renewals_remaining": 0}],
}

def _normalise(value: str) -> str:
    return " ".join(value.strip().lower().split())

def execute_search_book(title: str) -> str:
    book = BOOKS.get(_normalise(title))
    if not book:
        return json.dumps({"status": "NOT_FOUND", "message": f"Không tìm thấy sách '{title}' trong thư viện."}, ensure_ascii=False)
    return json.dumps({"status": "SUCCESS", "data": book}, ensure_ascii=False)

def execute_get_borrowing_record(member_id: str) -> str:
    member_id = member_id.strip().upper()
    loans = LOANS.get(member_id)
    if loans is None:
        return json.dumps({"status": "NOT_FOUND", "message": f"Không tìm thấy độc giả '{member_id}'."}, ensure_ascii=False)
    return json.dumps({"status": "SUCCESS", "member_id": member_id, "loans": loans}, ensure_ascii=False)

def execute_renew_loan(member_id: str, title: str) -> str:
    member_id = member_id.strip().upper()
    loan = next((item for item in LOANS.get(member_id, []) if _normalise(item["title"]) == _normalise(title)), None)
    if not loan:
        return json.dumps({"status": "NOT_FOUND", "message": f"Độc giả {member_id} không đang mượn sách '{title}'."}, ensure_ascii=False)
    if loan["renewals_remaining"] <= 0:
        return json.dumps({"status": "RENEWAL_DENIED", "message": f"Sách '{loan['title']}' đã hết lượt gia hạn."}, ensure_ascii=False)
    new_due_date = "04/10/2026"
    return json.dumps({"status": "SUCCESS", "member_id": member_id, "title": loan["title"], "new_due_date": new_due_date, "message": f"Đã gia hạn '{loan['title']}' đến {new_due_date}."}, ensure_ascii=False)

TOOL_ROUTER = {"search_book": execute_search_book, "get_borrowing_record": execute_get_borrowing_record, "renew_loan": execute_renew_loan}

def dispatch_tool_call(tool_name: str, arguments: Dict[str, Any]) -> str:
    if tool_name not in TOOL_ROUTER:
        return json.dumps({"status": "UNKNOWN_TOOL", "error": f"Tool '{tool_name}' không tồn tại."}, ensure_ascii=False)
    try:
        return TOOL_ROUTER[tool_name](**arguments)
    except (TypeError, ValueError) as error:
        return json.dumps({"status": "EXECUTION_ERROR", "error": str(error)}, ensure_ascii=False)
