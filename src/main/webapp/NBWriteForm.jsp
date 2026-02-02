<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="./css/NB.css">
</head>
<body>
	<center>
		<div id="container">

			<h2>게시글 입력하기</h2>
			<p />
			<form action="NBWriteProcCon.do" method="get">

				<table class="table table-striped table-bordered table-hover">
					<tbody>
						<tr height="50">
							<th width="150" align="center">작성자</th>
							<td width="400" align="left"><input type="text"
								name="writer" size="60" style="background: transparent;">
							</td>
						</tr>
						<tr height="50">
							<th width="150" align="center">제목</th>
							<td width="400" align="left"><input type="text"
								name="subject" size="60" style="background: transparent">
							</td>
						</tr>
						<tr height="50">
							<th width="150" align="center">글내용</th>
							<td width="400" align="left"><textarea rows="10" cols="50"
									name="content"></textarea></td>
						</tr>

						<tr height="50">
							<th align="center" colspan="2"><input type="submit"
								value="글쓰기">&nbsp;&nbsp; <input type="reset"
								value="다시작성"> &nbsp;&nbsp; <input type="button"
								onclick="location.href='NBListCon.do'" value="목록보기" />
						</tr>
					</tbody>
				</table>

			</form>
		</div>
	</center>
</body>
</html>