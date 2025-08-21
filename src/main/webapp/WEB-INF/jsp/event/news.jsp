<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    Object loginUser = session.getAttribute("memberVO");
	Long userType = 0L;
	if (loginUser != null) {
	    userType = ((kr.ac.kopo.login.vo.MemberVO)loginUser).getUserTypeNo();
	}
    pageContext.setAttribute("loginUser", loginUser);
    pageContext.setAttribute("userType", userType);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>헌혈 뉴스</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
.news-table {
    width:100%; border-collapse:collapse; margin-top: 34px;
    background:#fff;
}
.news-table th, .news-table td {
    padding: 14px 10px;
    text-align:left;
    font-size:1.07rem;
    border-bottom:1px solid #ecdcdc;
}
.news-table th {
    background:#fff7f7;
    color:#c82333;
    font-weight:800;
}
.news-table a {
    color: #c82333;
    text-decoration: underline;
    font-weight:700;
}
.news-table a:hover {
    color: #a00d22;
    text-decoration: underline;
}
.news-pagination {
    margin:38px 0 0 0; text-align:center;
}
.news-pagination a, .news-pagination strong {
    display:inline-block; margin:0 3px; padding:7px 13px;
    background:#fff7f7; color:#c82333; font-weight:700; border-radius:7px;
    text-decoration:none; font-size:1.07rem;
    transition: background 0.14s, color 0.14s;
}
.btn-write {
    display: inline-block;
    background: linear-gradient(90deg, #fff7f7 60%, #ffeaea 100%);
    color: #c82333;
    border: 1.5px solid #c82333;
    border-radius: 6px;
    padding: 9px 28px;
    font-weight: 800;
    font-size: 1.13rem;
    margin-bottom: 22px;
    margin-left: 2px;
    cursor: pointer;
    transition: background 0.15s, color 0.15s, box-shadow 0.15s;
    text-decoration: none;
    box-shadow: 0 2px 8px rgba(200,35,51,0.04);
}
.news-pagination a:hover { background:#c82333; color:#fff; }
.news-pagination strong { background:#c82333; color:#fff; }
</style>
</head>
<body>
	<header>
		<jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
	<section>
		<h2 style="color:#c82333; font-size:2rem; margin-bottom:30px;">헌혈 뉴스</h2>
		<table class="news-table">
			<thead>
				<tr>
					<th style="width:60%;">제목</th>
					<th style="width:20%;">출처</th>
					<th style="width:20%;">발행일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="news" items="${newsList}">
					<tr>
						<td>
							<a href="${news.link}" target="_blank" rel="noopener noreferrer">${news.title}</a>
						</td>
						<td>${news.source}</td>
						<td>
							${news.pubDate}
						</td>
					</tr>
				</c:forEach>
				<c:if test="${empty newsList}">
					<tr>
						<td colspan="3" style="text-align:center;color:#aaa;">등록된 뉴스가 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
		<div class="news-pagination">
			<c:if test="${page > 1}">
				<a href="?page=${page-1}">이전</a>
			</c:if>
			<c:forEach var="i" begin="1" end="${totalPages}">
				<c:choose>
					<c:when test="${i == page}">
						<strong>${i}</strong>
					</c:when>
					<c:otherwise>
						<a href="?page=${i}">${i}</a>
					</c:otherwise>
				</c:choose>
			</c:forEach>
			<c:if test="${page < totalPages}">
				<a href="?page=${page+1}">다음</a>
			</c:if>
		</div>
		<c:if test="${not empty loginUser and (userType == 2 or userType == 3)}">
	        <div style="text-align:right; margin-top:28px;">
	            <a href="${pageContext.request.contextPath}/event/newswrite" class="btn-write">뉴스 작성</a>
	        </div>
	    </c:if>
        <div style="clear:both"></div>
	</section>
	<footer>
		<jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
	</footer>
</body>
</html>
