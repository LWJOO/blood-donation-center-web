<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>비밀번호 확인</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
.pw-check-container { max-width: 390px; margin:68px auto 46px auto; background: #fff; border-radius: 14px; box-shadow: 0 2px 10px #f7e8ea; padding: 36px 28px 32px 28px; text-align:center;}
.pw-check-title { font-size: 1.25rem; font-weight: bold; color: #c82333; margin-bottom:26px; }
input[type='password'] { width: 80%; padding: 10px; margin-bottom: 14px; border:1.4px solid #dedede; border-radius:6px; }
.pw-btn { padding: 10px 36px; border-radius:8px; background: #fff7f7; color:#c82333; font-weight:700; border:1.5px solid #c82333; font-size:1.07rem; cursor:pointer; transition:.13s; }
.pw-btn:hover { background: #c82333; color:#fff; }
.pw-error { color: #a00d22; font-size: 1.02rem; margin-bottom:10px;}
</style>
</head>
<body>
<div class="pw-check-container">
  <div class="pw-check-title">비밀번호 확인</div>
  <form method="post" action="${pageContext.request.contextPath}/checkpw">
    <input type="password" name="password" placeholder="현재 비밀번호 입력" required /><br>
    <c:if test="${not empty errorMsg}">
      <div class="pw-error">${errorMsg}</div>
    </c:if>
    <button type="submit" class="pw-btn">확인</button>
  </form>
</div>
</body>
</html>
