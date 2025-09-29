package com.example.demo.repository;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import com.example.demo.vo.Faq;

@Mapper
public interface FaqRepository {
    Faq findBySimilarQuestion(@Param("inputText") String inputText);
}
