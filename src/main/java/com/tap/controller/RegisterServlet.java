package com.tap.controller;

import java.io.IOException;

import com.tap.DAOIMP.userDAOIMP;
import com.tap.Model.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        String userName = req.getParameter("userName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String address = req.getParameter("address");
        String role = req.getParameter("role");

        user u = new user();

        u.setUserName(userName);
        u.setEmail(email);
        u.setPassword(password);
        u.setAddress(address);
        u.setRole(role);

        userDAOIMP dao = new userDAOIMP();

        int status = dao.addUser(u);

        if(status > 0) {

            resp.sendRedirect("login.jsp");

        } else {

            resp.sendRedirect("register.jsp");
        }
    }
}
