package com.luminar.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.luminar.entity.BabysitterDetails;

@Repository
public interface BabysitterDetailsRepository extends JpaRepository<BabysitterDetails, Long> {
}
