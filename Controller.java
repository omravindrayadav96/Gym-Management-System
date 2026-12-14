package com.controller;

import java.sql.Connection; 

import java.util.List;

import com.bean.gymbean;
import com.bean.planbean;
import com.connection.connection;
import com.dao.gymdao;
import com.bean.*;

public class Controller {

    public static List<gymbean> display() {
        Connection con = null;
        List<gymbean> list = null;
        try {
            con = connection.getConnection();
            list = gymdao.display(con);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (con != null) try { con.close(); } catch (Exception e) { e.printStackTrace(); }
        }
        return list;
    }

    public static boolean insert(gymbean book) {
        Connection con = null;
        boolean result = false;
        try {
            con = connection.getConnection();
            result = gymdao.insert(con, book);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (con != null) try { con.close(); } catch (Exception e) { e.printStackTrace(); }
        }
        return result;
    }
    public static gymbean login(String email, String password) {
        Connection con = null;
        gymbean member = null;
        try {
            con = connection.getConnection();
            member = gymdao.login(con, email, password);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (con != null) try { con.close(); } catch (Exception e) { e.printStackTrace(); }
        }
        return member;
    }


	public List<PermissionBean> getPermissionByRole(String role) {
	    List<PermissionBean> plist = null;
	    try (Connection con = connection.getConnection()) {
	        plist = new gymdao().getPermissionByRole(role, con);
	        if (plist == null || plist.isEmpty()) {
	            System.out.println("DEBUG: No permissions found for role: " + role);
	        } else {
	            System.out.println("DEBUG: Fetched " + plist.size() + " permissions for role: " + role);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return plist;
	}

}