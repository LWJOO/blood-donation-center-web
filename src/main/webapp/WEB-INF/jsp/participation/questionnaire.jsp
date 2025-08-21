<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>전자 문진</title>
<link rel = "stylesheet" href = "${pageContext.request.contextPath}/resources/css/layout.css">
</head>
<style>
	section {
	    background: #fff;
	    border-radius: 18px;
	    box-shadow: 0 4px 24px rgba(200,0,0,0.06), 0 1.5px 8px rgba(0,0,0,0.05);
	    max-width: 950px;
	    margin: 40px auto 40px auto;
	    padding: 40px 32px 48px 32px;
	    box-sizing: border-box;
	}
	
	section h2 {
	    color: #c82333;
	    font-size: 1.45rem;
	    font-weight: 700;
	    margin-bottom: 18px;
	    letter-spacing: -0.5px;
	    text-align: left;
	}
	
	section div[align="center"] img {
	    max-width: 340px;
	    width: 100%;
	    height: auto;
	    border-radius: 12px;
	    box-shadow: 0 2px 12px rgba(200,35,51,0.07);
	    margin-bottom: 18px;
	}
	
	section table {
	    width: 100%;
	    border-collapse: collapse;
	    background: #fff7f7;
	    margin: 24px 0 32px 0;
	    border-radius: 12px;
	    overflow: hidden;
	    box-shadow: 0 2px 12px rgba(200,35,51,0.04);
	    font-size: 1.07rem;
	}
	
	section table td {
	    padding: 18px 20px;
	    font-size: 1.05rem;
	    border-bottom: 1px solid #f0c6c6;
	    vertical-align: top;
	    color: #333;
	}
	
	section table tr:last-child td {
	    border-bottom: none;
	}
	
	section li {
	    margin-bottom: 7px;
	    line-height: 1.7;
	    font-size: 1.04rem;
	    color: #333;
	    padding-left: 2px;
	}
	
	section button {
	    background: #c82333;
	    color: #fff;
	    border: none;
	    border-radius: 10px;
	    padding: 20px 0;
	    font-size: 1.45rem;
	    font-weight: 700;
	    width: 100%;
	    max-width: 500px;
	    box-shadow: 0 2px 12px rgba(200,35,51,0.08);
	    cursor: pointer;
	    transition: background 0.18s, box-shadow 0.18s;
	    margin: 0 auto;
	    display: block;
	    letter-spacing: -1px;
	}
	
	section button:hover {
	    background: #a00d22;
	    box-shadow: 0 4px 18px rgba(200,35,51,0.13);
	}
	
	@media (max-width: 700px) {
	    section {
	        max-width: 100vw;
	        padding: 18px 4vw 28px 4vw;
	        margin: 18px 0;
	    }
	    section h2 {
	        font-size: 1.05rem;
	    }
	    section table td {
	        padding: 10px 6px;
	        font-size: 0.97rem;
	    }
	    section button {
	        font-size: 1.08rem;
	        padding: 14px 0;
	        max-width: 99vw;
	    }
	    section div[align="center"] img {
	        max-width: 90vw;
	    }
	}
	
	section img[alt="전자문진"] {
	    display: block;
	    margin: 0 auto 18px auto; /* 가운데 정렬 + 하단 여백 */
	    width: 100%;
	    height: auto;
	    border-radius: 12px;
	    box-shadow: 0 2px 12px rgba(200,35,51,0.07);
	}
		
