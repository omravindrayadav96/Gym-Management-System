package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import com.bean.gymbean;
import com.bean.planbean;
import com.bean.*;

public class gymdao {

    // Insert a gymbean record into the database
    public static boolean insert(Connection con, gymbean member) {
    	String sql = "INSERT INTO member (name, gender, age, contact, email, password, join_date, plan_id, role) "
    	           + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
    	try (PreparedStatement ps = con.prepareStatement(sql)) {
    	    ps.setString(1, member.getName());
    	    ps.setString(2, member.getGender());
    	    ps.setInt(3, member.getAge());
    	    ps.setString(4, member.getContact());
    	    ps.setString(5, member.getEmail());
    	    ps.setString(6, member.getPassword());
    	    ps.setString(7, member.getJoin_date());
    	    ps.setString(8, member.getPlanId());
    	    ps.setString(9, "1,3,5,6");  // NEW
    	    return ps.executeUpdate() > 0;
    	}
 catch (Exception e) {
    	    e.printStackTrace();
    	    return false;
    	}
    }

    // Retrieve a list of all gymbean records from the database
    public static List<gymbean> display(Connection con) {
        List<gymbean> list = new ArrayList<>();
        String sql = "SELECT * FROM member";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
             while (rs.next()) {
                gymbean member = new gymbean();
                member.setMember_id(rs.getInt("member_id"));
                member.setName(rs.getString("name"));
                member.setGender(rs.getString("gender"));
                member.setAge(rs.getInt("age"));
                member.setContact(rs.getString("contact"));
                member.setEmail(rs.getString("email"));
                member.setJoin_date(rs.getString("join_date"));member.setPlanId(rs.getString("plan_id")); // use the exact column name

                list.add(member);
             }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
 // Verify email and password, return gymbean on success, null otherwise
    public static gymbean login(Connection con, String email, String password) {
        String sql = "SELECT * FROM member WHERE email = ? AND password = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    gymbean member = new gymbean();
                    member.setMember_id(rs.getInt("member_id"));
                    member.setName(rs.getString("name"));
                    member.setGender(rs.getString("gender"));
                    member.setAge(rs.getInt("age"));
                    member.setContact(rs.getString("contact"));
                    member.setEmail(rs.getString("email"));
                    member.setJoin_date(rs.getString("join_date"));
                    member.setPlanId(rs.getString("plan_id"));
                    member.setPassword(rs.getString("password"));
                    member.setRole(rs.getString("role")); // NEW
                    return member;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    public List<PermissionBean> getPermissionByRole(String roleIds, Connection con) {
        List<PermissionBean> list = new ArrayList<>();
        if (roleIds == null || roleIds.trim().isEmpty()) {
            return list;
        }

        // Split CSV roles  ["1","2","3",...]
        String[] roleArray = roleIds.split(",");

        // Generate placeholders matching the number of roles (?, ?, ?, ...)
        String placeholders = String.join(",", Collections.nCopies(roleArray.length, "?"));

        // Correct SQL:
        // We don't join to member here — we just select permissions whose 'type' or 'role_id'
        // matches the ones in roleArray.
        // If your permission_master table's 'type' column stores role IDs → filter by type.
        String sql = "SELECT DISTINCT p.permission_id, p.permission, p.url, p.type " +
                     "FROM permission_master p " +
                     "WHERE p.type IN (" + placeholders + ") " +
                     "ORDER BY p.type ASC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            // Bind each role ID to the placeholder
            for (int i = 0; i < roleArray.length; i++) {
                ps.setInt(i + 1, Integer.parseInt(roleArray[i].trim()));
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    PermissionBean pb = new PermissionBean();
                    pb.setPermission_id(rs.getString("permission_id"));
                    pb.setPermission(rs.getString("permission"));
                    pb.setUrl(rs.getString("url"));
                    pb.setType(rs.getInt("type"));
                    list.add(pb);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }





	public static List<planbean> displayWithPlans(Connection con) {
		// TODO Auto-generated method stub
		return null;
	}

}