<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel = "stylesheet" href = "${pageContext.request.contextPath}/resources/css/layout.css">
</head>
<style>
	section {
	    background: #fff;
	    border-radius: 18px;
	    box-shadow: 0 4px 24px rgba(200,0,0,0.06), 0 1.5px 8px rgba(0,0,0,0.05);
	    max-width: 900px;
	    margin: 40px auto 40px auto;
	    padding: 40px 32px 48px 32px;
	    box-sizing: border-box;
	}
	
	section h1 {
	    color: #c82333;
	    font-size: 2rem;
	    font-weight: 700;
	    margin-bottom: 20px;
	    letter-spacing: -1px;
	    text-align: center;
	}
	
	section h2 {
	    color: #a00d22;
	    font-size: 1.3rem;
	    font-weight: 600;
	    margin: 32px 0 10px 0;
	    letter-spacing: -0.5px;
	    text-align: left;
	}
	
	section h3 {
	    color: #c82333;
	    font-size: 1.08rem;
	    font-weight: 500;
	    margin: 24px 0 8px 0;
	    letter-spacing: -0.2px;
	}
	
	section li {
	    margin-bottom: 8px;
	    line-height: 1.7;
	    font-size: 1.08rem;
	    color: #333;
	    padding-left: 2px;
	}
	
	section ul, section ol {
	    margin: 0 0 0 16px;
	    padding: 0;
	}
	
	section br {
	    line-height: 1.5;
	}
	
	@media (max-width: 700px) {
	    section {
	        max-width: 100vw;
	        padding: 18px 4vw 28px 4vw;
	        margin: 18px 0;
	    }
	    section h1 {
	        font-size: 1.18rem;
	    }
	    section h2 {
	        font-size: 1.02rem;
	    }
	    section h3 {
	        font-size: 0.98rem;
	    }
	    section li {
	        font-size: 0.97rem;
	    }
	}
		
</style>
<body>
	<header>
		<jsp:include page = "/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
	<section>
		<h1>혈액이란?</h1>
		<h2>- 혈액이란</h2><br>
			<li>혈액이란 혈관을 통해 흐르고 있는 체액으로 각종 세포에 산소와 영양분를 공급하고 노폐물을 회수합니다. 혈액은 액체성분인 혈장과 세포성분인 적혈구, 백혈구, 혈소판으로 구성되어 체중의 7~8%를 차지합니다.</li>
		<h2>- 혈액의 구성</h2><br>
		
		<h3>적혈구(Red Blood Cells)</h3><br>
			<li>참고치: 400~500만개/μL</li>
			<li>산소운반</li>
			<li>적혈구 한 개당 3백만개 정도의 헤모글로빈 가짐</li>
			<li>산소와 결합된 헤모글로빈은 옥시헤모글로빈(Oxyhemoglobin)이라고 하며 밝은 붉은 색을 띰</li>
			<li>이산화탄소와 결합하면 카바미노헤모글로빈(Carbaminohemoglobin)로 변하고 검붉은 색 나타냄</li>
		<h3>백혈구(White Blood Cells)</h3><br>
			<li>참고치: 4,000~10,000개/μ</li>
			<li>면역시스템을 이루는 세포로 박테리아, 바이러스 등이 침입하면 백혈구 수가 증가되어 신체를 방어함</li>
			<li>백혈구에는 호중구(neutrophil), 호염구(basophil,) 호산구(eosinophil), 단구(monocyte) 및 대식세포(macrophage) 등이 있으며 각각의 특화된 면역기능을 갖음.</li>
		<h3>혈소판(platelets)</h3><br>
			<li>참고치: 15~40만개/μL</li>
			<li>손상된 혈관벽에 붙어서혈액응고를 일으켜 피를 멎게 하는 기능과 감염이나 염증이 있을 때 면역작용을 함.</li>
		<h3>혈장(plasma)</h3><br>
			<li>혈액의 반 이상 차지</li>
			<li>생명 유지에 꼭 필요한 전해질, 영양분, 비타민, 호르몬, 효소 그리고 항체 및 혈액응고 인자 등 중요한 단백 성분이 들어있음</li>
		<br>
		<br>
		<br>
		<h1>혈액형 종류</h1>
		<h2>- 혈액형 종류</h2><br>
			<li>혈액형이란 적혈구 표면에 존재하는 항원의 차이를 기준으로 혈액형을 분류하며 ABO, Rh형 외에 수많은 적혈구 혈액형이 존재합니다.</li>
		<h3>ABO혈액형</h3><br>
			<li>ABO 혈액형 항원은 적혈구 뿐만 아니라 혈관내피세포, 상피세포 등에도 존재하여 우리 몸의 거의 모든 장기들이 가지고 있음. 인종에 따라 혈액형의 빈도가 다른데 한국인에서는 A형이 약 34%로 가장 높고 O형은 28%, B형은 27%의 빈도를 보이고 AB형은 11% 정도임.</li>
		<h3>Rh 혈액형</h3><br>
			<li>적혈구 표면에 D항원이 있는 경우 Rh 양성, D항원이 없는 경우 Rh 음성임. Rh 혈액형도 인종에 따라 빈도가 다른데 한국인 중 Rh 음성은 0.1% 정도임.</li>
		<h3>백혈구 및 혈소판 혈액형</h3><br>
			<li>백혈구나 혈소판에도 혈액형이 있으며 적혈구처럼 백혈구 또는 혈소판 표면의 여러 항원에 의해 결정됨.</li>
			<li>장기나 골수이식에서 공여자와 수혜자간 백혈구항원(HLA)을 일치시키는 것이 중요하며, 혈소판을 수혈해도 혈소판수치가 잘 올라가지 않는 혈소판 수혈불응증이 있는 환자는 HLA-적합 혈소판을 수혈해야 혈소판 수치가 올라감.</li>
		<h3>희귀혈액형</h3><br>
			<li>일반적인 ABO 혈액형과 Rh 양성 혈액형 외에 Rh 음성 혈액형처럼 낮은 빈도로 존재하는 혈액형을 의미함.</li>
			<li>대한적십자사에서는 희귀혈액형을 갖는 수혈자에게 적합한 혈액을 수혈하기 위해서 희귀혈액형을 갖는 헌혈자들을 확인하여 등록관리하고 있음.</li>
		<br>
	</section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp" />
	</footer>
</body>
</html>