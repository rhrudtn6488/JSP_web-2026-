<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="./css/NB.css">
</head>
<body class="view-page nb-view">
	<center>
		<h2>게시글 보기</h2>
		<table class="table table-striped table-bordered table-hover">
			<tbody>
				<tr height="40">
					<th align="center">글번호</th>
					<th align="left">${bean.num}</th>
					<th align="center">조회수</th>
					<th align="left">${bean.readcount}</th>
				</tr>

				<tr height="40">
					<th align="center">작성자</th>
					<td align="left">${bean.writer}</td>
					<th align="center">작성일</th>
					<td align="left">${bean.reg_date}</td>
				</tr>

				<tr height="40">
					<th align="center">제목</th>
					<td align="left" colspan="3">${bean.subject}</td>
				</tr>

				<tr height="40">
					<th align="center">글내용</th>
					<td align="left" colspan="3">${bean.content}</td>
				</tr>

				<tr height="40">
					<th align="center" colspan="5"><input type="button"
						value="답글달기"
						onclick="location.href='NBRewriteCon.do?num=${bean.num}&ref=${bean.ref}&re_step=${bean.re_step}&re_level=${bean.re_level}'" />
						&nbsp;

						<form action="NBDeleteProcCon.do" method="post" id="deleteForm"
							style="display: inline;">
							<input type="hidden" name="num" value="${bean.num}"> <input
								type="button" value="글삭제" onclick="deleteCheck();">
						</form> &nbsp; <input type="button" value="글수정"
						onclick="location.href='NBUpdateCon.do?num=${bean.num}'" />
						&nbsp; <input type="button" value="목록보기"
						onclick="location.href='NBListCon.do'" /></th>
				</tr>
			</tbody>
		</table>
		<h3>답글</h3>

		<table width="600"
			class="table table-striped table-bordered table-hover">
			<tr height="40">
				<th width="120">작성자</th>
				<th>내용</th>
				<th width="140">작성일</th>
			</tr>

			<c:forEach var="r" items="${thread}">
				<!-- 원글(bean.num)과 같은 글은 제외하고 답글만 보여주고 싶으면 아래 if 사용 -->
				<c:if test="${r.num != bean.num}">
					<tr height="40">
						<td align="center">${r.writer}</td>

						<td style="padding-left:${r.re_level * 20}px;"><c:if test="${r.re_level > 0}">ㄴ </c:if> <b>${r.subject}</b><br>
							${r.content}</td>

						<td align="center">${r.reg_date}</td>
					</tr>
				</c:if>
			</c:forEach>
		</table>

		<script>
			function deleteCheck() {
				if (confirm("글을 삭제하시겠습니까?")) {
					document.getElementById("deleteForm").submit();
				}
			}
		</script>
	</center>
</body>
</html>