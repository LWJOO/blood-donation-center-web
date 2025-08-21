<%@page import="kr.ac.kopo.board.vo.BoardVO"%>
<%@page import="kr.ac.kopo.board.dao.BoardDAOImpl"%>
<%@page import="kr.ac.kopo.board.dao.BoardDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
/*
	작업순서
	1. 파라미터 추출
	2. DB에서 해당 게시글 조회
	3. 조회된 게시글 공유영역 저장
	4. 화면 출력
*/
	int no = Integer.parseInt(request.getParameter("no"));
	
	BoardDAO boardDao = new BoardDAOImpl();
	BoardVO board = boardDao.selectBoardByNo(no);
	
	request.setAttribute("board", board);
	
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<script>
	let checkForm = function() {
		let f = document.wForm
		if(f.title.value == ''){
			alert('제목을 입력하세요')
			f.title.focus()
			return false
		}
		
		if(f.writer.value == ''){
			alert('작성자을 입력하세요')
			f.writer.focus()
			return false
		}
		
		if(f.content.value == ''){
			alert('내용을 입력하세요')
			f.content.focus()
			return false
		}
		return true
	}
</script>

<link rel = "stylesheet" href = "/Board-WEB/resources/css/layout.css">
<link rel = "stylesheet" href = "/Board-WEB/resources/css/board.css">
</head>
<body>
	<header>
		<jsp:include page = "/include/topMenu.jsp" />
	</header>
	<section>
		<div align = "center" id = "content">
			<hr>
			<h2>새글등록</h2>
			<hr>
			<br>
			<form name = "wForm" action = "/Board-WEB/board/reWrite.do" method = "post" onsubmit = "return checkForm()">
				<input type = "hidden" name = "no" value = "${ board.no }">
				<table border = "1" style= "width : 80%">
					<tr>
						<th width = "25%">제목</th>
						<td><input type = "text" name = "title" value = "${ board.title }" style = "width : 99%"></td>
					</tr>
					<tr>
						<th width = "25%">작성자</th>
						<td><input type = "hidden" name = "writer" value = "${ board.writer }">${ board.writer }</td>
					</tr>
					<tr>
						<th width = "25%">내용</th>
						<td><textarea name = "content" rows = "8" style = "width : 99%">${ board.content }</textarea></td>
					</tr>
				</table>
				<br>
				<button type = "submit">등록</button>
			</form>
		</div>
	</section>
	<footer>
		<jsp:include page = "/include/footer.jsp" />
	</footer>

</body>
</html>
