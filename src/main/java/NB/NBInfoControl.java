package NB;

import java.io.IOException;
import java.util.Vector;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/NBInfoControl.do")
public class NBInfoControl extends HttpServlet {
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

	    int num = Integer.parseInt(request.getParameter("num"));

	    NBDAO dao = new NBDAO();

	    // 1) 클릭한 글 1개
	    NBDTO bean = dao.getOneNB(num);

	    // 2) 그 글이 속한 그룹(ref)의 전체 글+답글
	    Vector<NBDTO> thread = dao.getThreadByRef(bean.getRef());

	    request.setAttribute("bean", bean);
	    request.setAttribute("thread", thread);

	    RequestDispatcher dis = request.getRequestDispatcher("NBInfo.jsp"); // 너 상세 JSP명에 맞춰
	    dis.forward(request, response);

	}
}