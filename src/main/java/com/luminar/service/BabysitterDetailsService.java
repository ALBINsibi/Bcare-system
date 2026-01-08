package com.luminar.service;

import java.util.List;

import com.luminar.entity.BabysitterDetails;

public interface BabysitterDetailsService {

    void saveBabysitter(BabysitterDetails babysitter);

    List<BabysitterDetails> getAllBabysitters();

    BabysitterDetails getBabysitterById(Long id);

    void deleteBabysitter(Long id);
}
