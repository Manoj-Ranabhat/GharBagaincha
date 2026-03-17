package com.eprabidhi.Project.service;

import java.io.File;
import java.nio.file.Paths;

import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

@Service
public class UploadServiceImpl implements UploadService {

    private final String UPLOAD_DIR = "C:/workspace-spring/Project/uploads/";

    @Override
    public boolean uploadProductImage(MultipartFile image) {
        if (image == null || image.isEmpty()) {
            System.out.println("No file selected");
            return false;
        }

        try {
            // Final folder: uploads/product_image/
            File uploadDir = new File(UPLOAD_DIR + "product_image/");
            if (!uploadDir.exists()) uploadDir.mkdirs();

            // Clean filename
            String filename = Paths.get(image.getOriginalFilename())
                    .getFileName()
                    .toString();

            // Full path to save file
            File uploadFile = new File(uploadDir, filename);

            // Actually save the file
            image.transferTo(uploadFile);

            System.out.println("Upload Success: " + uploadFile.getAbsolutePath());
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean uploadUserImage(MultipartFile image) {
        return false;
    }
}
