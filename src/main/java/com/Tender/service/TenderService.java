package com.Tender.service;

import java.util.List;

import com.Tender.dto.TenderRequestDTO;
import com.Tender.dto.TenderResponseDTO;

public interface TenderService {
	
	TenderResponseDTO createTender(TenderRequestDTO requestDTO);
	List<TenderResponseDTO> getAllTenders();
	TenderResponseDTO getById(Long id);
	TenderResponseDTO updateTender(Long id, TenderRequestDTO requestDTO);
	void deleteTender(Long id);
	
	
	List<TenderResponseDTO> searchTenders(String title, String statusName);

}
