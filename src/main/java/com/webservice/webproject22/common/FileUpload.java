package com.webservice.webproject22.common;

import com.oreilly.servlet.MultipartRequest;
import com.oreilly.servlet.multipart.DefaultFileRenamePolicy;

import javax.servlet.http.HttpServletRequest;
import java.io.File;

public class FileUpload {

    // MultipartRequest 반환 (핵심)
    public MultipartRequest upload(HttpServletRequest request) {
        int sizeLimit = 15 * 1024 * 1024;
        String realPath = request.getServletContext().getRealPath("/upload");

        File dir = new File(realPath);
        if (!dir.exists()) dir.mkdirs();

        MultipartRequest multi = null;

        try {
            multi = new MultipartRequest(
                    request,
                    realPath,
                    sizeLimit,
                    "UTF-8",
                    new DefaultFileRenamePolicy()
            );
        } catch (Exception e) {
            System.out.println("업로드 오류: " + e.getMessage());
        }

        return multi;
    }
}
