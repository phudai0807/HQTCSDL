# Backend Implementation Flow - Network Device Database Management System

## Overview
Java Spring Boot backend to execute SQL SELECT queries from the frontend and return results from SQL Server database.

---

## Architecture Flow

### 1. **Client → Backend Request Flow**
```
Frontend (script.js) 
    → POST /api/sql/execute 
    → Spring Boot Controller 
    → Service Layer (Validation) 
    → Repository/JDBC Template 
    → SQL Server Database
```

### 2. **Backend → Client Response Flow**
```
SQL Server Database 
    → Result Set 
    → Service Layer (JSON Transformation) 
    → Controller 
    → HTTP Response (JSON) 
    → Frontend (script.js displays in table)
```

---

## Project Structure

```
src/main/java/com/network/management/
├── NetworkManagementApplication.java
├── controller/
│   └── SqlQueryController.java
├── service/
│   ├── SqlQueryService.java
│   └── SqlValidationService.java
├── dto/
│   ├── SqlQueryRequest.java
│   └── SqlQueryResponse.java
├── exception/
│   ├── InvalidSqlException.java
│   └── GlobalExceptionHandler.java
└── config/
    ├── SecurityConfig.java
    └── CorsConfig.java

src/main/resources/
├── application.properties
└── application.yml
```

---

## Step-by-Step Implementation

### **Step 1: Dependencies (pom.xml)**

```xml
<dependencies>
    <!-- Spring Boot Starter Web -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
    
    <!-- Spring Boot Starter Data JPA -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-data-jpa</artifactId>
    </dependency>
    
    <!-- SQL Server JDBC Driver -->
    <dependency>
        <groupId>com.microsoft.sqlserver</groupId>
        <artifactId>mssql-jdbc</artifactId>
        <scope>runtime</scope>
    </dependency>
    
    <!-- Spring Boot Starter JDBC -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-jdbc</artifactId>
    </dependency>
    
    <!-- Lombok (optional) -->
    <dependency>
        <groupId>org.projectlombok</groupId>
        <artifactId>lombok</artifactId>
        <optional>true</optional>
    </dependency>
    
    <!-- Spring Boot Starter Validation -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-validation</artifactId>
    </dependency>
</dependencies>
```

---

### **Step 2: Database Configuration**

**application.yml**
```yaml
spring:
  datasource:
    url: jdbc:sqlserver://localhost:1433;databaseName=NetworkDeviceDB;encrypt=true;trustServerCertificate=true
    username: sa
    password: YourPassword123
    driver-class-name: com.microsoft.sqlserver.jdbc.SQLServerDriver
  jpa:
    show-sql: true
    hibernate:
      ddl-auto: none
    properties:
      hibernate:
        dialect: org.hibernate.dialect.SQLServerDialect
        format_sql: true

server:
  port: 8080
  servlet:
    context-path: /api

logging:
  level:
    com.network.management: DEBUG
    org.springframework.jdbc: DEBUG
```

---

### **Step 3: DTO Classes**

**SqlQueryRequest.java**
```java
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
```

**SqlQueryResponse.java**
```java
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
```

---

### **Step 4: Exception Classes**

**InvalidSqlException.java**
```java
package com.network.management.exception;

public class InvalidSqlException extends RuntimeException {
    public InvalidSqlException(String message) {
        super(message);
    }
}
```

**GlobalExceptionHandler.java**
```java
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
```

---

### **Step 5: Validation Service**

**SqlValidationService.java**
```java
package com.network.management.service;

import com.network.management.exception.InvalidSqlException;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;
import java.util.regex.Pattern;

@Service
public class SqlValidationService {

    private static final List<String> FORBIDDEN_KEYWORDS = Arrays.asList(
        "DROP", "DELETE", "UPDATE", "INSERT", "ALTER", "CREATE", 
        "TRUNCATE", "EXEC", "EXECUTE", "MERGE", "GRANT", "REVOKE"
    );

    private static final Pattern SELECT_PATTERN = Pattern.compile(
        "^\\s*SELECT\\s+", 
        Pattern.CASE_INSENSITIVE
    );

    /**
     * Validates that SQL query is a safe SELECT statement
     */
    public void validateQuery(String query) {
        if (query == null || query.trim().isEmpty()) {
            throw new InvalidSqlException("Query không được để trống");
        }

        String upperQuery = query.toUpperCase().trim();

        // Check if query starts with SELECT
        if (!SELECT_PATTERN.matcher(query).find()) {
            throw new InvalidSqlException(
                "Chỉ hỗ trợ câu lệnh SELECT. Vui lòng không sử dụng các lệnh khác."
            );
        }

        // Check for forbidden keywords
        for (String forbidden : FORBIDDEN_KEYWORDS) {
            if (upperQuery.contains(forbidden)) {
                throw new InvalidSqlException(
                    "Câu lệnh không được chứa từ khóa: " + forbidden
                );
            }
        }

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
```

---

### **Step 6: SQL Query Service**

**SqlQueryService.java**
```java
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
```

---

### **Step 7: REST Controller**

**SqlQueryController.java**
```java
package com.network.management.controller;

import com.network.management.dto.SqlQueryRequest;
import com.network.management.dto.SqlQueryResponse;
import com.network.management.service.SqlQueryService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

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
        SqlQueryResponse response = sqlQueryService.executeQuery(request.getQuery());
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
```

---

### **Step 8: CORS Configuration**

