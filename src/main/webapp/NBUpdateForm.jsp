<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="./css/NB.css">
</head>
<body>
	<center>
		<h2>게시글 수정 하기</h2>
		<form action="NBUpdateProcCon.do" method="post"
			onsubmit="return updateCheck();">
			<table width="600"
				class="table table-striped table-bordered table-hover">
				<tr height="40">
					<td width="150" align="center">작성자</td>
					<td width="150" align="center">${bean.writer }</td>
					<td width="150" align="center">작성일</td>
					<td width="150" align="center">${bean.reg_date }</td>
				</tr>

				<tr height="40">
					<td width="150" align="center">제목</td>
					<td width="450" colspan="3"><input type="text" name="subject"
						value="${bean.subject}" size="60"
						style="border: none; background: transparent" /></td>
				</tr>

				<tr height="40">
					<td width="150" align="center">글내용</td>
					<td width="450" colspan="3">&nbsp; <textarea rows="10"
							cols="60" name="content" align="left">
				${bean.content }
				</textarea>
					</td>
				</tr>

				<tr height="40">
					<td colspan="4" align="center"><input type="hidden" name="num"
						value="${bean.num}" /> <input type="submit" value="수정하기" />&nbsp;&nbsp;
						<input type="reset" value="취소" />&nbsp;&nbsp; <input
						type="button" value="전체글보기" onclick="location.href='NBListCon.do'">
					</td>
				</tr>


			</table>
		</form>
		<script>
			function updateCheck() {
				if (confirm("진짜로 수정하시겠습니까?")) {
					document.forms[0].submit(); // 폼 전송
				}
			}
		</script>
	</center>

</body>
</html>