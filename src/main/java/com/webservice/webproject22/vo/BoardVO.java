package com.webservice.webproject22.vo;

public class BoardVO {
    private int id;
    private String title;
    private String writer;
    private String category;
    private String content;
    private String regdate;
    private int cnt;
    private String filename;

    // 기본 생성자 (JSP/DAO에서 필수)
    public BoardVO() {}

    // 전체 필드 생성자
    public BoardVO(int id, String title, String writer, String category,
                   String content, String regdate, int cnt, String filename) {
        this.id = id;
        this.title = title;
        this.writer = writer;
        this.category = category;
        this.content = content;
        this.regdate = regdate;
        this.cnt = cnt;
        this.filename = filename; // ★ 업로드된 파일명 그대로 저장해야 함
    }

    // Getter/Setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getWriter() { return writer; }
    public void setWriter(String writer) { this.writer = writer; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public String getRegdate() { return regdate; }
    public void setRegdate(String regdate) { this.regdate = regdate; }

    public int getCnt() { return cnt; }
    public void setCnt(int cnt) { this.cnt = cnt; }

    public String getFilename() { return filename; }
    public void setFilename(String filename) { this.filename = filename; }
}
