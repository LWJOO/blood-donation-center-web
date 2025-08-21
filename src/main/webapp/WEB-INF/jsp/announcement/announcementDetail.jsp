<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지사항 상세</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
.detail-wrap {
    max-width: 730px;
    margin: 48px auto 38px auto;
    background: #fff;
    border-radius: 18px;
    box-shadow: 0 3px 18px rgba(200,0,0,0.07);
    padding: 44px 42px 39px 42px;
}
.notice-detail-title {
    font-size:1.6rem; color:#c82333; font-weight:800;
    margin-bottom:15px; letter-spacing:-0.7px;
}
.notice-detail-meta {
    color:#8d8d8d; font-size:1.01rem; margin-bottom: 25px;
}
.notice-detail-content {
    margin:27px 0 8px 0;
    font-size:1.13rem;
    color: #1b1616;
    word-break: break-all;
    line-height:1.8;
}
.detail-back { display:inline-block; margin-top:36px; color:#c82333;
    font-weight:700; text-decoration:underline; background:none; border:none; font-size:1.04rem; }
.detail-back:hover { color:#a00d22; text-decoration:underline;}
</style>
</head>
<body>
<header>
    <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section class="detail-wrap">
    <div class="notice-detail-title">${notice.title}</div>
    <div class="notice-detail-meta">
        번호 : ${notice.noticeNo} &nbsp; | &nbsp;
        작성일 : ${notice.writeTime}
    </div>
    <div class="notice-detail-content">
        ${notice.content}
    </div>
    <a href="${pageContext.request.contextPath}/announcement/announcement" class="detail-back">← 목록으로</a>
</section>
<footer>
    <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
</body>
</html>
