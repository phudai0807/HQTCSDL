package com.network.management.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SqlQueryRequest {

    @NotBlank(message = "SQL query cannot be empty")
    private String query;
}
