<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>질문 상세</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
</head>
<style>
section {
    background: #fff;
    border-radius: 18px;
    box-shadow: 0 4px 24px rgba(200,0,0,0.06), 0 1.5px 8px rgba(0,0,0,0.05);
    max-width: 650px;
    margin: 40px auto 44px auto;
    padding: 44px 34px 48px 34px;
    box-sizing: border-box;
    min-height: 330px;
}
section h2 {
    color: #c82333;
    font-size: 1.45rem;
    font-weight: 800;
    margin-bottom: 26px;
    letter-spacing: -1px;
    word-break: break-all;
}
.section-meta {
    font-size: 1rem;
    color: #888;
    margin-bottom: 23px;
}
.section-q-content {
    font-size: 1.07rem;
    line-height: 1.8;
    color: #242424;
    margin-bottom: 36px;
    word-break: break-all;
    padding: 8px 0 18px 0;
}
.section-answer-box {
    margin-top: 26px;
    padding: 22px 18px 20px 18px;
    background: #fff7f7;
    border-radius: 11px;
    box-shadow: 0 0.8px 3px rgba(200,35,51,0.03);
    font-size: 1.06rem;
}
.section-answer-box b {
    color: #c82333;
    font-size: 1.04rem;
    font-weight: 700;
}
.section-answer-box .no-answer {
    color: #c82333;
    font-weight: 600;
    font-size: 1.02rem;
    margin-left: 6px;
}
@media (max-width: 700px) {
    section {
        max-width: 100vw;
        padding: 11px 3vw 32px 3vw;
        margin: 19px 0;
    }
    section h2 {
        font-size: 1.09rem;
        padding-left: 5px;
        margin-bottom: 14px;
    }
    .section-meta { font-size: 0.98rem; }
    .section-q-content { font-size: 0.98rem; }
    .section-answer-box { font-size: 0.99rem; padding: 14px 8px 14px 12px; }
}
</style>
<body>
    <header>
        <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
    </header>
    <section>
        <h2>${qaa.title}</h2>
        <div style="margin-bottom: 18px; color: #888;">
		    작성일: ${qaa.writeTime}
		</div>
        <div style="margin-bottom: 24px; font-size:1.07rem;">
            ${qaa.content}
        </div>
        <div style="margin-top: 32px; background: #fff7f7; border-radius: 10px; padding: 18px;">
            <b>답변</b><br/>
            <c:choose>
                <c:when test="${not empty qaa.answer}">
                    ${qaa.answer}
                </c:when>
                <c:otherwise>
                    <span style="color:#c82333;">아직 답변이 등록되지 않았습니다.</span>
                </c:otherwise>
            </c:choose>
        </div>
    </section>
    <footer>
        <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
    </footer>
</body>
</html>
