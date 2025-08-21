<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원가입</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/board.css">
    
<style>
    .form-container {
        max-width: 600px;
        margin: 0 auto;
        padding: 20px;
    }
    .form-group {
        margin-bottom: 15px;
    }
    label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
    }
    input[type="text"],
    input[type="password"],
    input[type="number"],
    select {
        width: 100%;
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    .btn-submit {
        background-color: #4CAF50;
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
    }
    .btn-submit:hover {
        background-color: #45a049;
    }
    .ssn-group {
        display: flex;
        gap: 10px;
    }
    .ssn-group input {
        flex: 1;
    }
</style>
</head>
<body>
<header>
    <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section>
<div class="form-container">
    <h2>회원가입</h2>
    <form action="${pageContext.request.contextPath}/login/signup" method="post">
        <!-- 기본 정보 -->
        <div class="form-group">
            <label for="name">이름</label>
            <input type="text" id="name" name="name" required>
        </div>
        
        <div class="form-group">
            <label for="id">아이디</label>
            <input type="text" id="id" name="id" required>
        </div>
        
        <div class="form-group">
            <label for="password">비밀번호</label>
            <input type="password" id="password" name="password" required>
        </div>
        
        <!-- 개인 정보 -->
        <div class="form-group">
            <label for="phone">전화번호</label>
            <input type="text" id="phone" name="phone">
        </div>
        
        <div class="form-group">
            <label for="email">이메일</label>
            <input type="text" id="email" name="email">
        </div>
        
        <div class="form-group">
            <label for="address">주소</label>
            <input type="text" id="address" name="address">
        </div>
        
        <div class="form-group">
            <label>주민등록번호</label>
            <div class="ssn-group">
                <input type="text" id="ssnFront" name="ssnFront" 
                       placeholder="앞 6자리" maxlength="6" required>
                <span>-</span>
                <input type="password" id="ssnBack" name="ssnBack" 
                       placeholder="뒤 7자리" maxlength="7" required>
            </div>
        </div>
        
        <!-- 신체 정보 -->
        <div class="form-group">
            <label for="weight">몸무게 (kg)</label>
            <input type="number" id="weight" name="weight" step="0.1">
        </div>
        
        <div class="form-group">
            <label for="height">키 (cm)</label>
            <input type="number" id="height" name="height" step="0.1">
        </div>
        
        <!-- 선택 정보 -->
        <div class="form-group">
            <label for="userTypeNo">사용자 유형</label>
            <select id="user_TypeNo" name="userTypeNo" required>
                <option value="1">일반인</option>
                <option value="2">관계자</option>
                <option value="3">관리자</option>
                <c:forEach items="${userTypeList}" var="userType">
                    <option value="${userType.user_type_no}">${userType.user_kind}</option>
                </c:forEach>
            </select>
        </div>
        
        <div class="form-group">
            <label for="bloodTypeNo">혈액형</label>
            <select id="bloodTypeNo" name="bloodTypeNo">
                <option value="1">A+</option>
                <option value="2">B+</option>
                <option value="3">O+</option>
                <option value="4">AB+</option>
                <option value="5">A-</option>
                <option value="6">B-</option>
                <option value="7">AB-</option>
                <option value="8">O-</option>
                <option value="9">특수or모름</option>
                <c:forEach items="${bloodTypeList}" var="bloodType">
                    <option value="${bloodType.blood_type_no}">${bloodType.blood_kind}</option>
                </c:forEach>
            </select>
        </div>
        
        <button type="submit" class="btn-submit">가입하기</button>
    </form>
</div>
</section>
<footer>
    <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
</body>
</html>
