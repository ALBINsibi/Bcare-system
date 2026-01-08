package com.luminar.service;

import java.util.List;
import com.luminar.entity.ParentDetails;

public interface ParentDetailsService {
    void saveParent(ParentDetails parent);
    List<ParentDetails> getAllParents();
    ParentDetails getParentById(Long id);
    void deleteParent(Long id);
}
