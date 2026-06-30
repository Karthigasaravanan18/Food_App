package com.tap.DAOIMP;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.userDAO;
import com.tap.Model.user;
import com.tap.utility.DBConnection;

public class userDAOIMP implements userDAO {
	private static final String INSERT_QUERY =
			"insert into user( userName, password, email, address, role,  createdDate, lastloginDate) values(?,?,?,?,?,?,?)";
	private static final String SELECT_QUERY="select * from user where userId=?";
	private static final String UPDATE_QUERY="update user set userName=?,password=?,email=?,address=?,role=?,lastloginDate=? where userId=?";
	private static final String DELETE_QUERY ="delete from user where userId=?";
	private static final String SELECT_ALL_QUERY ="select * from user";
	private static final String LOGIN_QUERY =
			"select * from user where email=? and password=?";

	@Override
	public int addUser(user user) {
		int status = 0;

	    Connection con = DBConnection.getConnection();

	    try {

	        PreparedStatement stmt =
	                con.prepareStatement(INSERT_QUERY);

	        stmt.setString(1, user.getUserName());
	        stmt.setString(2, user.getPassword());
	        stmt.setString(3, user.getEmail());
	        stmt.setString(4, user.getAddress());
	        stmt.setString(5, user.getRole());

	        stmt.setTimestamp(6,
	                new Timestamp(System.currentTimeMillis()));

	        stmt.setTimestamp(7,
	                new Timestamp(System.currentTimeMillis()));

	        status = stmt.executeUpdate();
		    } catch (SQLException e) {
		        e.printStackTrace();
		    }

		return status;
		
	}

	@Override
	public user getUser(int userId) {
	 user user=null;
		Connection con = DBConnection.getConnection();
		try {

            PreparedStatement stmt =
                    con.prepareStatement(SELECT_QUERY);

            stmt.setInt(1, userId);

            ResultSet rs = stmt.executeQuery();

            if(rs.next()) {

                

                int id=rs.getInt("userId");
                String userName=rs.getString("userName");
                String password=rs.getString("password");
                String email=rs.getString("email");
                String address=rs.getString("address");
               String role=rs.getString("role");
                Timestamp createdDate=rs.getTimestamp("createdDate");
                Timestamp lastloginDate=rs.getTimestamp("lastloginDate");
                user=new user(id,userName,password,email,address,role,createdDate,lastloginDate);

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return user;
		
	}

	@Override
	public int updateUser(user user) {
		int status=0;
		Connection con = DBConnection.getConnection();

	    try {

	        PreparedStatement stmt =
	                con.prepareStatement(UPDATE_QUERY);

	        stmt.setString(1, user.getUserName());
	        stmt.setString(2, user.getPassword());
	        stmt.setString(3, user.getEmail());
	        stmt.setString(4, user.getAddress());
	        stmt.setString(5, user.getRole());

	        stmt.setTimestamp(6,
	                new Timestamp(System.currentTimeMillis()));

	        stmt.setInt(7, user.getUserId());

	        status = stmt.executeUpdate();

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return status;
		
	}

	@Override
	public int deleteUser(int userId) {
		int status=0;
		  Connection con = DBConnection.getConnection();

	        try {

	            PreparedStatement stmt =con.prepareStatement(DELETE_QUERY);

	            stmt.setInt(1, userId);

	             status=stmt.executeUpdate();

	            

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return status;
	}

	@Override
	public List<user> getAllUsers() {
		List<user> userList = new ArrayList<user>();
		Connection con = DBConnection.getConnection();
		try {
			Statement stmt=con.createStatement();
			ResultSet rs=stmt.executeQuery(SELECT_ALL_QUERY);
                while(rs.next()) {

                

                int id=rs.getInt("userId");
                String userName=rs.getString("userName");
                String password=rs.getString("password");
                String email=rs.getString("email");
                String address=rs.getString("address");
               String role=rs.getString("role");
                Timestamp createdDate=rs.getTimestamp("createdDate");
                Timestamp lastloginDate=rs.getTimestamp("lastloginDate");
                user user=new user(id,userName,password,email,address,role,createdDate,lastloginDate);
                userList.add(user);

            }
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return userList;
		
	}
	@Override
	public user login(String email,String password) {

	    user u = null;

	    try {

	        Connection con = DBConnection.getConnection();

	        PreparedStatement ps =
	                con.prepareStatement(LOGIN_QUERY);

	        ps.setString(1, email);
	        ps.setString(2, password);

	        ResultSet rs = ps.executeQuery();

	        if(rs.next()) {

	            u = new user(
	                    rs.getInt("userId"),
	                    rs.getString("userName"),
	                    rs.getString("password"),
	                    rs.getString("email"),
	                    rs.getString("address"),
	                    rs.getString("role"),
	                    rs.getTimestamp("createdDate"),
	                    rs.getTimestamp("lastloginDate")
	            );
	        }

	    }
	    catch(Exception e) {
	        e.printStackTrace();
	    }

	    return u;
	}

}