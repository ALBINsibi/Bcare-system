package com.luminar.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.luminar.entity.BabysitterDetails;
import com.luminar.repository.BabysitterDetailsRepository;

@Service
public class BabysitterDetailsServiceImpl implements BabysitterDetailsService {

    @Autowired
    private BabysitterDetailsRepository babysitterRepository;

    @Override
    public void saveBabysitter(BabysitterDetails babysitter) {
        babysitterRepository.save(babysitter);
    }

    @Override
    public List<BabysitterDetails> getAllBabysitters() {
        return babysitterRepository.findAll();
    }

    @Override
    public BabysitterDetails getBabysitterById(Long id) {
        return babysitterRepository.findById(id).orElse(null);
    }

    @Override
    public void deleteBabysitter(Long id) {
        babysitterRepository.deleteById(id);
    }
}
