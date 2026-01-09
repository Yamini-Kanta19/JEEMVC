package com.Model;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;
import java.util.Vector;

public class DAO {
	public static Connection mycon() {
		Connection con=null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			String url="jdbc:mysql://localhost:3306/ksrm";
			String user="root";
			String pass="root";
			
			con=DriverManager.getConnection(url, user, pass);
			
		}catch (Exception e) {
			e.printStackTrace();
		}
		return con;
	}
	public static int insert(Data d) {
		int res=0;
		try {
			Connection con=DAO.mycon();
			String sql1="insert into jeemvc values(?,?,?,?,?,?)";
			PreparedStatement pst=con.prepareStatement(sql1);
			pst.setInt(1, d.getUserId());
			pst.setString(2, d.getPassword());
			pst.setString(3, d.getFullname());
			pst.setString(4, d.getEmail());
			pst.setLong(5, d.getPhoneno());
			pst.setString(6, d.getGender());
			res=pst.executeUpdate();
		}catch (Exception e) {
			e.printStackTrace();
		}
		return res;
		
	}
	
	public static List validate(Data d) {
		List li=new Vector();
		Connection con=DAO.mycon();
		try {
			String sql1="select userid,password from jeemvc where userid=?";
			PreparedStatement pst=con.prepareStatement(sql1);
			pst.setInt(1, d.getUserId());
			
			ResultSet rs=pst.executeQuery();
			while(rs.next()) {
				li.add(rs.getInt("userid"));
				li.add(rs.getString("password"));
			}
			
		}catch (Exception e) {
			e.printStackTrace();
		}
		
		return li;
	}
	public static List fetch(Data d) {
		List li=new Vector();
		try {
			Connection con=DAO.mycon();
			String sql1="select * from jeemvc where userid=?";
			PreparedStatement pst=con.prepareStatement(sql1);
			pst.setInt(1,  d.getUserId());
			ResultSet rs=pst.executeQuery(); 
			
			Data d2=new Data();
			while(rs.next());{
				d2.setUserId(rs.getInt("userid"));
				d2.setPassword(rs.getString("password"));
				d2.setFullname(rs.getString("fullname"));
				d2.setEmail(rs.getString("email"));
				d2.setPhoneno(rs.getLong("phno"));
				d2.setGender(rs.getString("gender"));
				li.add(d2);
			}
		}catch (Exception e) {
			e.printStackTrace();
		}
		
		return li;
	}
	
}









