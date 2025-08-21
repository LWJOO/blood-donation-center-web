<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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
<title>공지사항</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
.notice-table {
    width:100%;
    border-collapse:collapse;
    margin-top:34px;
    background:#fff;
}
.notice-table th, .notice-table td {
    padding:14px 8px;
    font-size:1.07rem;
    border-bottom:1px solid #ecdcdc;
    text-align:left;
}
.notice-table th {
    background:#fff7f7;
    color:#c82333;
    font-weight:800;
    text-align:center;
}
.notice-table a {
    color:#c82333; font-weight:700; text-decoration:underline;
}
.notice-table a:hover { color:#a00d22;}
.notice-pagination {
    margin:40px 0 0 0; text-align:center;
}
.notice-pagination a, .notice-pagination strong {
    display:inline-block; margin:0 3px; padding:7px 13px;
    background:#fff7f7; color:#c82333; font-weight:700; border-radius:7px;
    text-decoration:none; font-size:1.07rem;
    transition:background 0.13s, color 0.13s;
}
.notice-pagination a:hover { background:#c82333; color:#fff; }
.notice-pagination strong { background:#c82333; color:#fff; }
.btn-write {
    display: inline-block;
    width: 230px;
    background: linear-gradient(90deg, #f73d4e 0%, #c82333 100%);
    color: #fff;
    border: none;
    border-radius: 10px;
    padding: 18px 0;
    font-size: 1.19rem;
    font-weight: 800;
    text-align: center;
    box-shadow: 0 3px 16px rgba(200,35,51,0.09), 0 1px 4px rgba(200,35,51,0.10);
    transition: background 0.15s, box-shadow 0.15s, color 0.15s, transform 0.11s;
    letter-spacing: 1px;
    cursor: pointer;
    margin: 0 auto;
}
.btn-write:hover {
    background: linear-gradient(90deg, #c82333 0%, #f73d4e 100%);
    color: #fff5f5;
    box-shadow: 0 6px 24px rgba(200,35,51,0.19);
    transform: translateY(-2px) scale(1.035);
}
</style>
</head>
<body>
<header>
    <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section>
    <h2 style="color:#c82333; font-size:2rem; margin-bottom:30px;">공지사항</h2>
    <table class="notice-table">
        <thead>
            <tr>
                <th style="width:10%;">번호</th>
                <th style="width:60%;">제목</th>
                <th style="width:15%;">작성일</th>
                <th style="width:15%;">작성자</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="notice" items="${noticeList}">
                <tr>
                    <td style="text-align:center;">${notice.noticeNo}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/announcement/detail?no=${notice.noticeNo}">
                            ${notice.title}
                        </a>
                    </td>
                    <td style="text-align:center;">
                        ${notice.writeTime}
                    </td>
                    <td style="text-align:center;">관리자</td>
                </tr>
            </c:forEach>
            <c:if test="${empty noticeList}">
                <tr>
                    <td colspan="4" style="text-align:center;color:#aaa;">등록된 공지사항이 없습니다.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
    <div class="notice-pagination">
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
    <c:if test="${not empty loginUser and userType == 3}">
	    <div style="text-align:center; margin:38px 0 12px 0;">
	        <a href="${pageContext.request.contextPath}/announcement/write" class="btn-write">공지 작성</a>
	    </div>
	</c:if>
    <div style="clear:both"></div>
</section>
<footer>
    <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
</body>
</html>
