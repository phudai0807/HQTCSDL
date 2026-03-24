package com.network.management.service;

import com.network.management.dto.SqlQueryResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.sql.ResultSetMetaData;
import java.util.*;

@Service
@Slf4j
public class SqlQueryService {

    private final JdbcTemplate jdbcTemplate;

    public SqlQueryService(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public SqlQueryResponse executeDynamicQuery(String sql) {
        SqlQueryResponse response = new SqlQueryResponse();
        String upperSql = sql.trim().toUpperCase();

        try {
            if (upperSql.startsWith("SELECT")) {
                // Xử lý truy vấn lấy dữ liệu
                List<Map<String, Object>> result = jdbcTemplate.queryForList(sql);
                response.setData(result);
                response.setMessage("Truy vấn thành công.");
            } else if (upperSql.startsWith("UPDATE") || upperSql.startsWith("INSERT") || upperSql.startsWith("DELETE")) {
                // Xử lý truy vấn cập nhật/thêm/xóa dữ liệu
                int rowsAffected = jdbcTemplate.update(sql);
                response.setMessage("Thực thi thành công. Số dòng bị ảnh hưởng: " + rowsAffected);
                // Không có data trả về
                response.setData(null);
            } else {
                // Các lệnh DDL khác (CREATE, ALTER, DROP...)
                jdbcTemplate.execute(sql);
                response.setMessage("Câu lệnh đã được thực thi.");
            }
            response.setSuccess(true);
        } catch (Exception e) {
            response.setSuccess(false);
            response.setMessage("LỖI HỆ THỐNG: " + e.getMessage());
        }

        return response;
    }
}
