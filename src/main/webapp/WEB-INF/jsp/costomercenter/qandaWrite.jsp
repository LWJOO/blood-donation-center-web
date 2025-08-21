<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    Object loginUser = session.getAttribute("memberVO");
    Long writerNo = 0L;
    if(loginUser != null) {
        writerNo = ((kr.ac.kopo.login.vo.MemberVO)loginUser).getUserNo();
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>질문하기</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
    section {
        max-width: 600px;
        margin: 50px auto;
        background: #fff;
        border-radius: 16px;
        box-shadow: 0 4px 24px rgba(200,0,0,0.06);
        padding: 36px 30px 36px 30px;
    }
    .q-form-label {
        display:block; font-weight:700; margin-bottom:8px; color:#a00d22; font-size:1.08rem;
    }
    .q-form-input, .q-form-textarea {
        width:100%; border:1px solid #e7bebe; border-radius:7px; padding:10px 12px; font-size:1.08rem;
        margin-bottom: 20px;
        background: #fff7f7;
    }
    .q-form-textarea { min-height:140px; resize:vertical;}
    .btn-submit {
        background: linear-gradient(90deg, #fff7f7 60%, #ffeaea 100%);
        color: #c82333;
        border: 1.5px solid #c82333;
        border-radius: 6px;
        font-size: 1.15rem;
        font-weight: 700;
        padding: 10px 30px;
        cursor: pointer;
        transition: background 0.15s, color 0.15s, box-shadow 0.15s;
        margin-top:10px;
    }
    .btn-submit:hover {
        background: #c82333;
        color: #fff;
        box-shadow: 0 4px 14px rgba(200,35,51,0.13);
    }
</style>
</head>
<body>
	<header>
		<jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
	<section>
		<h2 style="color:#c82333;margin-bottom:30px;">질문하기</h2>
		<form action="${pageContext.request.contextPath}/costomercenter/qanda/write" method="post" autocomplete="off">
			<input type="hidden" name="writerNo" value="<%= writerNo %>"/>
			<label for="title" class="q-form-label">질문 제목</label>
			<input type="text" id="title" name="title" class="q-form-input" required maxlength="100"/>
			<label for="content" class="q-form-label">질문 내용</label>
			<textarea id="content" name="content" class="q-form-textarea" required maxlength="1000"></textarea>
			<div style="text-align:right;">
				<button type="submit" class="btn-submit">글 등록하기</button>
			</div>
		</form>
	</section>
	<footer>
		<jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
	</footer>
</body>
</html>
