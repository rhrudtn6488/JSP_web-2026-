package NB;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

public class NBDAO {
	// 오라클 접속
	String url = "jdbc:oracle:thin:@localhost:1521:xe";
	String user = "soldesk";
	String pass = "12345";

	Connection con; // 접속 설정
	PreparedStatement pstmt; // String -> Sql 로 형변환
	ResultSet rs; // 데이터 즉 결과값 리턴 받는 객체

	// ------------------------------------------------

	public void getCon() {
		try {

			Class.forName("oracle.jdbc.driver.OracleDriver");
			con = DriverManager.getConnection(url, user, pass);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}// getCon

	// -----------------------------------------------
	// #1 전체 게시글 개수
	public int getallCount() {

		getCon();
		int count = 0;

		try {

			// 쿼리
			String sql = "select count(*) from NB";
			pstmt = con.prepareStatement(sql); // sql

			// 쿼리 결과 받기
			rs = pstmt.executeQuery(); // sql 결과

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return count;

	}

	// ---------------------------------------------
	// #2. 전체 게시글 가져오기
	public Vector<NBDTO> getAllNB(int startRow, int endRow) {

		getCon();
		Vector<NBDTO> v = new Vector<NBDTO>();

		try {
			// Rownum : 오라클에만 존재
			String sql = "SELECT * FROM (SELECT A.* ,Rownum Rnum FROM (SELECT * FROM NB ORDER BY ref desc, re_step asc) A) WHERE Rnum >= ? and Rnum <= ?";

			pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, startRow);
			pstmt.setInt(2, endRow);

			rs = pstmt.executeQuery();

			while (rs.next()) {
				// 오라클에서 데이터를 가져와서 DTO에 저장
				NBDTO bean = new NBDTO();
				bean.setNum(rs.getInt(1));
				bean.setWriter(rs.getString(2));
				bean.setSubject(rs.getString(3));
				bean.setReg_date(rs.getDate(4).toString());
				bean.setRef(rs.getInt(5));
				bean.setRe_step(rs.getInt(6));
				bean.setRe_level(rs.getInt(7));
				bean.setReadcount(rs.getInt(8));
				bean.setContent(rs.getString(9));
				// 저장된 객체를 벡터배열방에 담기
				v.add(bean);
			}
			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return v;
	}// getAllBoard

	// ---------------------------------------------
	// #3. 게시글 입력(insert into)
	public void insertNB(NBDTO bean) {

		getCon();

		int ref = 0;
		int re_step = 1;
		int re_level = 1;

		try {

			// 먼저 시퀀스 값을 가져와서 num과 ref에 동일하게 사용
			String seqSql = "select NB_seq.nextval from dual";
			pstmt = con.prepareStatement(seqSql);
			rs = pstmt.executeQuery();

			int num = 0;
			if (rs.next()) {
				num = rs.getInt(1);
			}
			ref = num; // ref를 num과 동일하게 설정 (최신글이 위로)
			// ----------------------------------------------------------
			// ✅ [변경] NUM에 NB_seq.nextval을 또 쓰지 말고, 위에서 뽑은 num을 사용
			String sql = "insert into NB values(?,?,?,sysdate,?,?,?,0,?)";
			pstmt = con.prepareStatement(sql);

			// ? (테이블 컬럼 순서: NUM, writer, SUBJECT, reg_date, REF, RE_STEP, RE_LEVEL,
			// READCOUNT, CONTENT)
			pstmt.setInt(1, num); // ✅ NUM
			pstmt.setString(2, bean.getWriter()); // writer
			pstmt.setString(3, bean.getSubject()); // subject
			pstmt.setInt(4, ref); // ref
			pstmt.setInt(5, re_step); // re_step
			pstmt.setInt(6, re_level); // re_level
			pstmt.setString(7, bean.getContent()); // content

			pstmt.executeUpdate();

			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}

	}// insertBoard

	// ------------------------상세정보----------------------------
	// #4. getOneBoard(num)

	public NBDTO getOneNB(int num) {
		getCon();
		NBDTO bean = new NBDTO();

		try {

			// 게시글을 읽었다는 조회수 증가
			String countsql = "update NB set readcount=readcount+1 where num=?";
			pstmt = con.prepareStatement(countsql);

			pstmt.setInt(1, num);
			pstmt.executeUpdate();

			// ------------------------------------------------
			// 상세정보
			String sql = "SELECT * FROM NB where num=?";

			pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, num);

			rs = pstmt.executeQuery(); // 오라클에서 가져옴

			if (rs.next()) {
				// 오라클에서 데이터를 가져와서 DTO bean에 저장

				bean.setNum(rs.getInt(1));
				bean.setWriter(rs.getString(2));
				bean.setSubject(rs.getString(3));
				bean.setReg_date(rs.getDate(4).toString());
				bean.setRef(rs.getInt(5));
				bean.setRe_step(rs.getInt(6));
				bean.setRe_level(rs.getInt(7));
				bean.setReadcount(rs.getInt(8));
				bean.setContent(rs.getString(9));
			}
			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}
		return bean;
	}

	// ------------------------------------------------
	// #5.조회수 증가하지 않는 업데이트
	public NBDTO getOneUpdateNB(int num) {
		getCon();
		NBDTO bean = new NBDTO();

		try {

			// 게시글을 읽었다는 조회수 증가
			String sql = "SELECT * FROM NB where num=?";

			pstmt = con.prepareStatement(sql);

			pstmt.setInt(1, num);
			rs = pstmt.executeQuery(); // 오라클에서 가져옴

			if (rs.next()) {
				// 오라클에서 데이터를 가져와서 DTO bean에 저장

				bean.setNum(rs.getInt(1));
				bean.setWriter(rs.getString(2));
				bean.setSubject(rs.getString(3));
				bean.setReg_date(rs.getDate(4).toString());
				bean.setRef(rs.getInt(5));
				bean.setRe_step(rs.getInt(6));
				bean.setRe_level(rs.getInt(7));
				bean.setReadcount(rs.getInt(8));
				bean.setContent(rs.getString(9));
			}
			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}
		return bean;
	}
	// -------------------------------------------------

	public void UpdateNB(int num, String subject, String content) {

		getCon();

		try {
			String sql = "update NB set subject=?, content=? where num=?";
			pstmt = con.prepareStatement(sql);

			pstmt.setString(1, subject);
			pstmt.setString(2, content);
			pstmt.setInt(3, num);

			int result = pstmt.executeUpdate();
			System.out.println("🔥 update 결과 = " + result);

			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	// ---------------------------------------------------
	// #6. 삭제: deleteBoard

	public void deleteNB(int num) {

		getCon();

		try {
			// 쿼리준비
			String sql = "delete from NB where num=?";
			// 쿼리실행할객체 선언
			pstmt = con.prepareStatement(sql);
			// 쿼리 실행전 ? 값대입
			pstmt.setInt(1, num);
			// 쿼리실행
			pstmt.executeUpdate();
			// 자원반납
			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	// #7. 답글달기: replyNB
	// ✅ [변경] Oracle 문법 + NUM 포함 insert + sysdate 사용
	public void replyNB(String writer, String subject, String content, int ref, int re_step, int re_level) {

		getCon();

		try {
			// 1️⃣ 같은 그룹(ref)의 기존 답글 step 밀기
			String stepSql = "update NB set re_step = re_step + 1 where ref=? and re_step>?";
			pstmt = con.prepareStatement(stepSql);
			pstmt.setInt(1, ref);
			pstmt.setInt(2, re_step);
			pstmt.executeUpdate();

			// 2️⃣ 새 글 번호 얻기 (오라클 시퀀스)
			int num = 0;
			String seqSql = "select NB_seq.nextval from dual";
			pstmt = con.prepareStatement(seqSql);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				num = rs.getInt(1);
			}

			// 3️⃣ 답글 insert (테이블 컬럼 순서에 맞춰 values로 넣기)
			// NUM, writer, SUBJECT, reg_date, REF, RE_STEP, RE_LEVEL, READCOUNT, CONTENT
			String sql = "insert into NB values(?,?,?,sysdate,?,?,?,0,?)";

			pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, num);
			pstmt.setString(2, writer);
			pstmt.setString(3, subject);
			pstmt.setInt(4, ref);
			pstmt.setInt(5, re_step + 1);
			pstmt.setInt(6, re_level + 1);
			pstmt.setString(7, content);

			int result = pstmt.executeUpdate();
			System.out.println("🔥 reply insert result = " + result);

			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	// ✅ 특정 ref(원글 그룹)의 글+답글 전체 가져오기
	public Vector<NBDTO> getThreadByRef(int ref) {

		getCon();
		Vector<NBDTO> v = new Vector<NBDTO>();

		try {
			String sql = "select * from NB where ref=? order by re_step asc";
			pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, ref);

			rs = pstmt.executeQuery();

			while (rs.next()) {
				NBDTO bean = new NBDTO();
				bean.setNum(rs.getInt(1));
				bean.setWriter(rs.getString(2));
				bean.setSubject(rs.getString(3));
				bean.setReg_date(rs.getDate(4).toString());
				bean.setRef(rs.getInt(5));
				bean.setRe_step(rs.getInt(6));
				bean.setRe_level(rs.getInt(7));
				bean.setReadcount(rs.getInt(8));
				bean.setContent(rs.getString(9));
				v.add(bean);
			}

			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return v;
	}

}
