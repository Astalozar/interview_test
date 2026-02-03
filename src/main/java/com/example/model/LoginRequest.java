package com.example.model;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Запрос на вход в систему")
public class LoginRequest {
    @Schema(description = "Логин пользователя", example = "testuser")
    private String login;
    
    @Schema(description = "Пароль пользователя", example = "testpass")
    private String passkey;
}