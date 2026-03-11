package com.network.management.service;

import com.network.management.dto.SqlQueryResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.sql.ResultSetMetaData;
import java.util.*;

@Service
@RequiredArgsConstructor
@Slf4j
public class SqlQueryService {

    private final JdbcTemplate jdbcTemplate;
    private final SqlValidationService validationService;

    /**
     * Execute SELECT query and return results as JSON
     */
    public SqlQueryResponse executeQuery(String query) {
        long startTime = System.currentTimeMillis();

        try {
            // Validate query first
            validationService.validateQuery(query);

            log.info("Executing query: {}", query);

            // Execute query and map results
            List<Map<String, Object>> results = jdbcTemplate.query(query, (rs, rowNum) -> {
                Map<String, Object> row = new LinkedHashMap<>();
                ResultSetMetaData metaData = rs.getMetaData();
                int columnCount = metaData.getColumnCount();

                for (int i = 1; i <= columnCount; i++) {
                    String columnName = metaData.getColumnLabel(i);
                    Object value = rs.getObject(i);
                    row.put(columnName, value);
                }

                return row;
            });

            // Extract column names
            List<String> columns = new ArrayList<>();
            if (!results.isEmpty()) {
                columns = new ArrayList<>(results.get(0).keySet());
            }

            long executionTime = System.currentTimeMillis() - startTime;

            log.info("Query executed successfully. Rows returned: {}, Time: {}ms",
                     results.size(), executionTime);

            return SqlQueryResponse.builder()
                    .success(true)
                    .message("✅ Truy vấn thành công!")
                    .columns(columns)
                    .data(results)
                    .rowCount(results.size())
                    .executionTimeMs(executionTime)
                    .build();

        } catch (Exception e) {
            log.error("Error executing query: {}", e.getMessage(), e);
            throw e;
        }
    }
}
