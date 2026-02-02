<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link rel="stylesheet" type="text/css" href="./css/NB.css">
<title>Insert title here</title>
</head>
<body>

	<center>
		<div id="list">
			<h2>게시글 보기(전체글: ${count } )</h2>
		</div>

		<div id="write">
			<a href="NBWriteForm.jsp" style="text-decoration: none">글쓰기</a>
		</div>

		<div>
			<table class="table table-striped table-bordered table-hover">
				<thead>
					<tr height="40">
						<th width="150">번호</th>
						<th width="500">제목</th>
						<th width="150">작성자</th>
						<th width="150">작성일</th>
						<th width="150">조회</th>
					</tr>
				</thead>

				<tbody>
					<c:set var="number" value="${number }" />

					<c:forEach var="bean" items="${v }">

						<!-- ✅ 원글만 출력: 너 DB에서는 원글 re_level이 1 -->
						<c:if test="${bean.re_level == 1}">
							<tr height="40">
								<td width="50" align="left">${number }</td>

								<td width="300" align="left"><a
									href="NBInfoControl.do?num=${bean.num}"
									style="text-decoration: none"> ${bean.subject} </a></td>

								<td width="100" align="center">${bean.writer }</td>
								<td width="150" align="center">${bean.reg_date }</td>
								<td width="80" align="center">${bean.readcount }</td>
							</tr>

							<c:set var="number" value="${number-1 }" />
						</c:if>

					</c:forEach>
				</tbody>
			</table>
		</div>

		<p />
		<c:if test="${count>0 }">
			<c:set var="pageCount"
				value="${count/pageSize+(count%pageSize==0 ? 0 : 1) }" />

			<c:set var="startPage" value="${1}" />

			<c:if test="${currentPage%10 != 0 }">
				<fmt:parseNumber var="result" value="${currentPage/10 }"
					integerOnly="true" />
				<c:set var="startPage" value="${ result*10+1}" />
			</c:if>

			<c:set var="pageBlock" value="${10 }" />
			<c:set var="endPage" value="${startPage+pageBlock-1 }" />

			<c:if test="${endPage>pageCount}">
				<c:set var="endPage" value="${pageCount}" />
			</c:if>

			<c:if test="${startPage>10 }">
				<a href="NBListCon.do?pageNum=${startPage-10 }"
					style="text-decoration: none">[이전]</a>
			</c:if>

			<c:forEach var="i" begin="${startPage }" end="${endPage }">
				<a href="NBListCon.do?pageNum=${i}" style="text-decoration: none">[${i}]</a>
			</c:forEach>

			<c:if test="${endPage<pageCount }">
				<a href="NBListCon.do?pageNum=${startPage+10 }"
					style="text-decoration: none">[다음]</a>
			</c:if>
		</c:if>
	</center>
</body>
</html>
