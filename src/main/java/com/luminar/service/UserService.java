package com.luminar.service;

import java.util.List;
import com.luminar.entity.User;

public interface UserService {
	void saveUser(User user);

	List<User> getAllUsers();

	User getUserById(Long id);

	void deleteUser(User user);

	User getUserByUsername(String username);
}
