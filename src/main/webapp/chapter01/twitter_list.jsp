<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Twitter_List</title>
<link rel="stylesheet" href="../css/formcss.css" />
</head>
<body>
	<%
	request.setCharacterEncoding("utf-8");

	//사용자가 입력한 id를 세션에 저장
	String id = request.getParameter("id");

	if (id == null) {
		id = (String) session.getAttribute("id");
		//세션에도 없음
		if (id == null) {
			response.sendRedirect("08_twitter_login.jsp");
			return; // sendRedirect 후 코드 실행 방지
		}
	}

	session.setAttribute("id", id);
	%>

	<div align="center">
		<!-- 메시지 입력 -->
		<h2>My Simple Twitter</h2>
		<p>
			환영합니다, <strong><%=id%></strong>님!
		</p>
		<form method="POST" action="tweet.jsp">
			<label>트윗 입력:</label> <input type="text" name="msg"
				placeholder="메시지를 입력하세요" required /> <br> <br> <input
				type="submit" value="Tweet" />
		</form>
		<hr />

		<!-- 트윗 목록 -->
		<h4>트윗 목록</h4>
		<ul>
			<%
			ArrayList<String> msgs = (ArrayList<String>) application.getAttribute("msgs");

			if (msgs != null && !msgs.isEmpty()) {
				int index = 0;
				for (String msg : msgs) {
			%>
			<li><%=msg%></li>

			<%-- <form action="delete_tweet.jsp" method="get" style="display: inline;">
				<input type="hidden" name="index" value="<%=index%>" /> <input
					type="submit" value="삭제" /> --%>
			</form>
			<%
			index++;
			}
			} else {
			%>
			<p>트윗이 없습니다. 첫 번째 트윗을 남겨보세요!</p>
			<%
			}
			%>
		</ul>
	</div>
</body>
</html>