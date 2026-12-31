<?php
/**
 * Rabbaninen Islamic University — Free Upload Handler
 * Stores all dynamically uploaded images, CVs, and documents on Hostinger storage.
 * Bypasses Supabase storage bandwidth (Egress) limits completely free.
 */

// Enable CORS so local development on localhost can upload files
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With");

// Handle preflight OPTIONS request
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit(0);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Check if file was sent
    if (!isset($_FILES['file']) || $_FILES['file']['error'] !== UPLOAD_ERR_OK) {
        http_response_code(400);
        echo json_encode([
            "success" => false, 
            "error" => "No file uploaded or file upload error occurred."
        ]);
        exit;
    }

    $file = $_FILES['file'];
    
    // Check file size (max 100MB to allow heavy documents/videos if needed)
    $max_size = 100 * 1024 * 1024; // 100MB
    if ($file['size'] > $max_size) {
        http_response_code(400);
        echo json_encode([
            "success" => false, 
            "error" => "File size exceeds the 100MB limit."
        ]);
        exit;
    }

    // Allowed extensions
    $allowed_extensions = ['jpg', 'jpeg', 'png', 'gif', 'webp', 'pdf', 'doc', 'docx', 'xls', 'xlsx', 'txt', 'mp4', 'webm', 'mov', 'avi'];
    $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
    
    if (!in_array($ext, $allowed_extensions)) {
        http_response_code(400);
        echo json_encode([
            "success" => false, 
            "error" => "Invalid file format. Allowed: Images (jpg, png, webp, gif), Documents (pdf, doc, xlsx, txt) and Videos (mp4, webm, mov, avi)."
        ]);
        exit;
    }

    // Create uploads directory if it does not exist
    $upload_dir = 'uploads/';
    if (!is_dir($upload_dir)) {
        mkdir($upload_dir, 0755, true);
    }

    // Generate unique name to prevent overwriting
    $unique_name = time() . '_' . bin2hex(random_bytes(8)) . '.' . $ext;
    $target_file = $upload_dir . $unique_name;

    // Save file
    if (move_uploaded_file($file['tmp_name'], $target_file)) {
        // Build absolute URL
        $protocol = isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on' ? 'https' : 'http';
        $host = $_SERVER['HTTP_HOST'];
        
        // Handle local testing fallback URL
        if ($host === 'localhost' || $host === '127.0.0.1') {
            $url = 'https://riu-university.org/' . $target_file;
        } else {
            $url = $protocol . '://' . $host . '/' . $target_file;
        }

        echo json_encode([
            "success" => true,
            "url" => $url
        ]);
    } else {
        http_response_code(500);
        echo json_encode([
            "success" => false, 
            "error" => "Failed to save file on the server. Please check directory permissions."
        ]);
    }
} else {
    http_response_code(405);
    echo json_encode([
        "success" => false, 
        "error" => "Method not allowed. Use POST."
    ]);
}
