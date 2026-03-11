package com.network.management;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class NetworkManagementApplication {

    public static void main(String[] args) {
        SpringApplication.run(NetworkManagementApplication.class, args);
        System.out.println("🚀 Network Management System Backend is running on http://localhost:8081/api");
    }
}
