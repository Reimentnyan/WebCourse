package vn.iotstar.webcourse.util;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import jakarta.servlet.http.Part;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Map;

public class CloudinaryUtil {
    private static final Cloudinary CLOUDINARY = new Cloudinary(ObjectUtils.asMap(
            "cloud_name", "YOUR_CLOUD_NAME",
            "api_key", "YOUR_API_KEY",
            "api_secret", "YOUR_API_SECRET",
            "secure", true
    ));

    public static String uploadImage(Part filePart) throws IOException {
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        try (InputStream is = filePart.getInputStream()) {
            byte[] chunk = new byte[8192];
            int bytesRead;
            while ((bytesRead = is.read(chunk)) != -1) {
                buffer.write(chunk, 0, bytesRead);
            }
        }
        Map<?, ?> result = CLOUDINARY.uploader().upload(buffer.toByteArray(), ObjectUtils.asMap(
                "folder", "webcourse/avatars",
                "resource_type", "image"
        ));
        return result.get("secure_url").toString();
    }
}