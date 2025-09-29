package com.example.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repository.FaqRepository;
import com.example.demo.vo.Faq;

@Service
public class FaqService {

	@Autowired
	private FaqRepository faqRepository;

	public Faq findMostSimilarFaq(String inputText) {
		
		return faqRepository.findBySimilarQuestion(inputText);
	}
}
