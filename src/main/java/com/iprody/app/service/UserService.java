package com.iprody.app.service;


import com.iprody.app.model.Address;
import com.iprody.app.model.User;

import java.util.List;
import java.util.Optional;


public interface UserService {

    User createUser(User user);

    Optional<User> getUserById(long id);

    User updateUser(User user);

    void deleteUser(long id);

    Address addOrUpdateAddress(long userId, Address address);

    void removeAddress(long userId, long addressId);

    List<User> findUsersByEmailDomain(String emailDomain);


    List<User> findUsersByCity(String city);
}
