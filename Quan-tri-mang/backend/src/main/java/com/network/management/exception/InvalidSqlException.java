package com.network.management.exception;

public class InvalidSqlException extends RuntimeException {
    public InvalidSqlException(String message) {
        super(message);
    }
}
