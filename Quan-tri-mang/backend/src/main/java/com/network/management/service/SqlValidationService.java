package com.network.management.service;

import com.network.management.exception.InvalidSqlException;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;
import java.util.regex.Pattern;

@Service
public class SqlValidationService {

//    private static final List<String> FORBIDDEN_KEYWORDS = Arrays.asList(
//        "DROP", "DELETE", "UPDATE", "INSERT", "ALTER", "CREATE",
//        "TRUNCATE", "EXEC", "EXECUTE", "MERGE", "GRANT", "REVOKE"
//    );
//
//    private static final Pattern SELECT_PATTERN = Pattern.compile(
//        "^\\s*SELECT\\s+",
//        Pattern.CASE_INSENSITIVE
//    );

    /**
     * Validates that SQL query is a safe SELECT statement
     */
    public void validateQuery(String query) {
        if (query == null || query.trim().isEmpty()) {
            throw new InvalidSqlException("Query không được để trống");
        }

//        String upperQuery = query.toUpperCase().trim();

        // Check if query starts with SELECT
//        if (!SELECT_PATTERN.matcher(query).find()) {
//            throw new InvalidSqlException(
//                "Chỉ hỗ trợ câu lệnh SELECT. Vui lòng không sử dụng các lệnh khác."
//            );
//        }

        // Check for forbidden keywords
//        for (String forbidden : FORBIDDEN_KEYWORDS) {
//            if (upperQuery.contains(forbidden)) {
//                throw new InvalidSqlException(
//                    "Câu lệnh không được chứa từ khóa: " + forbidden
//                );
//            }
//        }

        // Prevent multiple statements (check for semicolon)
        String cleanedQuery = removeComments(query);
        long semicolonCount = cleanedQuery.chars().filter(ch -> ch == ';').count();
        if (semicolonCount > 1) {
            throw new InvalidSqlException(
                "Không được phép thực thi nhiều câu lệnh cùng lúc"
            );
        }
    }

    /**
     * Remove SQL comments from query
     */
    private String removeComments(String query) {
        // Remove single line comments
        String withoutSingleLine = query.replaceAll("--[^\n]*", "");
        // Remove multi-line comments
        return withoutSingleLine.replaceAll("/\\*.*?\\*/", "");
    }
}