</style>
<body>
	<header>
		<jsp:include page = "/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
	<section>
		<br>
		<h2>- 전자문진</h2>
		<div class="img-center">
			<img alt="전자문진" src="${pageContext.request.contextPath}/resources/images/전자문진.png"/><br>
		</div>
		<h2>- 헌혈 자격 조건</h2>
		<table>
			<tr>
				<td>
					나이
				</td>
				<td>
					<li>전혈헌혈 : 만 16~69세</li>
					<li>혈장성분헌혈 : 만 17~69세</li>				
					<li>혈소판성분헌혈, 혈소판혈장성분헌혈 : 만 17~59세 (임신경험이 있는 경우 제외)</li>				
					<li>65세 이상인 자의 헌혈은 60세부터 64세까지 헌혈한 경험이 있는 자에만 가능함</li>				
				</td>
			</tr>
			<tr>
				<td>
					체중
				</td>
				<td>
					<li>남자 50kg 이상</li>
					<li>여자 45kg 이상</li>						
				</td>
			</tr>
			<tr>
				<td>
					건강진단
				</td>
				<td>
					<li>혈압 : 수축기 90~179mmHg, 이완기 100mmHg미만</li>
					<li>체온 : 37.5℃ 이하</li>						
					<li>맥박 : 50~100(회/분)</li>						
				</td>
			</tr>
			<tr>
				<td>
					헌혈간격
				</td>
				<td>
					<li>전혈헌혈 : 8주 경과</li>
					<li>혈장성분헌혈, 혈소판성분헌혈, 혈소판혈장성분헌혈 : 14일 경과</li>						
				</td>
			</tr>
			<tr>
				<td>
					헌혈횟수
				</td>
				<td>
					<li>전혈헌혈 : 과거 1년 이내에 전혈헌혈횟수 5회 이하</li>
					<li>혈소판성분헌혈, 혈소판혈장성분헌혈 : 과거 1년 이내에 성분헌혈횟수 24회 이하</li>						
				</td>
			</tr>
			<tr>
				<td>
					질병
				</td>
				<td>
					<li>감염병 및 기타 질병 완치 후 일정기간 경과</li>					
				</td>
			</tr>
			<tr>
				<td>
					약물
				</td>
				<td>
					<li>건선 치료제 복용 후 3년 경과(일부는 영구 헌혈금지)</li>					
					<li>전립선비대증 치료제 복용 후 4주 또는 6개월 경과</li>					
					<li>탈모증 치료제 복용 후 4주 경과</li>					
					<li>여드름 치료제 복용 후 4주 경과</li>					
					<li>기타 헌혈금지약물 복용 후 일정기간 경과</li>					
					<li>감염병 및 기타 질병 완치 후 일정기간 경과</li>
					※ 혈액관리법 제7조에 따라 운영중인 DDIIS(혈액사고방지 정보조회시스템)를 통해 제공받은 헌혈금지약물 처방 정보는 상기 약물(태아 영향)을 복용하는 것과 동일하게 판정됩니다.					
				</td>
			</tr>
			<tr>
				<td>
					예방접종
				</td>
				<td>
					<li>인플루엔자, A형간염, 일본뇌염(사백신) 등 예방접종 받은 후 24시간 경과</li>					
					<li>B형 간염 예방접종 받은 날부터 2주 경과</li>					
					<li>홍역, 유행성이하선염, 풍진(MMR)의 혼합백신, 수두 등 예방접종 받은날로부터 4주 경과</li>					
					
				</td>
			</tr>
			<tr>
				<td>
					검사결과
				</td>
				<td>
					<li>과거 헌혈검사(B형간염, C형간염, 매독검사 등) 결과 정상</li>								
				</td>
			</tr>
			<tr>
				<td>
					외국여행
				</td>
				<td>
					<li>외국을 여행한 경우는 귀국 후 4주 경과</li>									
				</td>
			</tr>
			<tr>
				<td>
					기타
				</td>
				<td>
					<li>문진 결과 헌혈 적합에 해당되는 경우 헌혈 가능</li>									
					<li>헌혈참여 시 반드시 기본 신분증 지참 필요</li>
					 ※ 기본 신분증의 정의: 헌혈기록카드의 실명확인방법에 있는 신분증으로서 사진이 부착되어 있는 주민등록증, 여권, 그 밖의 신분증명서를 말하며, 공공기관 및 법인 등이 발급한 사진이 부착되어 있는 신분증을 말함<br>
					 (고교생의 경우 사진 및 이름이 표시된 학생증)								
					<li>장애가 있는 경우 장애등급에 관계없이 헌혈기록카드 문진항목을 이해할 수 있어야 헌혈이 가능함</li>
					 (의사소통이 원활하지 않는 경우 이해관계가 없는 제3자의 도움을 받을 것을 권장함)								
				</td>
			</tr>
		</table>
		<br>
		<div align = "center">
			<button
			  onclick="window.open(
			    '${pageContext.request.contextPath}/participation/dddd',
			    '_blank',
			    'width=1200,height=1000,left=100,top=100,resizable=yes,scrollbars=yes'
			  )"
			  style="width:500px; height:90px; font-size: 30px;"
			>
			  전자문진 하러가기
		</button>
		</div>
		<br><br>
	</section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp" />
	</footer>
</body>
</html>