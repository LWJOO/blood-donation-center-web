<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    Object loginUser = session.getAttribute("memberVO");
    Long userNo = null;
    if (loginUser != null) {
        userNo = ((kr.ac.kopo.login.vo.MemberVO)loginUser).getUserNo();
    }
    pageContext.setAttribute("userNo", userNo);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>이벤트 상세</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
.section-event-detail {
    max-width: 680px; margin:44px auto 44px auto; background:#fff;
    border-radius: 19px; box-shadow: 0 3px 18px rgba(200,0,0,0.07);
    padding: 43px 38px 40px 38px;
}
.event-head {
    display: flex; flex-wrap:wrap; align-items: flex-end; gap: 25px;
    border-bottom: 2px solid #f0c6c6; margin-bottom: 17px; padding-bottom: 25px;
}
.event-head img { width: 110px; height: 110px; border-radius:14px; object-fit: cover; background:#f7f7f7; }
.event-titleside { flex:1 1 auto; }
.event-title { font-size: 1.46rem; font-weight: 800; color: #c82333; letter-spacing: -0.7px;}
.event-period { margin-top:9px; color:#a00d22; font-size:1.01rem;}
.event-image-main { display:block; margin:34px 0 11px 0; width:100%; max-width:100%; border-radius:14px;
    box-shadow: 0 2px 12px rgba(200,35,51,0.07); background:#f6f6f6;
}
.event-content { margin:32px 0 26px 0; font-size:1.10rem; color: #272020; word-break:break-all; }
.product-radio-list { margin-top:40px; }
.product-radio-item { display:block; margin-bottom:13px; font-size:1.08rem;}
.btn-apply {
    background: linear-gradient(90deg, #fff7f7 60%, #ffeaea 100%);
    color: #c82333; border: 1.5px solid #c82333; border-radius: 6px;
    font-size: 1.13rem; font-weight: 700; padding: 10px 29px; cursor: pointer;
    transition: background 0.15s, color 0.15s, box-shadow 0.15s;
    margin-top:18px; margin-bottom:12px;
}
.btn-apply:hover {
    background: #c82333; color: #fff;
    box-shadow: 0 4px 12px rgba(200,35,51,0.07);
}
@media (max-width: 700px) {
    .section-event-detail { padding:14px 3vw 17px 3vw; margin:20px 0; }
    .event-head { flex-direction: column; gap:10px; padding-bottom:10px;}
    .event-head img { width:76px; height:76px;}
    .event-image-main { width:99%; max-width: 99vw;}
}
</style>
</head>
<body>
<header>
    <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section class="section-event-detail">
    <!-- 상단 이벤트 정보 -->
    <div class="event-head">
        <c:if test="${not empty eventList.thunbnailPath}">
            <img src="${pageContext.request.contextPath}${eventList.thunbnailPath}" alt="이벤트 썸네일"
                 onerror="this.src='${pageContext.request.contextPath}/resources/images/noimg.png'"/>
        </c:if>
        <div class="event-titleside">
            <div class="event-title">${eventList.title}</div>
            <div class="event-period">
                이벤트 기간 : ${eventList.eventStartDate} ~ ${eventList.eventEndDate}
            </div>
        </div>
    </div>
    <!-- 이벤트 대표 이미지 -->
    <c:if test="${not empty eventList.imagePath}">
        <img class="event-image-main"
             src="${pageContext.request.contextPath}${eventList.imagePath}"
             alt="이벤트 이미지"
             onerror="this.src='${pageContext.request.contextPath}/resources/images/noimg.png'"/>
    </c:if>
	    <!-- 상세 내용 -->
	    <div class="event-content">
	        ${eventList.content}
	        <c:if test="${not empty eventList.condStartDate}">
	            <div style="margin-top:14px; color:#a00d22; font-size:1.05rem;">
	                ${eventList.condStartDate} ~ ${eventList.condEndDate} 기간 중 헌혈자만 응모 가능
	            </div>
	        </c:if>
	    </div>
	
	    <!-- 상품 응모 폼: 로그인시만 -->
	    <c:if test="${not empty userNo}">
	    <form id="applyForm" method="post" action="${pageContext.request.contextPath}/event/apply" onsubmit="return applySubmit();">
	        <input type="hidden" name="eventNo" value="${eventList.eventNo}">
	        <input type="hidden" name="userNo" value="${userNo}">
	
	        <c:if test="${not empty eventProducts}">
	            <div style="font-size:1.11rem;color:#a00d22;margin-bottom:12px;font-weight:700;">
	                응모 상품 선택
	            </div>
	            <div class="product-radio-list">
	                <c:forEach var="product" items="${eventProducts}">
	                    <label class="product-radio-item">
	                        <input type="radio" name="condNo" value="${product.eventProductNo}" required>
	                        ${product.productName}
	                    </label>
	                </c:forEach>
	            </div>
	        </c:if>
	
	        <c:if test="${empty eventProducts}">
	            <input type="hidden" name="condNo" value="0">
	        </c:if>
	
	        <!-- condition 값에 따른 메시지와 버튼 제어 -->
	        <c:choose>
	            <c:when test="${condition}">
	                <div style="color:#a00d22; font-weight:bold; margin-bottom:12px; font-size:1.1rem;">
	                    이벤트 조건 기간 내에 헌혈자가 아닙니다.
	                </div>
	                <button type="submit" class="btn-apply" disabled style="cursor:not-allowed;">응모하기</button>
	            </c:when>
	            <c:otherwise>
	            	<button type="submit" class="btn-apply">응모하기</button>
	            </c:otherwise>
	        </c:choose>
	    </form>
	</c:if>
    <c:if test="${empty userNo}">
        <div style="margin-top:44px;text-align:center;color:#a00d22;font-weight:bold;font-size:1.07rem;">
            로그인 후 응모할 수 있습니다.
        </div>
    </c:if>
    <c:if test="${not empty msg}">
        <script>alert('${msg}');</script>
    </c:if>
</section>
<footer>
    <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
<script>
function applySubmit() {
    // 중복 응모 등은 서버에서 제어, 여기선 별도 자바스크립트 불필요
    return true;
}
</script>
</body>
</html>
