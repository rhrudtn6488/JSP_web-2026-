<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Tweet</title>
<link rel="stylesheet" href="../css/formcss.css" />
</head>
<body>
	<%
	request.setCharacterEncoding("utf-8");

	//로그인 정보 가져오기(session)
	String id = (String) session.getAttribute("id");

	//트위 메세지 가져오기(request)
	String msg = request.getParameter("msg");

	//메세지 ArrayList의 예전 메세지 불러오기
	ArrayList<String> msgs = (ArrayList<String>) application.getAttribute("msg");

	//msgs == null 일때 mags만들어서 application영역에 저장
	if (msgs == null) {
		msgs = new ArrayList<String>();
		application.setAttribute("msgs", msgs);
	}
	//신규 메세지 추가
	msgs.add(id + ":" + msg);
	
	//tweet_list 페이지로 이동
	response.sendRedirect("twitter_list.jsp");
	%>
</body>
</html>