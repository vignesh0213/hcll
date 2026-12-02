
import java.sql.*;

public class DatabaseTask {

    public static void main(String[] args) {

        String url = "jdbc:mysql://localhost:3306/labdb";
        String user = "root";
        String password = "Vignesh@123";

        try {
            Connection con = DriverManager.getConnection(
                    url, user, password
            );

            System.out.println("Database Connected Successfully!");

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery(
                    "SELECT * FROM students"
            );

            System.out.println("STUDENT DETAILS");

            while (rs.next()) {
                System.out.println("ID: " + rs.getInt("id"));
                System.out.println("Name: " + rs.getString("name"));
                System.out.println("Department: " + rs.getString("department"));
                System.out.println("Marks: " + rs.getInt("marks"));
                System.out.println("--------------------");
            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
