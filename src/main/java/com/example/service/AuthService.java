package com.example.service;

import com.example.model.LoginRequest;
import com.example.model.UserInfo;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class AuthService {
    
    // Простое хранилище пользователей
    private final Map<String, UserInfo> users = new HashMap<>();
    
    // Хранилище сессий (sessionId -> userId)
    private final Map<String, String> sessions = new HashMap<>();
    
    // Фиксированные учётные данные для тестирования
    private final Map<String, String> validCredentials = new HashMap<>();
    
    public AuthService() {
        // Инициализируем тестовых пользователей
        validCredentials.put("testuser:testpass", "user1");
        validCredentials.put("admin:admin123", "user2");
        validCredentials.put("demo:demo", "user3");
        
        // Инициализируем информацию о пользователях
        users.put("user1", new UserInfo(
            "user1",
            "Иван Петров",
            "ivan@example.com",
            "active",
            "user"
        ));
        
        users.put("user2", new UserInfo(
            "user2",
            "Александр Иванов",
            "admin@example.com",
            "active",
            "admin"
        ));
        
        users.put("user3", new UserInfo(
            "user3",
            "Демо Пользователь",
            "demo@example.com",
            "active",
            "user"
        ));
    }
    
    /**
     * Вход пользователя в систему
     * @param request данные для входа (login и passkey)
     * @return sessionId если вход успешен, null если ошибка
     */
    public String login(LoginRequest request) {
        String key = request.getLogin() + ":" + request.getPasskey();
        
        if (validCredentials.containsKey(key)) {
            String userId = validCredentials.get(key);
            // Генерируем уникальный ID сессии
            String sessionId = "sess_" + UUID.randomUUID().toString();
            sessions.put(sessionId, userId);
            return sessionId;
        }
        
        return null;
    }
    
    /**
     * Получить информацию о пользователе по ID сессии
     * @param sessionId ID сессии
     * @return информация о пользователе или null если сессия недействительна
     */
    public UserInfo getUserInfo(String sessionId) {
        String userId = sessions.get(sessionId);
        
        if (userId != null) {
            return users.get(userId);
        }
        
        return null;
    }
    
    /**
     * Проверить валидность сессии
     * @param sessionId ID сессии
     * @return true если сессия существует
     */
    public boolean isValidSession(String sessionId) {
        return sessions.containsKey(sessionId);
    }
}