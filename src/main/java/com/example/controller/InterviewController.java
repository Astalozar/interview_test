package com.example.controller;

import com.example.model.LoginRequest;
import com.example.model.LoginResponse;
import com.example.model.UserInfo;
import com.example.service.AuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/interview")
@Tag(name = "Interview API", description = "API для аутентификации и получения информации о пользователе")
public class InterviewController {
    
    @Autowired
    private AuthService authService;
    
    @PostMapping("/login")
    @Operation(summary = "Вход в систему", 
               description = "Аутентифицирует пользователя и возвращает ID сессии")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Успешный вход",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = LoginResponse.class))),
        @ApiResponse(responseCode = "401", description = "Неверные учётные данные"),
        @ApiResponse(responseCode = "400", description = "Неверный формат запроса")
    })
    public ResponseEntity<?> login(@RequestBody LoginRequest request) {
        if (request.getLogin() == null || request.getLogin().isEmpty() ||
            request.getPasskey() == null || request.getPasskey().isEmpty()) {
            return ResponseEntity.badRequest()
                .body(new ErrorResponse("Логин и пароль обязательны"));
        }
        
        String sessionId = authService.login(request);
        
        if (sessionId != null) {
            return ResponseEntity.ok(new LoginResponse(sessionId, "success"));
        } else {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                .body(new ErrorResponse("Неверный логин или пароль"));
        }
    }
    
    @GetMapping("/getInfo")
    @Operation(summary = "Получить информацию о пользователе",
               description = "Возвращает JSON с информацией о пользователе по ID сессии")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Информация получена успешно",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = UserInfo.class))),
        @ApiResponse(responseCode = "401", description = "Неверный или истекший ID сессии"),
        @ApiResponse(responseCode = "400", description = "ID сессии не предоставлен")
    })
    public ResponseEntity<?> getInfo(
            @Parameter(description = "ID сессии", required = true, example = "sess_abc123")
            @RequestParam String sessionId) {
        
        if (sessionId == null || sessionId.isEmpty()) {
            return ResponseEntity.badRequest()
                .body(new ErrorResponse("sessionId обязателен"));
        }
        
        UserInfo userInfo = authService.getUserInfo(sessionId);
        
        if (userInfo != null) {
            return ResponseEntity.ok(userInfo);
        } else {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                .body(new ErrorResponse("Неверный или истекший sessionId"));
        }
    }
    
    @GetMapping("/health")
    @Operation(summary = "Проверка здоровья сервера",
               description = "Возвращает статус сервера")
    public ResponseEntity<String> health() {
        return ResponseEntity.ok("API is running");
    }
    
    // Вспомогательный класс для ошибок
    static class ErrorResponse {
        public String error;
        public long timestamp;
        
        public ErrorResponse(String error) {
            this.error = error;
            this.timestamp = System.currentTimeMillis();
        }
    }
}