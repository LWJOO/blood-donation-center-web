<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
	#content > * {
		width : 80%
	}
</style>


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
			<h2>새글등록</h2>
			<hr>
			<br>
			<form:form method="post" modelAttribute="BoardVO">
				<table border = "1" style= "width : 80%">
					<tr>
						<th width = "25%">제목</th>
						<td>
							<form:input path="title" /><form:errors path="title" class="error"/>
						</td>
					</tr>
					<tr>
						<th width = "25%">작성자</th>
						<!--<td ><input type = "hidden" name = "writer" value = "${ signVO.name }">${ signVO.name }</td>-->
						<td ><form:input path="writer" /><form:errors path="writer" class="error"/></td>
					</tr>
					<tr>
						<th width = "25%">내용</th>
						<td>
							<form:textarea path="content" rows = "8" style = "width : 99%"/>
							<form:errors path="content" class="error"/>
						</td>
					</tr>
				</table>
				<br>
				<button type = "submit">등록</button>
			</form:form>
		</div>
	</section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp" />
	</footer>

</body>
</html>

