<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>개인정보 수정</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
.modify-container { max-width: 540px; margin:40px auto 52px auto; background: #fff; border-radius: 16px; box-shadow: 0 2px 16px #ede6e6; padding: 36px 30px 32px 30px;}
.modify-title { font-size: 1.35rem; font-weight: bold; color: #c82333; margin-bottom: 23px;}
.modify-form-table { width:100%; border-collapse:collapse; }
.modify-form-table th, .modify-form-table td { text-align:left; padding:10px 8px; font-size:1.07rem; }
.modify-form-table th { color:#c82333; width:110px; background: #fff6f9; }
.modify-form-table td { background: #fff; }
.modify-form-table input[readonly], .modify-form-table input[disabled] { background: #f2f3f9; color:#888; }
.form-btn-row { text-align:right; margin-top: 22px;}
.form-btn { padding: 12px 32px; border-radius:8px; border:1.5px solid #c82333; background: #fff7f7; color:#c82333; font-weight:700; font-size:1.07rem; cursor:pointer; transition:.13s;}
.form-btn:hover { background: #c82333; color:#fff; }
</style>
</head>
<body>
<header>
  <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section>
  <div class="modify-container">
    <div class="modify-title">개인정보 수정</div>
    <form method="post" action="${pageContext.request.contextPath}/modify">
      <table class="modify-form-table">
        <tr>
          <th>아이디</th>
          <td>
            <input type="text" name="id" value="${memberVO.id}" readonly />
          </td>
        </tr>
        <tr>
          <th>주민번호 앞자리</th>
          <td>
            <input type="text" name="ssnFront" value="${memberVO.ssnFront}" readonly />
          </td>
        </tr>
        <tr>
          <th>주민번호 뒷자리</th>
          <td>
            <input type="text" name="ssnBack" value="${memberVO.ssnBack}" readonly />
          </td>
        </tr>
        <tr>
          <th>이름</th>
          <td>
            <input type="text" name="name" value="${memberVO.name}" required />
          </td>
        </tr>
        <tr>
          <th>전화번호</th>
          <td>
            <input type="text" name="phone" value="${memberVO.phone}" required />
          </td>
        </tr>
        <tr>
          <th>이메일</th>
          <td>
            <input type="email" name="email" value="${memberVO.email}" required />
          </td>
        </tr>
        <tr>
          <th>주소</th>
          <td>
            <input type="text" name="address" value="${memberVO.address}" required />
          </td>
        </tr>
        <tr>
          <th>몸무게</th>
          <td>
            <input type="number" name="weight" value="${memberVO.weight}" required min="0"/>
          </td>
        </tr>
        <tr>
          <th>키</th>
          <td>
            <input type="number" name="height" value="${memberVO.height}" required min="0"/>
          </td>
        </tr>
      </table>
      <div class="form-btn-row">
        <button type="submit" class="form-btn">수정완료</button>
      </div>
    </form>
  </div>
</section>
<footer>
  <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
</body>
</html>
