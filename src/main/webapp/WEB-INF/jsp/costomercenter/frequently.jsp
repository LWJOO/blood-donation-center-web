<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
    <title>자주 묻는 질문</title>
    <link rel = "stylesheet" href = "${pageContext.request.contextPath}/resources/css/layout.css">  
    <style>
        .faq-item { margin-bottom: 15px; border: 1px solid #ddd; padding: 10px; }
        .pagination { margin-top: 20px; text-align: center; }
        
        section {
		    background: #fff;
		    border-radius: 18px;
		    box-shadow: 0 4px 24px rgba(200,0,0,0.06), 0 1.5px 8px rgba(0,0,0,0.05);
		    max-width: 800px;
		    margin: 40px auto 40px auto;
		    padding: 40px 32px 48px 32px;
		    box-sizing: border-box;
		}
		
		section h2 {
		    color: #c82333;
		    font-size: 1.7rem;
		    font-weight: 700;
		    margin-bottom: 28px;
		    letter-spacing: -1px;
		    text-align: left;
		}
		
		.faq-item {
		    margin-bottom: 20px;
		    border: none;
		    background: #fff7f7;
		    border-radius: 12px;
		    box-shadow: 0 2px 8px rgba(200,35,51,0.05);
		    padding: 0;
		    transition: box-shadow 0.2s;
		}
		
		.faq-item details {
		    border-radius: 12px;
		    overflow: hidden;
		}
		
		.faq-item summary {
		    cursor: pointer;
		    padding: 18px 24px;
		    font-size: 1.15rem;
		    font-weight: 600;
		    color: #a00d22;
		    background: #fff;
		    outline: none;
		    border-radius: 12px 12px 0 0;
		    transition: background 0.15s;
		    border-bottom: 1px solid #f0c6c6;
		}
		
		.faq-item details[open] summary {
		    background: #ffeaea;
		}
		
		.faq-item details > div {
		    padding: 18px 26px 22px 26px;
		    font-size: 1.04rem;
		    color: #444;
		    background: #fff7f7;
		    line-height: 1.7;
		}
		
		.pagination {
		    margin-top: 36px;
		    text-align: center;
		}
		
		.pagination a, .pagination strong {
		    display: inline-block;
		    margin: 0 4px;
		    padding: 7px 13px;
		    font-size: 1.06rem;
		    border-radius: 6px;
		    text-decoration: none;
		    color: #c82333;
		    background: #fff7f7;
		    font-weight: 600;
		    transition: background 0.15s, color 0.15s;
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
		        padding: 18px 4vw 28px 4vw;
		        margin: 18px 0;
		    }
		    section h2 {
		        font-size: 1.13rem;
		    }
		    .faq-item summary {
		        font-size: 1rem;
		        padding: 13px 10px;
		    }
		    .faq-item details > div {
		        font-size: 0.97rem;
		        padding: 10px 10px 14px 14px;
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
		<jsp:include page = "/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
    <section>
        <h2>자주 묻는 질문</h2>
        
        <!-- FAQ 목록 -->
        <c:forEach var="faq" items="${faqList}">
            <div class="faq-item">
                <details>
                    <summary>${faq.question}</summary>
                    <div>${faq.answer}</div>
                </details>
            </div>
        </c:forEach>

        <!-- 페이징 -->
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
    </section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp" />
	</footer>
</body>
</html>
