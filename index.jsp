<%@ 	page 	import = "java.sql.*" 	%>

<html>
	<head>
		<title>	 EMS Application	</title>
		<link rel = "stylesheet" href = "mystyle.css" />
	</head>
	<body>
		<div class = "nav">
			<a href = "index.jsp"> Home </a>
			<a href = "view.jsp"> View Emp </a>	
		</div>
		<br/>
		<form method = "POST">
			<input  type = "number"
			     	name = "id"
				placeholder = "Enter Emp id"
				required
			/>
			<br/><br/>
			<input  type = "text"	
				name = "name"
				placeholder = "Enter Emp Name"
				required
			/>
			<br/><br/>
			<input  type = "number"
			      	step = "0.01"
				name = "salary"
				placeholder = "Enter Emp Salary"
				required
			/>
			<br/><br/>
			<input type = "submit" name = "btn" />
		</form>
		<% 	
			if(request.getParameter("btn")  != null)
			{

			int id 		=	Integer.parseInt(request.getParameter("id"));
			String name 	=	request.getParameter("name");
			double salary 	=	Double.parseDouble(request.getParameter("salary"));
			try
			{

				DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
				String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843200";
Connection con = DriverManager.getConnection(url, "sql12843200", "bQm92eSP92");
				
				String sql 	=	"insert into ems(id, name ,salary) values(?,?,?)";
				PreparedStatement pst = con.prepareStatement(sql);
				pst.setInt(1,id);
				pst.setString(2,name);
				pst.setDouble(3,salary);
				pst.executeUpdate();
				out.println("emp created");
				con.close();
			}
			catch(SQLException e)
			{

				out.println("sql issue" + e);			

			}
			catch(Exception e)
			{

				out.println("issue" + e);

			}
		}
		%>		 
	</body>
</html>
