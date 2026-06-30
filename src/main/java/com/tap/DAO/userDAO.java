package com.tap.DAO;

import java.util.List;

import com.tap.Model.user;

public interface userDAO {

    int addUser(user user);

    user getUser(int userId);

    user login(String email,String password);

    int updateUser(user user);

    int deleteUser(int userId);

    List<user> getAllUsers();
}