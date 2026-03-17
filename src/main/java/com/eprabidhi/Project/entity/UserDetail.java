package com.eprabidhi.Project.entity;

import java.io.Serializable;
import jakarta.persistence.*;

@Entity
@Table(name = "user_detail_tbl")
public class UserDetail implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_id")
    private int id;

    @Column(name = "first_name")
    private String firstName;

    @Column(name = "last_name")
    private String lastName;

    @Column(name = "full_address")
    private String address;

    @Column(name = "email", unique = true)
    private String email;

    @Column(name = "phone_no", unique = true)
    private String phone;

    // KEEPING YOUR ACTIVE FIELD (NO REMOVAL)
    @Column(name = "active")
    private String active = "N";   // default N until verified

    @Column(unique = true)
    private String username;

    private String password;

    @Transient
    private String cpassword;

    // -------- EMAIL VERIFICATION FIELDS --------

    @Column(name = "enabled", nullable = false)
    private boolean enabled = false;

    @Column(name = "verification_token", unique = true)
    private String verificationToken;

    // -------- CONSTRUCTORS --------

    public UserDetail() {
    }

    public UserDetail(int id, String firstName, String lastName, String address,
                      String email, String phone, String active,
                      String username, String password, String cpassword,
                      boolean enabled, String verificationToken) {
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
        this.address = address;
        this.email = email;
        this.phone = phone;
        this.active = active;
        this.username = username;
        this.password = password;
        this.cpassword = cpassword;
        this.enabled = enabled;
        this.verificationToken = verificationToken;
    }

    public UserDetail(int id, String firstName, String lastName, String address,
                      String email, String phone, String active,
                      String username, String password, String cpassword) {
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
        this.address = address;
        this.email = email;
        this.phone = phone;
        this.active = active;
        this.username = username;
        this.password = password;
        this.cpassword = cpassword;
    }

    // -------- GETTERS & SETTERS --------

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }


    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }


    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }


    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }


    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }


    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }


    public String getActive() {
        return active;
    }

    public void setActive(String active) {
        this.active = active;
    }


    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }


    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }


    public String getCpassword() {
        return cpassword;
    }

    public void setCpassword(String cpassword) {
        this.cpassword = cpassword;
    }


    public boolean isEnabled() {
        return enabled;
    }

    public void setEnabled(boolean enabled) {
        this.enabled = enabled;
    }


    public String getVerificationToken() {
        return verificationToken;
    }

    public void setVerificationToken(String verificationToken) {
        this.verificationToken = verificationToken;
    }
}