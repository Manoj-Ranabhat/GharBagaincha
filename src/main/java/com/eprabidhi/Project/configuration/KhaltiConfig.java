package com.eprabidhi.Project.configuration;

import org.springframework.context.annotation.Configuration;

@Configuration
public class KhaltiConfig {

    // Your API keys (same for sandbox and live)
    public static final String PUBLIC_KEY = "306cdc134f0049cf90349cb360e7bc04"; // public key
    public static final String SECRET_KEY = "a87c18a8a7454cee81c11b3b482a9691"; // secret key

    // Khalti URLs
    public static final String INITIATE_URL = "https://a.khalti.com/api/v2/epayment/initiate/";
    public static final String VERIFY_URL = "https://khalti.com/api/v2/payment/verify/";

    // Toggle sandbox mode
    public static final boolean IS_SANDBOX = true; // true = sandbox/test mode, false = live mode
}
