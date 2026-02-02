<%@page import="model.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>회원탈퇴</title>
<link rel="stylesheet" type="text/css" href="../css/member.css" />
</head>
<body>
	<%
	request.setCharacterEncoding("UTF-8");
	%>

	<jsp:useBean class="model.MemberDTO" id="mdto">
		<jsp:setProperty name="mdto" property="*" />
	</jsp:useBean>

	<%
	MemberDAO mdao = new MemberDAO();
	String pass = mdao.getPass(mdto.getId());//DB에 있는 비밀번호
	//내가 입력한 패스워드와 데이터베이스에 있는 패스워드 일치 여부	
	if (mdto.getPass1().equals(pass)) {
		mdao.deleteMember(mdto.getId()); //삭제 완료
	%>
	<script type="text/javascript">
		alert("삭제완료")
		location.replace("MemberList.jsp")
	</script>
	<%
	//response.sendRedirect("MemberList.jsp");
	} else {
	%>
	<script type="text/javascript">
		alert("패스워드가 일치하지 않습니다.")
		history.go(-1);
	</script>

	<%
	}
	%>
</body>
</html>