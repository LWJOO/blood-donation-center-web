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
<title>공지사항 작성</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
  /* 간단한 스타일 */
  form { max-width: 600px; margin: 40px auto; }
  label { display: block; margin: 15px 0 5px; }
  input[type="text"], textarea, input[type="date"] { width: 100%; padding: 8px; box-sizing: border-box; }
  button { margin-top: 20px; padding: 10px 20px; background-color: #c82333; color: white; border: none; border-radius: 5px; cursor: pointer; }
  button:hover { background-color: #a91b26; }
</style>
</head>
<body>
<header>
    <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section>
<h2>공지사항 작성</h2>
<form action="${pageContext.request.contextPath}/announcement/write" method="post">
    <label for="title">제목</label>
    <input type="text" id="title" name="title" required maxlength="150">

    <label for="content">내용</label>
    <textarea id="content" name="content" rows="8" required maxlength="2000"></textarea>
    
    <input type="hidden" id="writerNo" name="writerNo" value="${memberVO.userNo}" />
    <br>

    <button type="submit">등록</button>
</form>

</section>
<footer>
    <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
</body>
</html>
