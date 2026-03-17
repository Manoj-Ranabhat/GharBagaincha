package com.eprabidhi.Project.util;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.util.Base64;

public class EsewaUtil {

	public static String generateSignature(String totalAmount, String transactionUuid, String productCode, String secretKey) throws Exception {
	    String message = totalAmount + transactionUuid + productCode;

	    Mac sha256_HMAC = Mac.getInstance("HmacSHA256");
	    SecretKeySpec secret_key = new SecretKeySpec(secretKey.getBytes("UTF-8"), "HmacSHA256");
	    sha256_HMAC.init(secret_key);

	    byte[] hashBytes = sha256_HMAC.doFinal(message.getBytes("UTF-8"));
	    return Base64.getEncoder().encodeToString(hashBytes);
	}
    }
