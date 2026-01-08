package com.luminar.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.luminar.entity.ParentDetails;
import com.luminar.repository.ParentDetailsRepository;

@Service
public class ParentDetailsServiceImpl implements ParentDetailsService {

    @Autowired
    private ParentDetailsRepository parentRepository;

    @Override
    public void saveParent(ParentDetails parent) {
        parentRepository.save(parent);
    }

    @Override
    public List<ParentDetails> getAllParents() {
        return parentRepository.findAll();
    }

    @Override
    public ParentDetails getParentById(Long id) {
        return parentRepository.findById(id).orElse(null);
    }

    @Override
    public void deleteParent(Long id) {
        parentRepository.deleteById(id);
    }
}
