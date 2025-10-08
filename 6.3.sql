import java.sql.*;
import java.util.*;

// ---------------------------- MODEL ----------------------------
class Employee {
    private int id;
    private String name;
    private String department;
    private double salary;

    public Employee(int id, String name, String department, double salary) {
        this.id = id;
        this.name = name;
        this.department = department;
        this.salary = salary;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getDepartment() { return department; }
    public double getSalary() { return salary; }

    public void setName(String name) { this.name = name; }
    public void setDepartment(String department) { this.department = department; }
    public void setSalary(double salary) { this.salary = salary; }

    @Override
    public String toString() {
        return id + " | " + name + " | " + department + " | " + salary;
    }
}

// ---------------------------- DAO (Data Access Layer) ----------------------------
class EmployeeDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/company_db";
    private static final String USER = "root"; // change if needed
    private static final String PASSWORD = "your_password"; // change this

    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public void addEmployee(Employee emp) {
        String sql = "INSERT INTO employees(name, department, salary) VALUES (?, ?, ?)";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, emp.getName());
            ps.setString(2, emp.getDepartment());
            ps.setDouble(3, emp.getSalary());
            ps.executeUpdate();
            System.out.println("✅ Employee added successfully!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Employee> getAllEmployees() {
        List<Employee> list = new ArrayList<>();
        String sql = "SELECT * FROM employees";
        try (Connection con = getConnection(); Statement st = con.createStatement()) {
            ResultSet rs = st.executeQuery(sql);
            while (rs.next()) {
                list.add(new Employee(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("department"),
                        rs.getDouble("salary")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void updateEmployee(Employee emp) {
        String sql = "UPDATE employees SET name=?, department=?, salary=? WHERE id=?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, emp.getName());
            ps.setString(2, emp.getDepartment());
            ps.setDouble(3, emp.getSalary());
            ps.setInt(4, emp.getId());
            ps.executeUpdate();
            System.out.println("✅ Employee updated successfully!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteEmployee(int id) {
        String sql = "DELETE FROM employees WHERE id=?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
            System.out.println("✅ Employee deleted successfully!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

// ---------------------------- CONTROLLER ----------------------------
class EmployeeController {
    private EmployeeDAO dao = new EmployeeDAO();

    public void addEmployee(String name, String dept, double salary) {
        dao.addEmployee(new Employee(0, name, dept, salary));
    }

    public void showAllEmployees() {
        List<Employee> employees = dao.getAllEmployees();
        if (employees.isEmpty()) {
            System.out.println("No employees found!");
        } else {
            System.out.println("ID | Name | Department | Salary");
            System.out.println("--------------------------------");
            employees.forEach(System.out::println);
        }
    }

    public void updateEmployee(int id, String name, String dept, double salary) {
        dao.updateEmployee(new Employee(id, name, dept, salary));
    }

    public void deleteEmployee(int id) {
        dao.deleteEmployee(id);
    }
}

// ---------------------------- VIEW + MAIN ----------------------------
public class EmployeeApp {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        EmployeeController controller = new EmployeeController();

        while (true) {
            System.out.println("\n=== Employee Management System (JDBC + MVC) ===");
            System.out.println("1. Add Employee");
            System.out.println("2. View All Employees");
            System.out.println("3. Update Employee");
            System.out.println("4. Delete Employee");
            System.out.println("5. Exit");
            System.out.print("Enter choice: ");
            int ch = sc.nextInt();

            switch (ch) {
                case 1 -> {
                    System.out.print("Enter Name: ");
                    String name = sc.next();
                    System.out.print("Enter Department: ");
                    String dept = sc.next();
                    System.out.print("Enter Salary: ");
                    double sal = sc.nextDouble();
                    controller.addEmployee(name, dept, sal);
                }
                case 2 -> controller.showAllEmployees();
                case 3 -> {
                    System.out.print("Enter Employee ID to Update: ");
                    int id = sc.nextInt();
                    System.out.print("Enter New Name: ");
                    String name = sc.next();
                    System.out.print("Enter New Department: ");
                    String dept = sc.next();
                    System.out.print("Enter New Salary: ");
                    double sal = sc.nextDouble();
                    controller.updateEmployee(id, name, dept, sal);
                }
                case 4 -> {
                    System.out.print("Enter Employee ID to Delete: ");
                    int id = sc.nextInt();
                    controller.deleteEmployee(id);
                }
                case 5 -> {
                    System.out.println("Exiting... Goodbye!");
                    System.exit(0);
                }
                default -> System.out.println("Invalid choice!");
            }
        }
    }
}
