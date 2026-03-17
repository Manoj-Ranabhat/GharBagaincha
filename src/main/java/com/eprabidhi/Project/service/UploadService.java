package com.eprabidhi.Project.service;

import org.springframework.web.multipart.MultipartFile;

public interface UploadService {
    
    String UPLOAD_DIR = "C:/workspace-spring/Project/uploads";


    boolean uploadProductImage(MultipartFile image);
    boolean uploadUserImage(MultipartFile image);
}
