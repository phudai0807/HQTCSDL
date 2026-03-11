package com.network.management.exception;

import com.network.management.dto.SqlQueryResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.sql.SQLException;
import java.util.Collections;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(InvalidSqlException.class)
    public ResponseEntity<SqlQueryResponse> handleInvalidSql(InvalidSqlException ex) {
        SqlQueryResponse response = SqlQueryResponse.builder()
                .success(false)
                .message("❌ LỖI: " + ex.getMessage())
                .columns(Collections.emptyList())
                .data(Collections.emptyList())
                .rowCount(0)
                .build();
        return ResponseEntity.badRequest().body(response);
    }

    @ExceptionHandler(SQLException.class)
    public ResponseEntity<SqlQueryResponse> handleSQLException(SQLException ex) {
        SqlQueryResponse response = SqlQueryResponse.builder()
                .success(false)
                .message("❌ LỖI DATABASE: " + ex.getMessage())
                .columns(Collections.emptyList())
                .data(Collections.emptyList())
                .rowCount(0)
                .build();
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<SqlQueryResponse> handleGenericException(Exception ex) {
        SqlQueryResponse response = SqlQueryResponse.builder()
                .success(false)
                .message("❌ LỖI HỆ THỐNG: " + ex.getMessage())
                .columns(Collections.emptyList())
                .data(Collections.emptyList())
                .rowCount(0)
                .build();
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
    }
}
