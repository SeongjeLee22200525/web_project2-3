<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.webservice.webproject22.dao.BoardDAO" %>
<%@ page import="com.webservice.webproject22.vo.BoardVO" %>

<%
  request.setCharacterEncoding("UTF-8");
  int id = Integer.parseInt(request.getParameter("id"));

  BoardVO paramVo = new BoardVO();
  paramVo.setId(id);

  BoardDAO dao = new BoardDAO();
  BoardVO vo = dao.selectBoard(paramVo);
%>

<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>게시글 수정</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container mt-5">
<h2 class="mb-4">✏ 게시글 수정</h2>

<form method="post" action="edit_ok.jsp" enctype="multipart/form-data">

  <input type="hidden" name="id" value="<%= vo.getId() %>">
  <input type="hidden" name="oldFilename" value="<%= vo.getFilename() %>">

  <!-- 제목 -->
  <div class="form-floating mb-3">
    <input type="text" name="title" id="title" class="form-control" value="<%= vo.getTitle() %>" required>
    <label for="title">제목</label>
  </div>

  <!-- 작성자 -->
  <div class="form-floating mb-3">
    <input type="text" name="writer" id="writer" class="form-control" value="<%= vo.getWriter() %>" required>
    <label for="writer">작성자</label>
  </div>

  <!-- 카테고리 -->
  <div class="form-floating mb-3">
    <select class="form-select" name="category" id="category">
      <option value="notice" <%= "notice".equals(vo.getCategory()) ? "selected" : "" %>>공지</option>
      <option value="free" <%= "free".equals(vo.getCategory()) ? "selected" : "" %>>자유</option>
      <option value="qna" <%= "qna".equals(vo.getCategory()) ? "selected" : "" %>>질문</option>
    </select>
    <label for="category">카테고리</label>
  </div>

  <!-- 내용 -->
  <div class="form-floating mb-4">
        <textarea name="content" id="content" class="form-control"
                  style="height: 200px;" required><%= vo.getContent() %></textarea>
    <label for="content">내용</label>
  </div>

  <!-- 기존 파일 -->
  <%
    if (vo.getFilename() != null && !vo.getFilename().isEmpty()) {
  %>
  <p>📎 현재 파일: <strong><%= vo.getFilename() %></strong></p>
  <%
    }
  %>

  <!-- 새 파일 업로드 -->
  <div class="mb-4">
    <label for="filename" class="form-label">새 파일 업로드 (선택)</label>
    <input type="file" class="form-control" id="filename" name="filename">
  </div>

  <!-- 버튼 -->
  <div class="d-flex gap-2">
    <button type="submit" class="btn btn-primary">수정 완료</button>
    <a href="view.jsp?id=<%= vo.getId() %>" class="btn btn-secondary">취소</a>
  </div>

</form>
</body>
</html>
