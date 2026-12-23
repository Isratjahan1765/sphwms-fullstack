package com.sphwms.auth.internal.service;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Date;

/**
 * Creates and validates the JSON Web Tokens (JWT) used to authenticate users.
 * <p>
 * A token stores the username and the role (ADMIN, WAREHOUSE_MANAGER or DRIVER)
 * and is signed with the secret defined in {@code app.jwt.secret}.
 *
 * @author SPHWMS Team
 * @since 1.0
 */
@Service
public class JwtService {
    private final SecretKey key;
    private final long expirationMs;

    /**
     * Builds the service from the application properties.
     *
     * @param secret       signing secret, at least 32 characters long
     * @param expirationMs token lifetime in milliseconds
     */
    public JwtService(@Value("${app.jwt.secret}") String secret,
                      @Value("${app.jwt.expiration-ms}") long expirationMs) {
        this.key = Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));
        this.expirationMs = expirationMs;
    }

    /**
     * Generates a signed token for a user who has logged in successfully.
     *
     * @param username the login name of the user
     * @param role     the role of the user, for example {@code "ADMIN"}
     * @return the signed JWT as a compact string
     */
    public String generate(String username, String role) {
        Date now = new Date();
        return Jwts.builder()
                .subject(username)
                .claim("role", role)
                .issuedAt(now)
                .expiration(new Date(now.getTime() + expirationMs))
                .signWith(key)
                .compact();
    }

    /**
     * Validates a token and returns the data stored inside it.
     *
     * @param token the JWT taken from the {@code Authorization} header
     * @return the claims (username, role and expiry) of the token
     * @throws io.jsonwebtoken.JwtException if the token is invalid or expired
     */
    public Claims parse(String token) {
        return Jwts.parser().verifyWith(key).build().parseSignedClaims(token).getPayload();
    }
}
