<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bài tập Java Web - Chương 8 &amp; 9</title>
    <style>
        * {
            box-sizing: border-box;
        }
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif;
            background: #f4f7f9;
            color: #222;
            margin: 0;
            padding: 40px 20px;
        }
        .container {
            max-width: 760px;
            margin: 0 auto;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
            padding: 32px;
        }
        h1 {
            margin-top: 0;
            color: #00796b;
            font-size: 1.75rem;
        }
        p.subtitle {
            color: #555;
            margin-bottom: 24px;
        }
        .card-list {
            display: grid;
            gap: 16px;
        }
        .card {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 18px 20px;
            border: 1px solid #e0e6ed;
            border-radius: 8px;
            text-decoration: none;
            color: inherit;
            transition: border-color 0.2s, box-shadow 0.2s, transform 0.15s;
        }
        .card:hover {
            border-color: #00796b;
            box-shadow: 0 4px 12px rgba(0, 121, 107, 0.12);
            transform: translateY(-2px);
        }
        .card h2 {
            margin: 0 0 4px 0;
            font-size: 1.1rem;
            color: #00796b;
        }
        .card p {
            margin: 0;
            font-size: 0.92rem;
            color: #555;
        }
        .badge {
            background: #e0f2f1;
            color: #00695c;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            white-space: nowrap;
            margin-left: 16px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Bài tập Java Web (Chương 8 &amp; 9)</h1>

        <div class="card-list">
            <a class="card" href="${pageContext.request.contextPath}/emailList">
                <div>
                    <h2>Chapter 8 - Exercise 1</h2>
                </div>
                <span class="badge">Mở</span>
            </a>

            <a class="card" href="${pageContext.request.contextPath}/download">
                <div>
                    <h2>Chapter 9 - Exercise 1</h2>
                </div>
                <span class="badge">Mở</span>
            </a>

            <a class="card" href="${pageContext.request.contextPath}/loadProducts">
                <div>
                    <h2>Chapter 9 - Exercise 2</h2>
                </div>
                <span class="badge">Mở</span>
            </a>
        </div>
    </div>
</body>
</html>
