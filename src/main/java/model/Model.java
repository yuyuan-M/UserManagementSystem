package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import dbutil.Dbconn;
import entity.User;

public class Model {
    private PreparedStatement ps;
    private ResultSet rs;
    Dbconn s = new Dbconn();
    
    // 更新用户
    public int update(Integer id, String name, String password) {
        int a = 0;
        try {
            Connection conn = s.getConnection();
            String sql = "update user set name=?, password=? where id=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, password);
            ps.setInt(3, id);
            a = ps.executeUpdate();
            s.closeAll(conn, ps, rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return a;
    }
    
    // 插入用户（需要手动输入id）
    public int insert(Integer id, String name, String password) {
        int a = 0;
        try {
            Connection conn = s.getConnection();
            String sql = "insert into user(id, name, password) values(?, ?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.setString(2, name);
            ps.setString(3, password);
            a = ps.executeUpdate();
            s.closeAll(conn, ps, rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return a;
    }
    
    // 删除用户
    public int delete(Integer id) {
        int a = 0;
        try {
            Connection conn = s.getConnection();
            String sql = "delete from user where id=?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            a = ps.executeUpdate();
            s.closeAll(conn, ps, rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return a;
    }
    
    // 按id查询单个用户
    public User load(Integer id) {
        User user = null;
        try {
            Connection conn = s.getConnection();
            String sql = "select * from user where id=?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setPassword(rs.getString("password"));
            }
            s.closeAll(conn, ps, rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
    
    // 查询所有用户
    public ArrayList<User> userSelect() {
        ArrayList<User> users = new ArrayList<User>();
        try {
            Connection conn = s.getConnection();
            String sql = "select * from user";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            User user;
            while (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setPassword(rs.getString("password"));
                users.add(user);
            }
            s.closeAll(conn, ps, rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }
}