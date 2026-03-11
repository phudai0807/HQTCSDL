package com.network.management.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.Map;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SqlQueryResponse {

    private boolean success;
    private String message;
    private List<String> columns;
    private List<Map<String, Object>> data;
    private int rowCount;
    private long executionTimeMs;
}