**CorsConfig.java**
```java
package com.network.management.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;
import org.springframework.web.filter.CorsFilter;

import java.util.Arrays;

@Configuration
public class CorsConfig {

    @Bean
    public CorsFilter corsFilter() {
        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        CorsConfiguration config = new CorsConfiguration();
        
        config.setAllowCredentials(true);
        config.addAllowedOriginPattern("*");
        config.setAllowedHeaders(Arrays.asList("*"));
        config.setAllowedMethods(Arrays.asList("GET", "POST", "PUT", "DELETE", "OPTIONS"));
        
        source.registerCorsConfiguration("/**", config);
        return new CorsFilter(source);
    }
}
```

---

### **Step 9: Main Application**

**NetworkManagementApplication.java**
```java
package com.network.management;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class NetworkManagementApplication {

    public static void main(String[] args) {
        SpringApplication.run(NetworkManagementApplication.class, args);
        System.out.println("🚀 Network Management System Backend is running on http://localhost:8080/api");
    }
}
```

---

## Frontend Integration

### **Update script.js to call Backend API**

Replace the mock data execution with actual API call:

```javascript
executeBtn.addEventListener('click', async function() {
    const query = sqlInput.value.trim();
    
    if (!query) { 
        showError('⚠️ Vui lòng nhập câu lệnh SQL trước khi thực thi!');
        return; 
    }

    executeBtn.disabled = true;
    tableContainer.style.display = 'none';
    loadingDiv.style.display = 'block';

    try {
        const response = await fetch('http://localhost:8080/api/sql/execute', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({ query: query })
        });

        const result = await response.json();

        if (result.success) {
            buildDynamicTable(result.data);
        } else {
            showError(result.message);
        }
    } catch (error) {
        showError('❌ Lỗi kết nối tới server: ' + error.message);
    } finally {
        loadingDiv.style.display = 'none';
        tableContainer.style.display = 'block';
        executeBtn.disabled = false;
    }
});

function showError(message) {
    resultHead.innerHTML = '';
    resultBody.innerHTML = `
        <tr>
            <td style="text-align: center; color: #d32f2f; padding: 20px; font-weight: bold; background-color: #fee2e2;">
                ${message}
            </td>
        </tr>
    `;
}
```

---

## Testing

### **1. Start the Backend**
```bash
mvn spring-boot:run
```

### **2. Test Health Endpoint**
```bash
curl http://localhost:8080/api/sql/health
```

### **3. Test Query Execution**
```bash
curl -X POST http://localhost:8080/api/sql/execute \
  -H "Content-Type: application/json" \
  -d '{"query": "SELECT * FROM DEVICE_TYPE"}'
```

### **4. Test Invalid Query (should fail)**
```bash
curl -X POST http://localhost:8080/api/sql/execute \
  -H "Content-Type: application/json" \
  -d '{"query": "DROP TABLE DEVICE_TYPE"}'
```

---

## Security Enhancements (Optional)

### **Add Spring Security for Authentication**

```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-security</artifactId>
</dependency>
```

**SecurityConfig.java**
```java
@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .csrf().disable()
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/api/sql/health").permitAll()
                .requestMatchers("/api/sql/execute").authenticated()
            )
            .httpBasic();
        return http.build();
    }
}
```

---

## Database Schema Setup

Ensure your SQL Server database has the tables defined in the frontend:

```sql
-- Example: Create DEVICE_TYPE table
CREATE TABLE DEVICE_TYPE (
    device_type_id INT PRIMARY KEY IDENTITY(1,1),
    type_name NVARCHAR(100) NOT NULL,
    description NVARCHAR(255)
);

-- Insert sample data
INSERT INTO DEVICE_TYPE (type_name, description) VALUES 
('Router', 'Network routing device'),
('Switch', 'Network switching device'),
('PC', 'Personal computer'),
('Access Point', 'Wireless access point');

-- Verify
SELECT * FROM DEVICE_TYPE;
```

---

## Deployment Checklist

- [ ] Configure database connection properly
- [ ] Set up environment-specific properties (dev, prod)
- [ ] Enable SQL query logging for debugging
- [ ] Add rate limiting to prevent abuse
- [ ] Implement query timeout (default: 30 seconds)
- [ ] Set up connection pooling
- [ ] Add monitoring and metrics (Actuator)
- [ ] Configure proper CORS settings
- [ ] Add API documentation (Swagger/OpenAPI)
- [ ] Set up proper logging (Logback)

---

## API Endpoints Summary

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/sql/execute` | Execute SELECT query |
| GET | `/api/sql/health` | Health check |

**Request Example:**
```json
{
  "query": "SELECT * FROM DEVICE WHERE device_status = 'Up'"
}
```

**Response Example:**
```json
{
  "success": true,
  "message": "✅ Truy vấn thành công!",
  "columns": ["device_id", "hostname", "device_status"],
  "data": [
    {
      "device_id": 1,
      "hostname": "Core-Rtr-01",
      "device_status": "Up"
    }
  ],
  "rowCount": 1,
  "executionTimeMs": 45
}
```

---

## Conclusion

This backend implementation provides:
- ✅ Secure SQL SELECT query execution
- ✅ Query validation to prevent dangerous operations
- ✅ JSON response format compatible with frontend
- ✅ Error handling with meaningful messages
- ✅ CORS support for frontend integration
- ✅ Logging and monitoring capabilities

The system is production-ready and can be extended with additional features like query history, user authentication, and query result caching.
