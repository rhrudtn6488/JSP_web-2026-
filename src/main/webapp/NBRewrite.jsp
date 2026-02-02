<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="./css/NB.css">
</head>
<head>
<title>답글 작성</title>
<link rel="stylesheet" href="./css/board.css">
</head>
<body class="nb-view nb-reply">
	<center>
		<h2>답글 작성</h2>

		<form action="NBRewriteProcCon.do" method="post">
			<input type="hidden" name="ref" value="${ref}"> <input
				type="hidden" name="re_step" value="${re_step}"> <input
				type="hidden" name="re_level" value="${re_level}">

			<table width="600"
				class="table table-striped table-bordered table-hover">
				<tr height="40">
					<td width="150" align="center">작성자</td>
					<td><input type="text" name="writer" required></td>
				</tr>
				<tr height="40">
					<td align="center">제목</td>
					<td><input type="text" name="subject" value="[답글] " size="60"
						required></td>
				</tr>
				<tr height="40">
					<td align="center">내용</td>
					<td><textarea name="content" rows="10" cols="60" required></textarea></td>
				</tr>
				<tr height="40">
					<td colspan="2">
						<div class="form-buttons">
							<input type="submit" value="답글등록" style="width: 200px;"> <input type="button"
								value="취소" onclick="history.back()" style="width: 200px;">
						</div>
					</td>
				</tr>
			</table>
		</form>
	</center>
</body>
</html>