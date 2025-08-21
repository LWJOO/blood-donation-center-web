<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    Object loginUser = session.getAttribute("memberVO");
    pageContext.setAttribute("loginUser", loginUser);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>문의/Q&A</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
    <style>
		section {
		    background: #fff;
		    border-radius: 18px;
		    box-shadow: 0 4px 24px rgba(200,0,0,0.06), 0 1.5px 8px rgba(0,0,0,0.05);
		    max-width: 850px;
		    margin: 38px auto 40px auto;
		    padding: 44px 32px 48px 32px;
		    box-sizing: border-box;
		    min-height: 540px;
		}
		section h2 {
		    color: #c82333;
		    font-size: 2rem;
		    font-weight: 800;
		    margin-bottom: 32px;
		    letter-spacing: -1px;
		    text-align: left;
		    border-left: 6px solid #c82333;
		    padding-left: 16px;
		    background: linear-gradient(90deg, #fff7f7 60%, #fff 100%);
		}
		.faq-table {
		    width: 100%;
		    border-collapse: separate;
		    border-spacing: 0;
		    box-shadow: 0 2px 12px rgba(200,35,51,0.06);
		    border-radius: 12px;
		    overflow: hidden;
		    background: #fff;
		    margin-bottom: 34px;
		}
		.faq-table th, .faq-table td {
		    padding: 15px 12px;
		    font-size: 1.08rem;
		    text-align: center;
		}
		.faq-table th {
		    background: #fff7f7;
		    color: #c82333;
		    font-weight: 800;
		    border-bottom: 2px solid #f0c6c6;
		    letter-spacing: -0.5px;
		}
		.faq-table td {
		    background: #fff;
		    border-bottom: 1px solid #f4e0e0;
		    transition: background 0.17s;
		}
		.faq-table tr:last-child td {
		    border-bottom: none;
		}
		.faq-table td.title-cell {
		    text-align: left;
		    font-weight: 600;
		    color: #a00d22;
		    padding-left: 22px;
		}
		.faq-table tr:hover td {
		    background: #fff2f2;
		}
		.faq-table a {
		    color: #a00d22;
		    font-weight: 700;
		    text-decoration: none;
		    transition: color 0.15s;
		}
		.faq-table a:hover {
		    color: #c82333;
		    text-decoration: underline;
		}
		.faq-table .answer-complete {
		    color: #22a722;
		    font-weight: 700;
		    letter-spacing: 0.5px;
		}
		.faq-table .answer-none {
		    color: #c82333;
		    font-weight: 700;
		    letter-spacing: 0.5px;
		}
		.btn-write {
		    display: inline-block;
		    background: linear-gradient(90deg, #fff7f7 60%, #ffeaea 100%);
		    color: #c82333;
		    border: 1.5px solid #c82333;
		    border-radius: 6px;
		    padding: 9px 28px;
		    font-weight: 800;
		    font-size: 1.13rem;
		    margin-bottom: 22px;
		    margin-left: 2px;
		    cursor: pointer;
		    transition: background 0.15s, color 0.15s, box-shadow 0.15s;
		    text-decoration: none;
		    box-shadow: 0 2px 8px rgba(200,35,51,0.04);
		}
		.btn-write:hover {
		    background: #c82333;
		    color: #fff;
		    box-shadow: 0 4px 16px rgba(200,35,51,0.09);
		}
		.pagination {
		    margin-top: 38px;
		    text-align: center;
		}
		.pagination a, .pagination strong {
		    display: inline-block;
		    margin: 0 4px;
		    padding: 8px 15px;
		    font-size: 1.07rem;
		    border-radius: 6px;
		    text-decoration: none;
		    color: #c82333;
		    background: #fff7f7;
		    font-weight: 700;
		    transition: background 0.15s, color 0.15s;
		    letter-spacing: 0.5px;
		}
		.pagination a:hover {
		    background: #c82333;
		    color: #fff;
		}
		.pagination strong {
		    background: #c82333;
		    color: #fff;
		}
		@media (max-width: 700px) {
		    section {
		        max-width: 100vw;
		        padding: 18px 3vw 28px 3vw;
		        margin: 18px 0;
		        min-height: unset;
		    }
		    section h2 {
		        font-size: 1.13rem;
		        padding-left: 8px;
		    }
		    .faq-table th, .faq-table td {
		        font-size: 0.97rem;
		        padding: 8px 5px;
		    }
		    .faq-table td.title-cell {
		        padding-left: 10px;
		    }
		    .btn-write {
		        font-size: 0.97rem;
		        padding: 6px 12px;
		    }
		    .pagination a, .pagination strong {
		        font-size: 0.97rem;
		        padding: 5px 8px;
		    }
		}
		</style>

</head>
<body>
    <header>
        <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
    </header>
    <section>
	    <h2>문의/Q&A</h2>
	    <table class="faq-table">
	        <thead>
	            <tr>
	                <th style="width: 50%;">질문 제목</th>
	                <th style="width: 20%;">작성일</th>
	                <th style="width: 15%;">답변 유무</th>
	            </tr>
	        </thead>
	        <tbody>
	            <c:forEach var="qaa" items="${qaaList}">
	                <tr>
	                    <td class="title-cell">
	                        <a href="${pageContext.request.contextPath}/costomercenter/qanda/detail?no=${qaa.questionNo}" style="color:#a00d22;font-weight:600;text-decoration:none;">
	                            ${qaa.title}
	                        </a>
	                    </td>
	                    <td>${qaa.writeTime}</td>
	                    <td>
	                        <c:choose>
	                            <c:when test="${not empty qaa.answer}">
	                                <span style="color: #22a722; font-weight: 600;">답변완료</span>
	                            </c:when>
	                            <c:otherwise>
	                                <span style="color: #c82333; font-weight: 600;">미답변</span>
	                            </c:otherwise>
	                        </c:choose>
	                    </td>
	                </tr>
	            </c:forEach>
	            <c:if test="${empty qaaList}">
	                <tr>
	                    <td colspan="3" style="color:#aaa;">등록된 질문이 없습니다.</td>
	                </tr>
	            </c:if>
	        </tbody>
	    </table>
	    <div class="pagination">
	        <c:if test="${page > 1}">
	            <a href="?page=${page-1}">이전</a>
	        </c:if>
	        <c:forEach var="i" begin="1" end="${totalPages}">
	            <c:choose>
	                <c:when test="${i == page}">
	                    <strong>${i}</strong>
	                </c:when>
	                <c:otherwise>
	                    <a href="?page=${i}">${i}</a>
	                </c:otherwise>
	            </c:choose>
	        </c:forEach>
	        <c:if test="${page < totalPages}">
	            <a href="?page=${page+1}">다음</a>
	        </c:if>
	    </div>
	    <c:if test="${not empty loginUser}">
	        <div style="text-align:right; margin-top:28px;">
	            <a href="${pageContext.request.contextPath}/costomercenter/qanda/write" class="btn-write">질문 작성</a>
	        </div>
	    </c:if>
	</section>
    <footer>
        <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
    </footer>
</body>
</html>
