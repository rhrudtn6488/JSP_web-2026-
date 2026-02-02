package NB;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/NBWriteProcCon.do")
public class NBWriteProcCon extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		reqPro(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		reqPro(request, response);
	}

	protected void reqPro(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("utf-8");

		// -------------------JSP(Front)-------------------

		// String writer = request.getParameter("writer");
		String subject = request.getParameter("subject");
		String content = request.getParameter("content");

		NBDTO bean = new NBDTO();
		// -------------------JSP(Back)-------------------
		bean.setWriter(request.getParameter("writer"));
		bean.setSubject(subject);
		bean.setContent(content);

		// -------------------Modle(Database)---------------
		NBDAO bdao = new NBDAO();
		bdao.insertNB(bean);

		// 글쓰기 완료 후 글번호 처리 ("BoardListCon.do") 이동
		response.sendRedirect("NBListCon.do");

	}
}