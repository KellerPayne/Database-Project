import java.sql.*;

public class Phase3_Task1 {
    // Helper method to get nurse name using SQL prepared statement.
    private static String getNurseName(Connection connection, String nurseID) {
        String sql = "SELECT Name FROM Nurse WHERE ID = ?"; // SQL Query -- the ? will be replaced with the nurseID provided in the argument line
        try{
            PreparedStatement preparedStatement = connection.prepareStatement(sql); // create a PreparedStatement using SQL query
            preparedStatement.setString(1, nurseID);    // replaces the ? with nurseID
            ResultSet results = preparedStatement.executeQuery();   // runs the query and returns a ResultSet cursor
            return results.next() ? results.getString("Name") : null;   // moves to first row -- if no row exists, returns value of name column -- otherwise, return null
        } catch (SQLException e) {
            return e.getMessage();  // throws error message
        }
    }

    // Helper method to check if the nurse supervises other nurses or not
    private static boolean isASupervisor(Connection connection, String nurseID) throws SQLException{
        String sql = "SELECT COUNT(*) AS count FROM Nurse WHERE SupervisorID = ?"; // Query to count number of nurses that have the same supervisorID as the one passed in
        try {
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            preparedStatement.setString(1, nurseID);
            ResultSet results = preparedStatement.executeQuery();
            results.next();
            return results.getInt("count") > 0; // returns true if count is greater than 0 -- false otherwise
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            throw e;
        }
    }

    // helper method to count the number of nurses that are supervised 
    private static int numberNursesSupervised(Connection connection, String nurseID) throws SQLException {
        String sql = "SELECT COUNT(*) AS numSupervised FROM Nurse WHERE SupervisorID = ?"; // query to count number of nurses that have a supervisorID equal to the passed nurseID
        try {
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            preparedStatement.setString(1, nurseID);
            ResultSet results = preparedStatement.executeQuery();
            results.next();
            return results.getInt("numSupervised"); // returns number of nurses supervised by nurse with passed in nurseID
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            return -1;
        }
    }

    // helper method to calculate the sum of all salaries of nurses supervised
    private static double totalSalaryOfSupervised(Connection connection, String nurseID) {
        String sql = "SELECT SUM(Salary) AS totalSalary FROM Nurse WHERE SupervisorID = ?"; // query that sums the salary and saves it as totalSalary for all nurses that have a supervisorID equal to the nurseID passed in
        try {
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            preparedStatement.setString(1, nurseID);
            ResultSet results = preparedStatement.executeQuery();
            results.next();
            return results.getDouble("totalSalary");
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            return 0.00;    // if an error occurs, returns 0.00
        }
    }

    // helper method to print the list of nurses that the passed nurseID supervises.
    private static void printListOfBedsSupervised(Connection connection, String nurseID) {
        // block used to create sql query that will be passed into connection.prepareStatement
        String sql = """
                SELECT n.ID, n.Name,
                    (SELECT COUNT(*) FROM Bed b WHERE b.nurseID = n.ID) AS bedsMonitored
                FROM Nurse n
                WHERE n.SupervisorID = ?
                ORDER BY n.ID
                """;
        try {
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            preparedStatement.setString(1, nurseID);
            ResultSet results = preparedStatement.executeQuery();

            while (results.next()) {
                System.out.printf("%-9s %24s %d%n", results.getString("ID"), results.getString("Name"), results.getInt("bedsMonitored"));
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    // helper method to print out header formatted equal to yours.
    private static void header(String nurseName, int numberNursesSupervised, double totalSalaryOfSupervised) {
        System.out.println("Supervisor Report for: " + nurseName);
        System.out.println("-----------------------------------------------------");
        System.out.println("Number of Nurses Supervised: " + numberNursesSupervised);
        System.out.println("Total Salary of Nurses Supervised: " + totalSalaryOfSupervised);
        System.out.println();
        System.out.println("NurseID     Name                Beds Monitored");
        System.out.println("-----------------------------------------------------");  
    }

    public static void main(String[] args) {
        if (args.length != 1) {
            System.out.println("Please enter a nurse ID. Example: java Phase3_Task1 <nurseID>");
            return;
        }

        String nurseID = args[0];
        // modeled after your example in slides, with try catch block for Exception handling
        try {
            Connection c = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:Oracle21c", "kmpayne1", "StaciKate12$");

            String nurseName = getNurseName(c, nurseID);

            if (nurseName == null) {
                System.out.println("No nurse found for the given ID!");
                return;
            }

            if (!isASupervisor(c, nurseID)) {
                System.out.println("This nurse is not a supervisor!");
                return;
            }

            int numberNursesSupervised = numberNursesSupervised(c, nurseID);
            double totalSalary = totalSalaryOfSupervised(c, nurseID);

            header(nurseName, numberNursesSupervised, totalSalary);
            printListOfBedsSupervised(c, nurseID);
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
}
