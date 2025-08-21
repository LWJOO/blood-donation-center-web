<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
  // ▣ 서버 내에서 타입별 카운트 집계
  int totalCount = 0;
  int type1 = 0, type2 = 0, type3 = 0, type4 = 0, type5 = 0;
  java.util.List donationList = (java.util.List)request.getAttribute("donationList");
  if (donationList != null) {
    for (Object o : donationList) {
      // VO Getter 사용. 실제로는(vo.getBloodDonationTypeNo() 등)은 import 또는 EL에서 접근 가능
      int typeNo = 0, count = 0;
      try {
        typeNo = Integer.parseInt(org.apache.commons.beanutils.BeanUtils.getProperty(o, "bloodDonationTypeNo"));
        count = Integer.parseInt(org.apache.commons.beanutils.BeanUtils.getProperty(o, "count"));
      } catch (Exception e) {}
      totalCount += count;
      if (typeNo == 1) type1 = count;
      else if (typeNo == 2) type2 = count;
      else if (typeNo == 3) type3 = count;
      else if (typeNo == 4) type4 = count;
      else if (typeNo == 5) type5 = count;
    }
  }
  int 전혈 = type1 + type2;
  int 혈장 = type3;
  int 혈소판 = type4;
  int 혈소판혈장 = type5;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>마이페이지</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
.mypage-container { max-width: 720px; margin:48px auto 32px auto; background: #fff; border-radius: 18px; box-shadow: 0 2px 16px #e5e3ee; padding: 36px 30px 32px 30px;}
.mypage-title { font-size: 1.46rem; font-weight: bold; color: #c82333; margin-bottom: 32px;}
.don-count-wrap { display:flex; justify-content: space-between; gap:16px; margin-bottom:36px; }
.don-total-box { flex:2; background:#fff9f7; border-radius:9px; padding:26px 0; text-align:center; color:#c82333; font-weight:700; font-size:1.25rem; box-shadow:0 1px 15px #f4e0e0;}
.don-detail-box { flex:3; padding:20px 0 16px 0; display:flex; align-items:center; justify-content:space-around; background:#fdf7f8; border-radius:9px;}
.don-detail-item { text-align:center; min-width:84px;}
.don-detail-item strong { color:#c82333; font-size:1.22rem;}
.don-detail-label { margin-top:6px; font-size:1.02rem; color:#a00d22; display:block;}
.resv-title{font-size:1.15rem; color:#ab2344; font-weight: 700; margin-bottom:12px;}
.resv-list { margin-bottom: 34px; }
.resv-table { width:100%; border-collapse:collapse; background:#fff; font-size:1.04rem;}
.resv-table th, .resv-table td { border-bottom: 1px solid #ececec; text-align:center; padding:8px 4px;}
.resv-table th { background: #fff9f7; color: #c82333;}
.resv-table tr:last-child td { border-bottom: none; }
.mypage-btn-row { display: flex; justify-content: flex-end; gap: 16px; margin-top: 18px; }
.mypage-btn { padding: 12px 26px; border-radius:8px; border:1.5px solid #c82333; background: #fff7f7; color:#c82333; font-weight:700; font-size:1.09rem; cursor:pointer; transition:.13s;}
.mypage-btn:hover { background: #c82333; color:#fff; }
</style>
</head>
<body>
<header>
  <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>

<section>
  <div class="mypage-container">
    <div class="mypage-title">${memberVO.name}님의 마이페이지</div>
    
    <!-- 1. 헌혈 횟수 정보 -->
    <div class="don-count-wrap">
	  <div class="don-total-box">
	    총 헌혈 횟수<br>
	    <strong style="font-size:2.3rem;"><%= totalCount %></strong>
	  </div>
	  <div class="don-detail-box">
	    <div class="don-detail-item">
	      <strong><%= 전혈 %></strong>
	      <span class="don-detail-label">전혈</span>
	    </div>
	    <div class="don-detail-item">
	      <strong><%= 혈장 %></strong>
	      <span class="don-detail-label">혈장</span>
	    </div>
	    <div class="don-detail-item">
	      <strong><%= 혈소판 %></strong>
	      <span class="don-detail-label">혈소판</span>
	    </div>
	    <div class="don-detail-item">
	      <strong><%= 혈소판혈장 %></strong>
	      <span class="don-detail-label">혈소판혈장</span>
	    </div>
	  </div>
	</div>

    <!-- 2. 헌혈 예약 현황 -->
    <div class="resv-title">내 헌혈 예약 조회</div>
	<div class="resv-list">
	  <table class="resv-table">
	    <thead>
	      <tr>
	        <th>예약일시</th>
	        <th>헌혈의 집</th>
	        <th>헌혈 종류</th>
	        <th>예약상태</th>
	      </tr>
	    </thead>
	    <tbody>
	      <%
	        // 자바 코드 블록 시작 (스크립틀릿)
	        java.util.List reservationList = (java.util.List) request.getAttribute("reservationList");
	        java.time.LocalDateTime now = java.time.LocalDateTime.now();
	
	        String[] donationTypes = { "", "전혈", "전혈", "혈장", "혈소판", "혈소판혈장" };
	
	        if (reservationList != null && !reservationList.isEmpty()) {
	          for (Object obj : reservationList) {
	            // VO 캐스팅 및 데이터 추출
	            // ReservationVO(reserveDate=2025-07-08 00:07, centerName=광교센터, bloodTypeNo=2)
	            // 예약일(문자열) 파싱: "2025-07-08 00:07"
	            kr.ac.kopo.main.vo.ReservationVO resv = (kr.ac.kopo.main.vo.ReservationVO) obj;
	            String reserveDateStr = resv.getReserveDate(); // "2025-07-08 00:07"
	            java.time.LocalDateTime reserveDate = java.time.LocalDateTime.parse(reserveDateStr, java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
	
	            String centerName = resv.getCenterName();
	            int bloodTypeNo = resv.getBloodTypeNo().intValue();
	            String bloodType = (bloodTypeNo >= 1 && bloodTypeNo < donationTypes.length) ? donationTypes[bloodTypeNo] : "기타";
	
	            // 예약상태 판단
	            String status = reserveDate.isBefore(now) ? "헌혈완료" : "예약중";
	      %>
	      <tr>
	        <td><%= reserveDateStr %></td>
	        <td><%= centerName %></td>
	        <td><%= bloodType %></td>
	        <td><%= status %></td>
	      </tr>
	      <%
	          }
	        } else {
	      %>
	      <tr>
	        <td colspan="4" style="padding: 18px 0; color:#a24; background: #fcf4f6;">현재 예약 내역이 없습니다.</td>
	      </tr>
	      <%
	        }
	      %>
	    </tbody>
	  </table>
	</div>

    <!-- 3. 개인정보/탈퇴 버튼 -->
    <div class="mypage-btn-row">
      <button class="mypage-btn" onclick="location.href='${pageContext.request.contextPath}/checkpw'">개인정보 수정</button>
      <button class="mypage-btn" onclick="if(confirm('정말로 회원 탈퇴를 진행하시겠습니까?')) location.href='${pageContext.request.contextPath}/user/withdraw';">회원 탈퇴</button>
    </div>
  </div>
</section>
<footer>
  <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
</body>
</html>
