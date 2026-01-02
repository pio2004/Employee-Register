package emp_dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.util.ArrayList;
import java.util.List;

import emp_bean.UserBean;
import java.sql.*;
public class UserDao {
	
	public static Connection getConnection(){  
	    Connection con=null;  
	    try{  
	        Class.forName("com.mysql.cj.jdbc.Driver");  
	        con=DriverManager.getConnection("jdbc:mysql://localhost:3306/emp_reg","root","root");  
	    }catch(Exception e){System.out.println(e);}  
	    return con;  
	} 
	public static  int save(UserBean u) {
		
		 int status=0;  //success or failure status
		    try{  
		        Connection con=getConnection();  
		        PreparedStatement ps=con.prepareStatement(  
		"insert into emp_register(name,password,email,sex,mobilenumber,location,country) values(?,?,?,?,?,?,?)");  //dynamic injection
		        ps.setString(1,u.getName());  
		        ps.setString(2,u.getPassword());  
		        ps.setString(3,u.getEmail());  
		        ps.setString(4,u.getSex()); 
		        ps.setString(5,u.getMobilenumber());
		        ps.setString(6,u.getLocation()); 
		        ps.setString(7,u.getCountry());  
		        status=ps.executeUpdate();  
		    }catch(Exception e){System.out.println(e);}  
		    return status;  
		
	}
public static	List<UserBean> getAllRecords(){  
	    List<UserBean> UserList=new ArrayList<UserBean>();  
	    try {
	    	Connection con=getConnection();  
	    	PreparedStatement ps=con.prepareStatement("select * from emp_register");
	    	  ResultSet rs=ps.executeQuery();  
	    	  
	          while(rs.next()){  
	        	  UserBean u=new UserBean();  
	              u.setId(rs.getInt("id"));  
	              u.setName(rs.getString("name"));  
	              u.setPassword(rs.getString("password"));  
	              u.setEmail(rs.getString("email"));  
	              u.setSex(rs.getString("sex"));  
	              u.setMobilenumber(rs.getString("mobilenumber"));
	              u.setLocation(rs.getString("location"));
	              u.setCountry(rs.getString("country"));  
	              UserList.add(u);  
	          }  
	      }catch(Exception e){System.out.println(e);}  
	      return UserList;  
	 
	          
	    	
	    }
public static int update(UserBean u){  
    int status=0;  
    try{  
        Connection con=getConnection();  
        PreparedStatement ps=con.prepareStatement(  
"update emp_register set name=?,password=?,email=?,sex=?,mobilenumber=?,location=?,country=? where id=?");  
        ps.setString(1,u.getName());  
        ps.setString(2,u.getPassword());  
        ps.setString(3,u.getEmail());  
        ps.setString(4,u.getSex()); 
        ps.setString(5,u.getMobilenumber());
        ps.setString(6, u.getLocation());
        ps.setString(7,u.getCountry());  
        ps.setInt(8,u.getId());  
        status=ps.executeUpdate();  
    }catch(Exception e){System.out.println(e);}  
    return status;  
} 
public static int delete(UserBean u){  
    int status=0;  
    try{  
        Connection con=getConnection();  
        PreparedStatement ps=con.prepareStatement("delete from emp_register where id=?");  
        ps.setInt(1,u.getId());  
        status=ps.executeUpdate();  
    }catch(Exception e){System.out.println(e);}  
  
    return status;  
}  
public static UserBean getRecordById(int id){  
    UserBean u=null;  
    try{  
        Connection con=getConnection();  
        PreparedStatement ps=con.prepareStatement("select * from emp_register where id=?");  
        ps.setInt(1,id);  
        ResultSet rs=ps.executeQuery();  
        while(rs.next()){  
            u=new UserBean();  
            u.setId(rs.getInt("id"));  
            u.setName(rs.getString("name"));  
            u.setPassword(rs.getString("password"));  
            u.setEmail(rs.getString("email"));  
            u.setSex(rs.getString("sex"));  
            u.setMobilenumber(rs.getString("mobilenumber"));
            u.setLocation(rs.getString("location"));
            u.setCountry(rs.getString("country"));  
        }  
    }catch(Exception e){System.out.println(e);}  
    return u;  
}  
	      

}
