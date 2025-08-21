<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri = "jakarta.tags.core" %>
<style>
	.menu:after{display:block; content:''; clear:both;}
	.menu > li {position: relative; display: inline-block; float: none; margin-right: 10px; list-style: none;}
	.menu > li > a{display:block; padding:0 15px; background:#333; width:190px; height:40px; line-height:40px; color:#fff; list-style: none; text-align: center;}
	.menu > li:hover .depth_1 {display:block; list-style-type: none; padding-left:0px;}
	.menu .depth_1{display:none; position:absolute; left:0; right:0; text-align:center;}
	.menu .depth_1 a{display:block; padding:5px; background:#666; color:#fff;}
	.menu-row {text-align: center; padding: 0;}
	/* 전체 배경 및 폰트 */
	body {
	    background: #f9f5f2;
	    font-family: 'Noto Sans KR', 'Apple SD Gothic Neo', Arial, sans-serif;
	    color: #222;
	    margin: 0;
	}
	
	/* 테이블 레이아웃 */
	table {
	    width: 100%;
	    border-collapse: collapse;
	    background: #fff;
	    box-shadow: 0 2px 16px rgba(200,0,0,0.05);
	}
	
	/* 로고 영역 */
	td[rowspan] {
	    background: #fff;
	    text-align: left;
	    padding-left: 32px;
	    border-bottom: 1.5px solid #e2e2e2;
	}
	
	td[rowspan] a img {
	    display: block;
	    margin: 0 auto;
	}
	
	/* 회원/로그인/마이페이지 메뉴 */
	nav {
	    text-align: right;
	    padding: 16px 32px 0 0;
	}
	
	nav a,
	nav .nav-link,
	nav button.nav-link {
	    color: #c82333;
	    background: #fff0f0;
	    border-radius: 5px;
	    padding: 7px 14px;
	    margin-left: 6px;
	    font-weight: 500;
	    font-size: 1.02rem;
	    text-decoration: none;
	    transition: background 0.2s, color 0.2s;
	    border: none;
	    cursor: pointer;
	    display: inline-block;
	    vertical-align: middle;
	}
	
	nav a:hover,
	nav .nav-link:hover,
	nav button.nav-link:hover {
	    background: #c82333;
	    color: #fff;
	}
		
	
	
	/* 메인 메뉴 */
	ul.menu {
    display: inline-block;
    float: none;
    margin: 0 auto;
    padding: 0 0 0 0;
    background: #fff;
    border-bottom: 2.5px solid #c82333;
    min-height: 48px;
}

	
	.menu:after {
	    display: block;
	    content: '';
	    clear: both;
	}
	
	.menu > li {
	    position: relative;
	    float: left;
	    margin-right: 10px;
	    list-style: none;
	}
	
	.menu > li > a {
	    display: block;
	    padding: 0 32px;
	    background: #c82333;
	    color: #fff;
	    width: 170px;
	    height: 48px;
	    line-height: 48px;
	    text-align: center;
	    font-weight: 600;
	    font-size: 1.08rem;
	    border-radius: 8px 8px 0 0;
	    box-shadow: 0 2px 8px rgba(200,35,51,0.07);
	    text-decoration: none;
	    transition: background 0.18s, color 0.18s;
	}
	
	.menu > li > a:hover,
	.menu > li:hover > a {
	    background: #a00d22;
	    color: #fffbe7;
	}
	
	/* 드롭다운(서브메뉴) */
	.menu .depth_1 {
	    display: none;
	    position: absolute;
	    left: 0;
	    top: 48px;
	    min-width: 170px;
	    background: #fff;
	    border: 1.5px solid #c82333;
	    border-top: none;
	    border-radius: 0 0 8px 8px;
	    box-shadow: 0 8px 24px rgba(200,35,51,0.07);
	    z-index: 100;
	    padding: 0;
	    text-align: center;
	}
	
	.menu > li:hover .depth_1 {
	    display: block;
	    animation: fadeInDown 0.18s;
	}
	
	@keyframes fadeInDown {
	    from { opacity: 0; transform: translateY(-8px);}
	    to { opacity: 1; transform: translateY(0);}
	}
	
	.menu .depth_1 li {
	    list-style: none;
	    border-bottom: 1px solid #f5d9d9;
	}
	
	.menu .depth_1 li:last-child {
	    border-bottom: none;
	}
	
	.menu .depth_1 a {
	    display: block;
	    padding: 11px 0;
	    background: #fff;
	    color: #c82333;
	    font-size: 1.01rem;
	    font-weight: 500;
	    text-decoration: none;
	    border-radius: 0 0 8px 8px;
	    transition: background 0.16s, color 0.16s;
	}
	
	.menu .depth_1 a:hover {
	    background: #fff0f0;
	    color: #a00d22;
	}
	
	/* 반응형 */
	@media (max-width: 900px) {
	    ul.menu {
	        padding-left: 4vw;
	    }
	    .menu > li > a {
	        width: 120px;
	        padding: 0 10px;
	        font-size: 0.97rem;
	    }
	    .menu .depth_1 {
	        min-width: 120px;
	    }
	    nav {
	        padding-right: 6vw;
	    }
	    td[rowspan] {
	        padding-left: 8px;
	    }
	}
		
</style>
<table style = "width:100%; height: 100%" >
	<tr>
		<td rowspan = "" style = "width:240px; height:70px;">
			<a href = "${ pageContext.request.contextPath }/">
				<img src = "${ pageContext.request.contextPath }/resources/images/bloodlogo.png"  style = "width:240px; height:65px;">
			</a>
		</td>
		<td colspan = "3">
			<nav align = "right">
				<c:choose>
					<c:when test="${ empty memberVO }">
						<a href = "${ pageContext.request.contextPath }/login/signup">회원가입</a>
						<a href = "${ pageContext.request.contextPath }/login">로그인 </a>
				 	</c:when>
				 </c:choose>
				<c:choose>
					<c:when test="${ not empty memberVO }">			 
						<form action="${pageContext.request.contextPath}/logout" method="post" style="display:inline;">
						    <button type="submit" class="nav-link">
						        로그아웃
						    </button>
						</form>
						<a href = "${ pageContext.request.contextPath }/mypage">마이페이지</a>
					</c:when>
				</c:choose>
			</nav>
		</td>
	</tr>
	<tr>
		<td colspan="4" class="menu-row">
            <ul class="menu">
			  <li>
			    <a href="${pageContext.request.contextPath}/bloodinfo/need">헌혈지식</a>
			    <ul class="depth_1">
			      <li><a href="${pageContext.request.contextPath}/bloodinfo/need">헌혈 필요성</a></li>
			      <li><a href="${pageContext.request.contextPath}/bloodinfo/kind">헌혈 종류</a></li>
			      <li><a href="${pageContext.request.contextPath}/bloodinfo/info">헌혈 관련 정보</a></li>
			    </ul>
			  </li>
			  <li>
			    <a href="${pageContext.request.contextPath}/participation/reservation">헌혈참여</a>
			    <ul class="depth_1">
			      <li><a href="${pageContext.request.contextPath}/participation/questionnaire">전자문진</a></li>
			      <li><a href="${pageContext.request.contextPath}/participation/findhouse">현혈의 집 찾기</a></li>
			      <li><a href="${pageContext.request.contextPath}/participation/reservation">헌혈 예약</a></li>
			    </ul>
			  </li>
			  <li>
			    <a href="${pageContext.request.contextPath}/costomercenter/frequently">고객센터</a>
			    <ul class="depth_1">
			      <li><a href="${pageContext.request.contextPath}/costomercenter/frequently">자주 묻는 질문</a></li>
			      <li><a href="${pageContext.request.contextPath}/costomercenter/qanda">질문하기</a></li>
			    </ul>
			  </li>
			  <li>
			    <a href="${pageContext.request.contextPath}/event/event">뉴스 & 이벤트</a>
			    <ul class="depth_1">
			      <li><a href="${pageContext.request.contextPath}/event/event">이벤트</a></li>
			      <li><a href="${pageContext.request.contextPath}/event/news">헌혈 뉴스</a></li>
			    </ul>
			  </li>
			  <li>
			    <a href="${pageContext.request.contextPath}/announcement/announcement">공지사항</a>
			     <ul class="depth_1">
			      <li><a href="${pageContext.request.contextPath}/announcement/announcement">공지사항</a></li>
			  </li>
			</ul>
		</td>
	</tr>
</table>
