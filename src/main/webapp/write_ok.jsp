<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.webservice.webproject22.dao.BoardDAO" %>
<%@ page import="com.webservice.webproject22.vo.BoardVO" %>
<%@ page import="com.webservice.webproject22.common.FileUpload" %>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>

<%
    // 1. multipart/form-data 업로드 처리
    FileUpload uploader = new FileUpload();
    MultipartRequest multi = uploader.upload(request);

    // 2. 모든 파라미터는 multi.getParameter 로 받아야 함
    String title = multi.getParameter("title");
    String writer = multi.getParameter("writer");
    String category = multi.getParameter("category");
    String content = multi.getParameter("content");

    // 3. 업로드된 파일명
    String filename = multi.getFilesystemName("filename");

    // 4. BoardVO 생성
    BoardVO vo = new BoardVO();
    vo.setTitle(title);
    vo.setWriter(writer);
    vo.setCategory(category);
    vo.setContent(content);
    vo.setFilename(filename);

    // 5. DB 저장
    BoardDAO dao = new BoardDAO();
    int result = dao.insertBoard(vo);

    if (result > 0) {
        response.sendRedirect("list.jsp");
    } else {
%>
<script>alert("글 작성 실패"); history.back();</script>
<%
    }
%>
