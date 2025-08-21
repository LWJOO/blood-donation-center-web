<%@page import="kr.ac.kopo.board.dao.BoardDAOImpl"%>
<%@page import="kr.ac.kopo.board.dao.BoardDAO"%>
<%@page import="kr.ac.kopo.board.vo.BoardVO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
	#content > * {
		width: 80%;
	}
	td {
		padding-left: 10px; 
	}
</style>

<script>
	window.onload = function() {
		let reBtn = document.querySelector('#reBtn')
		reBtn.addEventListener('click', function() {
			let no = this.value;
			location.href = "${pageContext.request.contextPath}/board/reWriteForm.jsp?no=" + no
		})

		let delBtn = document.querySelector('#delBtn')		
		delBtn.addEventListener('click', function() {
			if (confirm('정말 삭제하시겠습니까?')) {
				let no = this.value;
				location.href = "${pageContext.request.contextPath}/board/delete.do?no=" + no
			}
		})

		let listBtn = document.querySelector('#listBtn')
		listBtn.addEventListener('click', function() {
			location.href = 'list.do'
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
		<div align = "center" id = "content">
			<hr>
			<h2>상세게시글</h2>
			<hr>
			<table border = "1" style = "width: 100%;">
				<tr>
					<th width = "27%">번호</th>
					<td>${ board.no }</td>
				</tr>
				<tr>
					<th width = "27%">제목</th>
					<td><c:out value = "${ board.title }"/></td>
				</tr>
				<tr>
					<th width = "27%">작성자</th>
					<td>${ board.writer }</td>
				</tr>
				<tr>
					<th width = "27%">내용</th>
					<td><c:out value = "${ board.content }"/></td>
				</tr>
				<tr>
					<th width = "27%">조회수</th>
					<td>${ board.viewCnt }</td>
				</tr>
				<tr>
					<th width = "27%">작성일</th>
					<td>${ board.regDate }</td>
				</tr>
			</table>
			<br>
			<button id="listBtn">목록</button>
			<button id="reBtn"  value = "${ board.no }">수정</button>
			<button id="delBtn" value = "${ board.no }">삭제</button>
		</div>
	</section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp" />
	</footer>
</body>
</html>

