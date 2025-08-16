package servlets;

import beans.Employee;
import dao.EmployeeDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/employeeList")
public class EmployeeListServlet extends HttpServlet {
    private static final int PAGE_SIZE = 5;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String search = request.getParameter("search");
        int page = 1;
        try {
            String pageStr = request.getParameter("page");
            if (pageStr != null) {
                page = Integer.parseInt(pageStr);
            }
        } catch (NumberFormatException e) {
            page = 1;
        }

        try {
            EmployeeDAO employeeDAO = new EmployeeDAO();

            if ("edit".equals(action)) {
                String employeeId = request.getParameter("employeeId");
                Employee employee = employeeDAO.getEmployeeById(employeeId);
                request.setAttribute("employee", employee);
                request.getRequestDispatcher("/edit.jsp").forward(request, response);
                return;
            } else if ("delete".equals(action)) {
                String employeeId = request.getParameter("employeeId");
                employeeDAO.deleteEmployee(employeeId);
            }

            List<Employee> employeeList = employeeDAO.getAllEmployees(page, PAGE_SIZE, search);
            int totalEmployees = employeeDAO.getTotalEmployees(search);
            int totalPages = (int) Math.ceil((double) totalEmployees / PAGE_SIZE);

            request.setAttribute("employeeList", employeeList);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("search", search);
            request.getRequestDispatcher("/list.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Error processing request", e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        EmployeeDAO employeeDAO = new EmployeeDAO();

        try {
            if ("add".equals(action)) {
                Employee employee = new Employee(
                        request.getParameter("employeeId"),
                        request.getParameter("employeeName"),
                        request.getParameter("birthday"),
                        request.getParameter("phoneNumber"),
                        request.getParameter("email")
                );
                employeeDAO.addEmployee(employee);
            } else if ("update".equals(action)) {
                Employee employee = new Employee(
                        request.getParameter("employeeId"),
                        request.getParameter("employeeName"),
                        request.getParameter("birthday"),
                        request.getParameter("phoneNumber"),
                        request.getParameter("email")
                );
                employeeDAO.updateEmployee(employee);
            }
            response.sendRedirect("employeeList");
        } catch (Exception e) {
            throw new ServletException("Error processing request", e);
        }
    }
}