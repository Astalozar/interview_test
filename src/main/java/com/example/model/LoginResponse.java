package com.example.model;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Ответ при успешном входе")
public class LoginResponse {
    @Schema(description = "Номер сессии", example = "sess_abc123def456")
    private String sessionId;
    
    @Schema(description = "Статус операции", example = "success")
    private String status;
}