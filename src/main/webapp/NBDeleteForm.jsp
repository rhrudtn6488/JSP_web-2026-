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
		<h2>게시글 삭제 하기</h2>
		<form action="NBDeleteProcCon.do" method="post">
			<table border="1" width="600"
				class="table table-striped table-bordered table-hover">

				<tr height="40">
					<td colspan="4" align="center"><input type="hidden" name="num"
						value="${bean.num}"> <input type="button" value="글삭제"
						onclick="deleteCheck();">&nbsp;&nbsp; <input type="button"
						value="전체글보기" onclick="location.href='NBListCon.do'"></td>
				</tr>


			</table>
		</form>
		<script>
			function deleteCheck() {
				if (confirm("글을 삭제하시겠습니까?")) {
					document.forms[0].submit(); // 예 → 삭제 진행
				}
				// 아니오 → 아무 동작 없음 (현재 페이지 유지)
			}
		</script>

	</center>
</body>
</html>