package com.github.yehortpk.dashboard.models.response;


import lombok.RequiredArgsConstructor;

import java.time.LocalDateTime;

public record APIResponse(int code, String error, LocalDateTime datetime){
    public APIResponse(int code, String error) {
        this(code, error, LocalDateTime.now());
    }
}