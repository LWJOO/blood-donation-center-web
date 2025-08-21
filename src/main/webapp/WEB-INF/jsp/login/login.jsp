<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인</title>
<link rel = "stylesheet" href = "${ pageContext.request.contextPath }/resources/css/layout.css">
</head>
<style>
	section {
	    background: #fff;
	    border-radius: 18px;
	    box-shadow: 0 4px 24px rgba(200,0,0,0.06), 0 1.5px 8px rgba(0,0,0,0.05);
	    max-width: 400px;
	    margin: 56px auto 56px auto;
	    padding: 38px 32px 44px 32px;
	    box-sizing: border-box;
	}
	
	section hr {
	    border: none;
	    border-top: 2.5px solid #c82333;
	    margin: 0 0 18px 0;
	}
	
	section h2 {
	    color: #c82333;
	    font-size: 1.6rem;
	    font-weight: 700;
	    margin-bottom: 18px;
	    letter-spacing: -1px;
	    text-align: center;
	}
	
	section form {
	    width: 100%;
	}
	
	section table {
	    width: 100%;
	    border-collapse: separate;
	    border-spacing: 0 12px;
	    margin: 0 auto;
	    background: none;
	    box-shadow: none;
	}
	
	section th {
	    text-align: left;
	    color: #a00d22;
	    font-size: 1.09rem;
	    font-weight: 600;
	    padding: 0 0 0 2px;
	    vertical-align: middle;
	    width: 90px;
	}
	
	section td {
	    padding: 0;
	}
	
	section input[type="text"],
	section input[type="password"] {
	    width: 100%;
	    padding: 11px 12px;
	    border: 1.5px solid #e2e2e2;
	    border-radius: 7px;
	    font-size: 1.05rem;
	    background: #fafafa;
	    transition: border 0.2s;
	    margin-bottom: 0;
	}
	
	section input[type="text"]:focus,
	section input[type="password"]:focus {
	    border: 1.5px solid #c82333;
	    outline: none;
	    background: #fff;
	}
	
	section button[type="submit"] {
	    background: #c82333;
	    color: #fff;
	    border: none;
	    border-radius: 8px;
	    padding: 13px 0;
	    font-size: 1.13rem;
	    font-weight: 700;
	    width: 100%;
	    margin-top: 18px;
	    box-shadow: 0 2px 8px rgba(200,35,51,0.08);
	    cursor: pointer;
	    transition: background 0.18s, box-shadow 0.18s;
	    letter-spacing: -1px;
	}
	
	section button[type="submit"]:hover {
	    background: #a00d22;
	    box-shadow: 0 4px 18px rgba(200,35,51,0.13);
	}
	
	@media (max-width: 600px) {
	    section {
	        max-width: 99vw;
	        padding: 18px 4vw 22px 4vw;
	        margin: 18px 0;
	    }
	    section h2 {
	        font-size: 1.1rem;
	    }
	    section th {
	        font-size: 1rem;
	        width: 70px;
	    }
	    section input[type="text"],
	    section input[type="password"] {
	        font-size: 0.99rem;
	    }
	    section button[type="submit"] {
	        font-size: 1rem;
	        padding: 10px 0;
	    }
	}
		
</style>
<body>
	<header>
		<jsp:include page = "/WEB-INF/jsp/include/topMenu.jsp" />
	</header>
	<section>
		<div align = "center">
			<hr>
			<h2>로그인</h2>
			<hr><br>
			<form action="${ pageContext.request.contextPath }/login" method = "post">
				<table>
					<tr>
						<th>ID</th>
						<td>
							<input type="text" name="id">
						</td>
					</tr>
					<tr>
						<th>PASSWORD</th>
						<td>
							<input type="password" name="password">
						</td>
					</tr>
				</table>
				<br>
				<button type ="submit">로그인</button>
			</form>
		</div>
	</section>
	<footer>
		<jsp:include page = "/WEB-INF/jsp/include/footer.jsp"/>
	</footer>
</body>
</html>