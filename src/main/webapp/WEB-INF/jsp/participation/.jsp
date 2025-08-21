<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel = "stylesheet" href = "${pageContext.request.contextPath}/resources/css/layout.css">
<link rel = "stylesheet" href = "${pageContext.request.contextPath}/resources/css/board.css">
</head>
<body>
	<header>
		<jsp:include page = "/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
	<section>
		헌혈 필요성
	</section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp" />
	</footer>
</body>
</html>