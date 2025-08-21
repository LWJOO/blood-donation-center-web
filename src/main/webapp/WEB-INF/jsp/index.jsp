<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>메인</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
.main-flex {
  display: flex;
  gap: 36px;
  align-items: stretch;
  max-width: 1080px;
  margin: 44px auto 0 auto;
}
.slider__wrap {
  flex:2;
  min-width:320px; max-width:650px;
  display:flex; align-items:center;
}
.slider__img {
  aspect-ratio: 945/500;
  max-width: 945px;
  width: 100%;
  margin: 0 auto;
  overflow: hidden;
  background: #222;
  border-radius: 13px;
}
.slider__inner {
  display: flex; height: 100%;
  transition: transform 0.6s cubic-bezier(0.77,0,0.18,1);
}
.slider {
  width: 100%; height:100%; flex-shrink: 0;
}
.slider img {
  width: 100%; height: 100%;
  object-fit: cover;
  display: block;
}
.stock-log-wrap {
  flex:1;
  background: #fff7f7;
  border-radius: 12px;
  box-shadow: 0 1.5px 8px #e9e9ee;
  padding: 26px 18px 19px 18px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  max-height: 400px;
  min-width: 310px; max-width:400px;
  overflow: hidden;
  box-sizing: border-box;
}
.stock-graph-header {font-size:1.24rem; color:#c82333; font-weight:800; margin-bottom:20px;text-align:center;}
.stock-type-choice {margin-bottom:17px; text-align:center;}
.stock-type-choice label {font-size:1.07rem; color:#c82333; font-weight:700; margin: 0 14px;}
#bloodStockBar { max-height: 200px; }
@media (max-width: 900px){
  .main-flex { flex-direction:column; gap:38px;}
  .slider__wrap, .stock-log-wrap { max-width:100vw;}
  .stock-log-wrap { margin: 0 auto; }
}
/* 아이콘 버튼 세로 간격 조정 및 4개 배치 */
.icon-btn-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 30px 38px;
  justify-content: center;
  max-width: 1020px;
  margin: 40px auto 36px auto;
  padding: 0 14px;
}
.icon-btn {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-decoration: none;
  background: #fff7f7;
  border-radius: 14px;
  box-shadow: 0 2px 10px rgba(200,35,51,0.09);
  padding: 19px 14px 14px 14px;
  min-width: 90px;
  transition: box-shadow 0.17s, background 0.17s;
  border: 1.5px solid #f3e0e1;
}
.icon-btn img {
  width: 54px; height: 54px;
  margin-bottom: 12px;
}
.icon-btn span {
  color: #c82333;
  font-weight: 700;
  font-size: 1.09rem;
  letter-spacing: -0.6px;
}
.icon-btn:hover {
  background: #ffeaea;
  box-shadow: 0 4px 20px rgba(200,35,51,0.16);
  border-color: #c82333;
}
@media (max-width: 1100px) {
  .icon-btn-grid { grid-template-columns: repeat(2, 1fr); gap:28px 18px;}
}
@media (max-width: 700px){
  .icon-btn-grid { grid-template-columns: 1fr; }
}
</style>
</head>
<body>
<header>
  <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>

<section>
  <div class="main-flex">
    <!-- 슬라이드 -->
    <div class="slider__wrap">
      <div class="slider__img" id="sliderImg">
          <div class="slider__inner" id="sliderInner">
			  <div class="slider">
			    <a href="https://example.com/page1">
			      <img src="${pageContext.request.contextPath}/resources/images/slide1.jpg" alt="이미지1">
			    </a>
			  </div>
			  <div class="slider">
			    <a href="https://example.com/page2">
			      <img src="${pageContext.request.contextPath}/resources/images/slide2.jpg" alt="이미지2">
			    </a>
			  </div>
			  <div class="slider">
			    <a href="https://example.com/page3">
			      <img src="${pageContext.request.contextPath}/resources/images/slide3.jpg" alt="이미지3">
			    </a>
			</div>
			  <div class="slider">
			    <a href="https://example.com/page4">
			      <img src="${pageContext.request.contextPath}/resources/images/slide4.jpg" alt="이미지4">
			    </a>
			</div>
        </div>
      </div>
    </div>
    <!-- 그래프: 높이가 슬라이드와 동기화됨 -->
    <div class="stock-log-wrap">
      <div class="stock-graph-header">전날 혈액 보유량 기준일: ${stockLogDate}</div>
      <div class="stock-type-choice">
        <label><input type="radio" name="productType" value="전혈" checked onclick="drawStockChart('전혈')"> 전혈</label>
        <label><input type="radio" name="productType" value="혈소판" onclick="drawStockChart('혈소판')"> 혈소판</label>
      </div>
      <canvas id="bloodStockBar"></canvas>
    </div>
  </div>
  <!-- 아이콘 버튼 4개씩 2줄, 반응형 그리드 -->
  <div class="icon-btn-grid">
    <a href="${pageContext.request.contextPath}/participation/findhouse" class="icon-btn">
      <img src="${pageContext.request.contextPath}/resources/images/icon01.png" alt="헌혈의 집">
      <span>헌혈의 집 찾기</span>
    </a>
    <a href="${pageContext.request.contextPath}/participation/reservation" class="icon-btn">
      <img src="${pageContext.request.contextPath}/resources/images/icon02.png" alt="예약">
      <span>헌혈 예약</span>
    </a>
    <a href="${pageContext.request.contextPath}/participation/questionnaire" class="icon-btn">
      <img src="${pageContext.request.contextPath}/resources/images/icon03.png" alt="전자문진">
      <span>전자문진</span>
    </a>
    <a href="${pageContext.request.contextPath}/event/event" class="icon-btn">
      <img src="${pageContext.request.contextPath}/resources/images/icon04.png" alt="이벤트">
      <span>이벤트</span>
    </a>
    <a href="${pageContext.request.contextPath}/announcement/announcement" class="icon-btn">
      <img src="${pageContext.request.contextPath}/resources/images/icon05.png" alt="공지">
      <span>공지사항</span>
    </a>
    <a href="${pageContext.request.contextPath}/costomercenter/frequently" class="icon-btn">
      <img src="${pageContext.request.contextPath}/resources/images/icon06.png" alt="FAQ">
      <span>자주 묻는 질문</span>
    </a>
    <a href="${pageContext.request.contextPath}/costomercenter/qanda" class="icon-btn">
      <img src="${pageContext.request.contextPath}/resources/images/icon07.png" alt="질문">
      <span>질문하기</span>
    </a>
    <a href="${pageContext.request.contextPath}/mypage" class="icon-btn">
      <img src="${pageContext.request.contextPath}/resources/images/icon08.png" alt="마이">
      <span>마이 페이지</span>
    </a>
  </div>
</section>

<footer>
  <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>

<script>
// ----- 슬라이더 구현 및 그래프 height 동기화 -----
let currentChartType = '전혈';
window.onload = function() {
  drawStockChart('전혈');

  const sliderInner = document.getElementById("sliderInner");
  let sliders = sliderInner.querySelectorAll(".slider");
  let totalSlides = sliders.length;
  let currentIndex = 0;

  const firstClone = sliders[0].cloneNode(true);
  sliderInner.appendChild(firstClone);
  totalSlides++;

  setInterval(() => {
    currentIndex++;
    sliderInner.style.transition = "transform 0.6s cubic-bezier(0.77,0,0.18,1)";
    sliderInner.style.transform = "translateX(-" + (100 * currentIndex) + "%)";
    if (currentIndex === totalSlides - 1) {
      setTimeout(() => {
        sliderInner.style.transition = "none";
        sliderInner.style.transform = "translateX(0)";
        currentIndex = 0;
      }, 610);
    }
  }, 2200);

  // 슬라이드와 그래프 동적 높이 맞춤 (최초 1회, 리사이즈시만 적용)
  syncHeight();
  window.addEventListener("resize", syncHeight);
};

function syncHeight() {
  const sliderImg = document.getElementById("sliderImg");
  const canvas = document.getElementById("bloodStockBar");
  drawStockChart(currentChartType);
}

// Chart.js 데이터
const BLOOD_TYPES = [<c:forEach var="typeNo" items="${bloodTypeNos}" varStatus="status">"${bloodTypeNames[typeNo]}"<c:if test="${!status.last}">,</c:if></c:forEach>];
const PRODUCT_TYPE_DATA = {
  '전혈': [<c:forEach var="typeNo" items="${bloodTypeNos}" varStatus="status"><c:out value="${stockMap[typeNo]['전혈']/2}" default="0"/><c:if test="${!status.last}">,</c:if></c:forEach>],
  '혈소판': [<c:forEach var="typeNo" items="${bloodTypeNos}" varStatus="status"><c:out value="${stockMap[typeNo]['혈소판']/2}" default="0"/><c:if test="${!status.last}">,</c:if></c:forEach>]
};
let bloodStockChart = null;

function drawStockChart(productType) {
  currentChartType = productType;
  const ctx = document.getElementById("bloodStockBar").getContext('2d');
  const data = PRODUCT_TYPE_DATA[productType];
  if (bloodStockChart) bloodStockChart.destroy();

  bloodStockChart = new Chart(ctx, {
    type: 'bar',
    data: {
      labels: BLOOD_TYPES,
      datasets: [{
        label: productType + ' 보유량',
        data: data,
        backgroundColor: productType === '전혈' ? "#c82333" : "#ffa07a",
        borderRadius: 6,
        maxBarThickness: 38
      }]
    },
    options: {
      maintainAspectRatio: false,
      plugins: { legend: { display: false }},
      scales: {
        x: {
          title: { display: true, text: '혈액형', font: { weight: 'bold' } },
          ticks: { font: { size: 12 } }
        },
        y: {
          title: { display: true, text: '보유량', font: { weight: 'bold' } },
          beginAtZero: true,
          ticks: { stepSize: 1 }
        }
      }
    }
  });
}
</script>
</body>
</html>
