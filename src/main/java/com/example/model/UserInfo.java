package com.example.model;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Информация о пользователе")
public class UserInfo {
    @Schema(description = "ID пользователя", example = "user123")
    private String id;
    
    @Schema(description = "Имя пользователя", example = "Иван Петров")
    private String name;
    
    @Schema(description = "Email", example = "ivan@example.com")
    private String email;
    
    @Schema(description = "Статус пользователя", example = "active")
    private String status;
    
    @Schema(description = "Роль", example = "user")
    private String role;
}