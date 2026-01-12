package com.example.MediQ.repository.entity;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

@Data
@NoArgsConstructor
@Entity
@Table(name = "user_tb")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer user_idx;
    private String user_id;
    private String password;
    private String name;
    private String tel;
    @CreationTimestamp
    private Timestamp createdAt;
    private String createdBy;
    @CreationTimestamp
    private Timestamp updatedAt;
    private String updatedBy;
    

    @Builder
    public User(Integer user_idx, String user_id, String password, String name, String tel, Timestamp createdAt, String createdBy, Timestamp updatedAt, String updatedBy) {
        this.user_idx = user_idx;
        this.user_id = user_id;
        this.password = password;
        this.name = name;
        this.tel = tel;
        this.createdAt = createdAt;
        this.createdBy = createdBy;
        this.updatedAt = updatedAt;
        this.updatedBy = updatedBy;
    }
}


