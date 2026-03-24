package com.network.management.controller;

import com.network.management.dto.SqlQueryRequest;
import com.network.management.dto.SqlQueryResponse;
import com.network.management.service.SqlQueryService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/sql")
@RequiredArgsConstructor
@Slf4j
@CrossOrigin(origins = "*")
public class SqlQueryController {

    private final SqlQueryService sqlQueryService;

    /**
     * Endpoint to execute SQL SELECT queries
     * POST /api/sql/execute
     */
    @PostMapping("/execute")
    public ResponseEntity<SqlQueryResponse> executeQuery(
            @Valid @RequestBody SqlQueryRequest request) {

        log.info("Received SQL query request");
        SqlQueryResponse response = sqlQueryService.executeDynamicQuery(request.getQuery());
        return ResponseEntity.ok(response);
    }

    /**
     * Health check endpoint
     * GET /api/sql/health
     */
    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> healthCheck() {
        Map<String, String> status = new HashMap<>();
        status.put("status", "UP");
        status.put("service", "SQL Query Service");
        status.put("timestamp", new java.util.Date().toString());
        return ResponseEntity.ok(status);
    }
}
