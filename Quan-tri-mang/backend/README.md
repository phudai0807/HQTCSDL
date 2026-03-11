# Network Device Management System - Backend

A Spring Boot REST API service for executing SQL SELECT queries on a SQL Server database for network device management.

## Features

- ✅ Execute SQL SELECT queries safely
- ✅ Query validation to prevent dangerous operations (DROP, DELETE, UPDATE, INSERT, etc.)
- ✅ JSON response format
- ✅ CORS enabled for frontend integration
- ✅ Error handling with meaningful messages
- ✅ Logging and monitoring

## Technology Stack

- Java 21
- Spring Boot 3.2.3
- Spring Data JPA
- Spring JDBC
- SQL Server
- Lombok
- Gradle 8.6

## Prerequisites

- Java 21 or higher
- Gradle 8.6 or higher (or use included Gradle wrapper)
- SQL Server 2019 or higher
- SQL Server database named `NetworkDeviceDB`

## Project Structure

```
backend/
├── src/
│   ├── main/
│   │   ├── java/com/network/management/
│   │   │   ├── NetworkManagementApplication.java
│   │   │   ├── controller/
│   │   │   │   └── SqlQueryController.java
│   │   │   ├── service/
│   │   │   │   ├── SqlQueryService.java
│   │   │   │   └── SqlValidationService.java
│   │   │   ├── dto/
│   │   │   │   ├── SqlQueryRequest.java
│   │   │   │   └── SqlQueryResponse.java
│   │   │   ├── exception/
│   │   │   │   ├── InvalidSqlException.java
│   │   │   │   └── GlobalExceptionHandler.java
│   │   │   └── config/
│   │   │       └── CorsConfig.java
│   │   └── resources/
│   │       └── application.yml
│   └── test/
└── pom.xml
```

## Setup Instructions

### 1. Configure Database

Update `src/main/resources/application.yml` with your SQL Server credentials:

```yaml
spring:
  datasource:
    url: jdbc:sqlserver://localhost:1433;databaseName=NetworkDeviceDB;encrypt=true;trustServerCertificate=true
    username: your_username
    password: your_password
```

### 2. Build the Project

```bash
# Using Gradle wrapper (recommended)
./gradlew build

# Or using system Gradle
gradle build
```

### 3. Run the Application

```bash
# Using Gradle wrapper
./gradlew bootRun

# Or using system Gradle
gradle bootRun
```

The application will start on `http://localhost:8080/api`

### 4. Verify Installation

Test the health endpoint:

```bash
curl http://localhost:8080/api/sql/health
```

## API Endpoints

### 1. Execute SQL Query

**Endpoint:** `POST /api/sql/execute`

**Request Body:**
```json
{
  "query": "SELECT * FROM DEVICE_TYPE"
}
```

**Success Response:**
```json
{
  "success": true,
  "message": "✅ Truy vấn thành công!",
  "columns": ["device_type_id", "type_name", "description"],
  "data": [
    {
      "device_type_id": 1,
      "type_name": "Router",
      "description": "Network routing device"
    }
  ],
  "rowCount": 1,
  "executionTimeMs": 45
}
```

**Error Response:**
```json
{
  "success": false,
  "message": "❌ LỖI: Chỉ hỗ trợ câu lệnh SELECT. Vui lòng không sử dụng các lệnh khác.",
  "columns": [],
  "data": [],
  "rowCount": 0
}
```

### 2. Health Check

**Endpoint:** `GET /api/sql/health`

**Response:**
```json
{
  "status": "UP",
  "service": "SQL Query Service",
  "timestamp": "Sun Mar 09 16:00:00 ICT 2026"
}
```

## Security Features

### SQL Injection Prevention

- Only SELECT queries are allowed
- Forbidden keywords blocked: DROP, DELETE, UPDATE, INSERT, ALTER, CREATE, TRUNCATE, EXEC, EXECUTE, MERGE, GRANT, REVOKE
- Multiple statements prevented
- SQL comments removed before validation

## Testing

### Manual Testing with curl

Test valid query:
```bash
curl -X POST http://localhost:8080/api/sql/execute \
  -H "Content-Type: application/json" \
  -d "{\"query\": \"SELECT * FROM DEVICE_TYPE\"}"
```

Test invalid query (should fail):
```bash
curl -X POST http://localhost:8080/api/sql/execute \
  -H "Content-Type: application/json" \
  -d "{\"query\": \"DROP TABLE DEVICE_TYPE\"}"
```

## Configuration

### Application Properties

Key configurations in `application.yml`:

- **Server Port:** 8080
- **Context Path:** /api
- **Database URL:** jdbc:sqlserver://localhost:1433;databaseName=NetworkDeviceDB
- **Logging Level:** DEBUG for com.network.management

## Troubleshooting

### Connection Issues

1. Verify SQL Server is running
2. Check database name exists: `NetworkDeviceDB`
3. Verify credentials in `application.yml`
4. Ensure SQL Server allows TCP/IP connections on port 1433

### Build Issues

1. Verify Java 21 is installed: `java -version`
2. Verify Gradle is accessible: `./gradlew --version`
3. Clean Gradle cache: `./gradlew clean --refresh-dependencies`

## Deployment

### Production Checklist

- [ ] Update database credentials
- [ ] Configure proper CORS origins (remove wildcard)
- [ ] Enable HTTPS
- [ ] Add authentication/authorization
- [ ] Set up connection pooling
- [ ] Configure query timeout
- [ ] Add rate limiting
- [ ] Set up monitoring and logging
- [ ] Configure proper error messages
- [ ] Add API documentation (Swagger)

## License

This project is developed for educational purposes.

## Contact

For issues and questions, please contact the development team.
