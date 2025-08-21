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
<title>이벤트</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
section {
    max-width: 950px;
    margin: 46px auto 44px auto;
    padding: 36px 14px 40px 14px;
    background: #fff;
    border-radius: 19px;
    box-shadow: 0 4px 22px rgba(200,0,0,0.06);
}
h2 {
    color: #c82333;
    font-size: 2.1rem;
    font-weight: 800;
    margin-bottom: 32px;
    margin-left: 11px;
}
.event-list {
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
    justify-content: flex-start;
    margin-bottom: 41px;
}
.event-card {
    width: 270px;
    background: #fff7f7;
    border-radius: 13px;
    box-shadow: 0 1.5px 8px rgba(200,35,51,0.08);
    overflow: hidden;
    transition: box-shadow 0.17s;
    margin-bottom: 14px;
    border: 1px solid #e2aeb0;
    display: flex;
    flex-direction: column;
}
.event-card:hover {
    box-shadow: 0 5px 16px rgba(200,35,51,0.16);
}
.event-thumb {
    width: 100%;
    height: 100%;
    object-fit: cover;
    background: #eee;
    cursor: pointer;
    transition: opacity 0.13s;
}
.event-title-link {
    color: #a00d22;
    font-weight: 700;
    display: block;
    text-decoration: none;
    padding: 15px 20px 12px 17px;
    font-size: 1.19rem;
    letter-spacing: -0.5px;
    background: none;
    cursor: pointer;
    transition: color 0.16s;
    word-break: break-all;
}
.event-title-link:hover, .event-thumb:hover {
    color: #c82333;
    opacity: .6;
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
.btn-event-write:hover {
    background: #c82333;
    color: #fff;
    box-shadow: 0 6px 16px rgba(200,35,51,0.08);
}
@media (max-width: 800px) {
    .event-list { gap: 17px; }
    .event-card { width: 98vw; max-width: 400px;}
}
</style>
</head>
<body>
    <header>
        <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
    </header>
    <section>
        <h2>헌혈 이벤트</h2>
        <div class="event-list">
            <c:forEach var="event" items="${eventList}">
                <div class="event-card">
                    <a href="${pageContext.request.contextPath}/event/detail?no=${event.eventNo}">
                        <img src="${pageContext.request.contextPath}${event.thunbnailPath}" alt="이벤트 썸네일" class="event-thumb" onerror="if(!this.onerrorDone){this.onerrorDone=true;this.src='${pageContext.request.contextPath}/resources/images/noimg.png'}">
                    </a>
                    <a href="${pageContext.request.contextPath}/event/detail?no=${event.eventNo}" class="event-title-link">
                        ${event.title}
                    </a>
                    <div style="text-align:center;">${event.eventStartDate} ~ ${event.eventEndDate}</div>
                </div>
            </c:forEach>
            <c:if test="${empty eventList}">
                <div style="margin:40px auto;text-align:center;font-size:1.09rem;color:#888;">
                    등록된 이벤트가 없습니다.
                </div>
            </c:if>
        </div>
        <c:if test="${not empty loginUser and (userType == 2 or userType == 3)}">
	        <div style="text-align:right; margin-top:28px;">
	            <a href="${pageContext.request.contextPath}/event/write" class="btn-write">이벤트 작성</a>
	        </div>
	    </c:if>
        <div style="clear:both"></div>
    </section>
    <footer>
        <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
    </footer>
</body>
</html>


