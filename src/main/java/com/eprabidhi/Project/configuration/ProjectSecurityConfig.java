package com.eprabidhi.Project.configuration;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

import com.eprabidhi.Project.service.UserDetailServiceImpl;

@Configuration
public class ProjectSecurityConfig {

    private final UserDetailServiceImpl userDetailService;

    public ProjectSecurityConfig(UserDetailServiceImpl userDetailService) {
        this.userDetailService = userDetailService;
    }

    @Bean
    public DaoAuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider provider = new DaoAuthenticationProvider();
        provider.setUserDetailsService(userDetailService);
        provider.setPasswordEncoder(passwordEncoder());
        return provider;
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {

        http
            .csrf(csrf -> csrf.disable())
            .authenticationProvider(authenticationProvider())
            .authorizeHttpRequests(auth -> auth
                // Public URLs
                .requestMatchers("/", "/index", "/home", "/contact").permitAll()
                .requestMatchers("/user/register", "/user/verify", "/user/login").permitAll()

                // eSewa callbacks should be public
                .requestMatchers("/user/payment/success", "/user/payment/failure").permitAll()

                // All other /user/** and /admin/** require authentication
                .requestMatchers("/user/**").authenticated()
                .requestMatchers("/admin/**").authenticated()

                .anyRequest().permitAll()
            )
            .formLogin(form -> form
                .loginPage("/user/login")      // GET login page
                .loginProcessingUrl("/login")  // POST login form
                .defaultSuccessUrl("/user/home", true)
                .permitAll()
            )
            .logout(logout -> logout
                .logoutUrl("/logout")
                .logoutSuccessUrl("/")
                .permitAll()
            );

        return http.build();
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}