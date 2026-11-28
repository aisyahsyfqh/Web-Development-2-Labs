package com.lab.controller;

import com.lab.bean.Employee;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/PayrollServlet")

public class PayrollServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Create list
        List<Employee> employeeList = new ArrayList<>();

        // Employee 1
        Employee e1 = new Employee();
        e1.setEmpId("E001");
        e1.setName("Ali Ahmad");
        e1.setDepartment("IT");
        e1.setBasicSalary(4500);

        // Employee 2
        Employee e2 = new Employee();
        e2.setEmpId("E002");
        e2.setName("Siti Nur");
        e2.setDepartment("HR");
        e2.setBasicSalary(2800);

        // Employee 3
        Employee e3 = new Employee();
        e3.setEmpId("E003");
        e3.setName("John Tan");
        e3.setDepartment("Finance");
        e3.setBasicSalary(5200);

        // Employee 4
        Employee e4 = new Employee();
        e4.setEmpId("E004");
        e4.setName("Muthu Kumar");
        e4.setDepartment("Marketing");
        e4.setBasicSalary(2500);

        // Employee 5
        Employee e5 = new Employee();
        e5.setEmpId("E005");
        e5.setName("Aina Sofea");
        e5.setDepartment("Admin");
        e5.setBasicSalary(3200);

        // Add into list
        employeeList.add(e1);
        employeeList.add(e2);
        employeeList.add(e3);
        employeeList.add(e4);
        employeeList.add(e5);

        // Share data with JSP
        request.setAttribute("employeeList", employeeList);

        // Forward to JSP
        RequestDispatcher rd =
                request.getRequestDispatcher("payroll_view.jsp");

        rd.forward(request, response);
    }
}