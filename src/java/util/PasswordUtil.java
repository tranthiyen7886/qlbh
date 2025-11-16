/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package util;

import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Base64;

/**
 *
 * @author Admin
 */
public class PasswordUtil {

    private static final int SALT_LEN = 16;
    private static final int ITERATIONS = 10000;//Số lần lặp
    //tạo salt

    public static byte[] generateSalt() {
        byte[] salt = new byte[SALT_LEN];
        //Tạo đối tượng sinh số ngẫu nhiên an toàn
        SecureRandom secureRandom = new SecureRandom();
        //Sinh dữ liệu ngẫu nhiên và ghi vào mảng salt
        secureRandom.nextBytes(salt);
        return salt;
    }

    //Hash sử dụng SHA-256
    private static byte[] doHash(byte[] input) throws NoSuchAlgorithmException {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        return md.digest(input);
    }

    //Hash password + salt và vòng lặp
    public static String hashPassword(String password, byte[] salt, int iterations) throws Exception {
        //Chuyển pass thành mảng byte
        byte[] passByte = password.getBytes("UTF-8");
        //Gộp salt + password thành 1 mảng
        byte[] combined = new byte[salt.length + passByte.length];
        System.arraycopy(salt, 0, combined, 0, salt.length);
        System.arraycopy(passByte, 0, combined, salt.length, passByte.length);
        //Hash lần đầu
        byte[] hashed = doHash(combined);
        //Lặp lại
        for (int i = 0; i < iterations; i++) {
            hashed = doHash(hashed);
        }
        //Trả về chuỗi Base64
        return Base64.getEncoder().encodeToString(hashed);
    }

    // Tạo chuỗi lưu dạng iterations:saltBase64:hashBase64
    public static String storedPassword(String password) throws Exception {
        byte[] salt = generateSalt();
        String hashPassB64 = hashPassword(password, salt, ITERATIONS);
        String saltB64 = Base64.getEncoder().encodeToString(salt);
        return ITERATIONS + ":" + saltB64 + ":" + hashPassB64;
    }
    // So sánh constant-time (thời gian thực) 2 mảng byte
    public static boolean bytesEqual(byte[] a, byte[] b){
        if(a==null || b==null) return false;
        int diff = a.length ^ b.length;//Phép XOR
        int len = Math.min(a.length, b.length);
        for(int i =0; i<len; i++){
            diff |= a[i] ^ b[i];
        }
        return diff ==0;
    }
}
