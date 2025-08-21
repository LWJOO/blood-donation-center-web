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
	    margin: 36px auto 36px auto;
	    padding: 38px 32px;
	    box-sizing: border-box;
	}
	
	section h2 {
	    color: #c82333;
	    font-size: 2rem;
	    font-weight: 700;
	    margin-bottom: 22px;
	    letter-spacing: -1px;
	    text-align: center;
	}
	
	section h3 {
	    color: #a00d22;
	    font-size: 1.18rem;
	    font-weight: 600;
	    margin: 28px 0 10px 0;
	}
	
	section h4, 
	section h5 {
	    color: #c82333;
	    font-size: 1.05rem;
	    font-weight: 500;
	    margin: 12px 0 8px 0;
	}
	
	section li {
	    margin-bottom: 7px;
	    line-height: 1.7;
	    font-size: 1.04rem;
	}
	
	section img[alt="info"] {
	    display: block;
	    max-width: 100%;
	    height: auto;
	    margin: 0 auto 28px auto;
	    border-radius: 12px;
	    box-shadow: 0 2px 12px rgba(200,35,51,0.05);
	}
	
	section table {
	    width: 100%;
	    border-collapse: collapse;
	    background: #fff7f7;
	    margin: 18px 0 22px 0;
	    border-radius: 12px;
	    overflow: hidden;
	    box-shadow: 0 2px 12px rgba(200,35,51,0.04);
	}
	
	section table td {
	    padding: 18px 20px;
	    font-size: 1.02rem;
	    border-bottom: 1px solid #f0c6c6;
	    vertical-align: top;
	}
	
	section table tr:last-child td {
	    border-bottom: none;
	}
	
	section table table {
	    background: #fff;
	    margin: 0;
	    box-shadow: none;
	    border-radius: 8px;
	}
	
	section table table td {
	    border-bottom: none;
	    padding: 10px 12px;
	    font-size: 0.98rem;
	}
	
	@media (max-width: 700px) {
	    section {
	        max-width: 100vw;
	        padding: 22px 4vw;
	        margin: 18px 0;
	    }
	    section h2 {
	        font-size: 1.25rem;
	    }
	    section h3, section h4, section h5 {
	        font-size: 1rem;
	    }
	    section table td {
	        padding: 10px 6px;
	        font-size: 0.97rem;
	    }
	}

