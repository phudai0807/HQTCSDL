package com.network.management.controller;

import com.network.management.dto.SqlQueryRequest;
import com.network.management.dto.SqlQueryResponse;
import com.network.management.service.SqlQueryService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@WebMvcTest(SqlQueryController.class)
class SqlQueryControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockBean
    private SqlQueryService sqlQueryService;

    @Test
    void testHealthCheck() throws Exception {
        mockMvc.perform(get("/sql/health"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("UP"))
                .andExpect(jsonPath("$.service").value("SQL Query Service"));
    }

    @Test
    void testExecuteQuery_Success() throws Exception {
        // Prepare mock response
        Map<String, Object> row1 = new HashMap<>();
        row1.put("device_type_id", 1);
        row1.put("type_name", "Router");

        SqlQueryResponse mockResponse = SqlQueryResponse.builder()
                .success(true)
                .message("✅ Truy vấn thành công!")
                .columns(Arrays.asList("device_type_id", "type_name"))
                .data(Arrays.asList(row1))
                .rowCount(1)
                .executionTimeMs(10)
                .build();

        when(sqlQueryService.executeQuery(anyString())).thenReturn(mockResponse);

        // Execute request
        mockMvc.perform(post("/sql/execute")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"query\": \"SELECT * FROM DEVICE_TYPE\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.rowCount").value(1));
    }

    @Test
    void testExecuteQuery_EmptyQuery() throws Exception {
        mockMvc.perform(post("/sql/execute")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"query\": \"\"}"))
                .andExpect(status().isBadRequest());
    }
}
