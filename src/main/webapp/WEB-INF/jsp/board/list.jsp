<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="kr.ac.kopo.board.vo.BoardVO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import = "java.sql.Connection" %>
<%@ page import="java.sql.ResultSet"%>
<%@ page import="java.sql.PreparedStatement"%>
<%@ taglib prefix = "c" uri = "jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시판리스트</title>
<script>
	window.onload = function() {
		let addBtn = document.querySelector('#addBtn')
		addBtn.addEventListener('click', function() {
			location.href = "${pageContext.request.contextPath}/board/write"
		})
	}
</script>

<link rel = "stylesheet" href = "${pageContext.request.contextPath}/resources/css/layout.css">
<link rel = "stylesheet" href = "${pageContext.request.contextPath}/resources/css/board.css">
</head>
<body>
	<header>
		<jsp:include page = "/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
	<section>
		<div align = "center">
			<hr>
			<h2>전체게시판</h2>
			<hr>
			<br>
			
			<table border = "1" style = "width : 95%;">
				<tr>
					<th width = "7%">번호</th>
					<th>제목</th>
					<th width = "15%">작성자</th>
					<th width = "17%">등록일</th>
				</tr>
				<c:forEach items="${ boardList }" var="board">
					<tr>
						<td>${ board.no }</td>
						<td>
							<c:choose>
								<c:when test="${ empty userVO }">
									<c:out value = "${ board.title }" />
								</c:when>
							</c:choose>
							<c:choose>
								<c:when test="${ not empty userVO }">
									<a href = "${pageContext.request.contextPath}/board/detail?no=${ board.no }">
										<c:out value = "${ board.title }" />
									</a>
								</c:when>
							</c:choose>
							<c:choose>
								<c:when test="${ not empty userVO }">
									<a href = "${pageContext.request.contextPath}/board/${ board.no }">
										<c:out value = "${ board.title }" />
									</a>
								</c:when>
							</c:choose>
						</td>
						<td>${ board.writer }</td>
						<td>${ board.regDate }</td>
					</tr>
				</c:forEach>
			</table>
			<br>
			<c:choose>
				<c:when test="${ empty userVO }">
					<button id = "addBtn">새글등록</button>
				</c:when>
			</c:choose>
		</div>
	</section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp" />
	</footer>
</body>
</html>

