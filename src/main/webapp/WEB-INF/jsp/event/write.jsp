<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    Object loginUser = session.getAttribute("memberVO");
    if (loginUser == null) {
        response.sendRedirect("${pageContext.request.contextPath}/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>이벤트 작성</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
  /* 간단한 스타일 */
  form { max-width: 600px; margin: 40px auto; }
  label { display: block; margin: 15px 0 5px; }
  input[type="text"], textarea, input[type="date"] { width: 100%; padding: 8px; box-sizing: border-box; }
  input[type="file"] { margin-top: 4px; }
  button { margin-top: 20px; padding: 10px 20px; background-color: #c82333; color: white; border: none; border-radius: 5px; cursor: pointer; }
  button:hover { background-color: #a91b26; }
</style>
</head>
<body>
<header>
    <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section>
<h2>이벤트 작성</h2>
<form action="${pageContext.request.contextPath}/event/write" method="post" enctype="multipart/form-data">
    <label for="title">제목</label>
    <input type="text" id="title" name="title" required maxlength="150">

    <label for="content">내용</label>
    <textarea id="content" name="content" rows="8" required maxlength="4000"></textarea>

    <label for="thumbnail">썸네일 이미지</label>
    <input type="file" id="thumbnail" name="thumbnail" accept="image/*" required>

    <label for="image">이벤트 이미지</label>
    <input type="file" id="images" name="images" accept="image/*" required>

    <label for="eventStartDate">이벤트 시작일</label>
    <input type="date" id="eventStartDate" name="eventStartDate" required>

    <label for="eventEndDate">이벤트 종료일</label>
    <input type="date" id="eventEndDate" name="eventEndDate" required>
    
    <label for="condStartDate">이벤트 조건 시작일</label>
    <input type="date" id="condStartDate" name="condStartDate" required>

    <label for="condEndDate">이벤트 조건 종료일</label>
    <input type="date" id="condEndDate" name="condEndDate" required>
    
    <input type="hidden" id="writerNo" name="writerNo" value="${memberVO.userNo}" />
    
    <!-- 이벤트 상품 영역 -->
	<label>이벤트 상품</label>
	<div id="productList"></div>
	<button type="button" id="addProductBtn" style="margin-top:10px;background:#ffeaea;color:#c82333;border:1px solid #c82333;padding:6px 18px;font-weight:600;">
	    상품 추가 +
	</button><br>
    <button type="submit">등록</button>
</form>
<script>
let productIndex = 0;
document.getElementById('addProductBtn').addEventListener('click', function() {
    productIndex++;
    const productDiv = document.createElement('div');
    productDiv.style.marginTop = '8px';
    productDiv.innerHTML =
        '<input type="text" name="eventProducts" ' +
        'placeholder="상품명 입력" required ' +
        'style="width:85%;padding:7px;box-sizing:border-box;"/>' +
        '<button type="button" onclick="this.parentElement.remove()" ' +
        'style="margin-left:3px;color:#c82333;background:#fff;border:1px solid #c82333;border-radius:4px;padding:2px 12px;">삭제</button>';
    document.getElementById('productList').appendChild(productDiv);
});
</script>
</section>
<footer>
    <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
</body>
</html>