</style>
<body>
	<header>
		<jsp:include page = "/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
	<section>
		<h2>헌혈과정</h2><br>
		<img alt="info" src="${ pageContext.request.contextPath }/resources/images/info.jpeg"/>
		<h3>- 헌혈기록카드 작성</h3><br>
			<li>헌혈 전에 필수 헌혈관련 안내문을 읽고 헌혈기록카드(전자문진)를 작성합니다.</li>
		<h3>- 헌혈상담</h3>
		<h4>신분증 확인</h4>
		본인을 확인할 수 있는 신분증을 제시하여야 헌혈에 참여할 수 있습니다.<br><Br>
		<h5>※ 신분증 종류</h5>
			<li>사진이 붙어 있어 본인임을 확인할 수 있는 주민등록증, 여권, 학생증, 그 밖의 신분증명서</li>
			<li>정부24 등의 앱을 이용한 '주민등록증 모바일 확인서비스' 및 이동통신사 3사의 모바일 본인인증 플랫폼을 통한 '모바일 운전면허 확인서비스'(2021.9.13.부터 2025.7.24.까지 한시적 임시허가)를 헌혈자의 신분 확인 용도로 사용할 수 있습니다.</li>
			<li>신분증 확인으로 헌혈자는 헌혈기록 및 검사결과를 정확히 관리할 수 있으며, 수혈자는 타인명의의 대리헌혈 및 검사목적의 헌혈로부터 안전한 혈액을 수혈받게 됩니다.</li>
			<br>
		<h5>※ 헌혈경력조회</h5><br>
			<li>혈액정보관리시스템(BIMS)을 통해 과거헌혈경력과 그 검사결과를 조회합니다.</li>
			<li>헌혈유보군은 헌혈을 일정기간 보류해야 하는 헌혈자로 과거 혈액검사에서 한 번 이상 양성결과가 있었던 분들은 헌혈유보군으로 등록됩니다.</li>
		<h5>※ 헌혈 전 검사</h5><br>
			<li>몸무게, 혈압, 맥박, 체온 측정</li>
			몸무게는 남자 50kg 및 여자 45kg 미만, 혈압은 수축기 혈압 90mmHg 미만 또는 180mmHg 이상, 이완기 혈압 100mmHg 이상, 맥박은 1분간 50회 미만이나 100회 초과, 체온 37.5°C 초과 시 헌혈이 제한됩니다.
			<li>혈액형 검사 (초회 헌혈자에 한함)</li>
			채혈현장에서는 A,B,O,AB형에 대한 혈구형 검사만 실시하고, 헌혈 후에 검사센터에서 혈구형, 혈청형 등 자세한 검사를 실시합니다.
			<li>빈혈검사</li>
			혈색소 수치가 성분헌혈은 12.0 g/dL 이상인 경우, 전혈 헌혈은 12.5 g/dL 이상인 경우 헌혈이 가능합니다.
			<li>혈소판 수 측정</li>
			혈소판 수가 15만 개/μL 이상일 경우 혈소판성분헌혈이 가능합니다.
			<li>문진</li>
			문진은 헌혈자의 헌혈관련증상 발생을 예방하고 수혈자의 건강을 보호하기 위해 시행하며, 문진간호사는 헌혈자가 작성한 헌혈기록카드를 확인하여 헌혈 적격여부를 판정합니다.
		<h3>- 헌혈</h3>
			<li>헌혈자는 헌혈 종류를 자유롭게 선택할 수 있으며, 문진간호사가 당일 혈액제제 수급상황에 따라 필요한 헌혈 종류를 안내드릴 수 있습니다.</li>
			<br>
			<br>
		<table>
			<tr>
				<td>
					전혈헌혈 - 혈액의 모든 성분을 채혈하는 것으로 320mL, 400mL 두 종류가 있습니다.
				</td>
			</tr>
			<tr>
				<td>
					<li> 나이</li>
					320mL - 만 16세 ~ 69세 / 400mL - 만 17세 ~ 69세
					<li>몸무게</li>
					남자 50kg이상 ,여자 45kg이상 (단, 400mL 전혈은 50kg 이상)
					<li> 혈색소</li>
					12.5 g/dL 이상
					<li> 혈압</li>
					수축기혈압 : 90mmHg 초과, 180mmHg미만 / 이완기 혈압 : 100mmHg 미만
					<li> 다음 헌혈가능일자</li>
					헌혈일로부터 8주 후 같은 요일<br>
					ⓘ 연 5회 가능
				</td>
			</tr>
		</table>
		<br>
		<table>
			<tr>
				<td>
					성분헌혈
				</td>
			</tr>
			<tr>
				<td>
					<table>
						<tr>
							<td>
								혈소판성분헌혈
							</td>
							<td>
								성분채혈기를 이용하여 혈소판만을 채혈하고, 나머지 성분은 헌혈자에게 되돌려주는 헌혈<br>
								(250mL 정도 채혈)
							</td>
						</tr>
						<tr>
							<td>
								혈장성분헌혈
							</td>
							<td>	
								성분채혈기를 이용하여 혈장만을 채혈하고, 나머지 성분은 헌혈자에게 되돌려 주는 헌혈<br>
								(500mL 정도 채혈)
							</td>
						</tr>
						<tr>
							<td>
								혈소판혈장성분헌혈
							</td>
							<td>
								성분채혈기를 이용하여 혈소판과 혈장 성분을 채혈하고, 나머지 성분은 헌혈자에게 되돌려 주는 헌혈<br>
								(혈소판은 250mL 정도 채혈, 혈장은 300mL 정도 채혈)
							</td>
						</tr>
					</table>
					<li> 나이</li>
					혈소판성분헌혈, 혈소판혈장성분헌혈 - 만17세~59세 / 혈장성분헌혈 - 만17세~69세
					<li>몸무게</li>
					남자 50kg 이상 ,여자 45kg 이상 
					<li> 혈색소</li>
					12.0 g/dL 이상
					<li> 혈압</li>
					수축기혈압 : 90mmHg 초과,180mmHg미만 / 이완기 혈압 : 100mmHg 미만
					<li> 총단백 수치</li>
					6.0g/dL 이상(혈장성분헌혈, 혈소판혈장성분헌혈에 한함)
					<li> 혈소판수치</li>
					150,000개/μL 이상(혈소판성분헌혈, 혈소판혈장성분헌혈에 한함)
					<li> 다음 헌혈가능일자</li>
					헌혈일로부터 2주 후 같은 요일<br>
					ⓘ 성분헌혈(혈장, 혈소판, 혈소판혈장)이 연 24회인 경우 혈소판성분헌혈, 혈소판혈장성분헌혈 참여 불가
				</td>
			</tr>
		</table>
	</section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp" /><br>
	</footer>
</body>
</html>