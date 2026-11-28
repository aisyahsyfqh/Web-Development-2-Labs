package com.lab.controller;

import com.lab.bean.SubjectBean;
import com.lab.bean.StudentBean;
import com.lab.dao.SubjectDAO;

import java.io.IOException;

import javax.servlet.ServletException;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class SubjectServlet extends HttpServlet {

    private SubjectDAO subjectDAO =
            new SubjectDAO();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String action =
                request.getParameter("action");

        HttpSession session =
                request.getSession(false);

        StudentBean user =
                (StudentBean)
                        session.getAttribute("loggedUser");

        String matricNo =
                user.getMatricNo();

        // ADD SUBJECT
        if ("add".equals(action)) {

            SubjectBean subject =
                    new SubjectBean();

            subject.setMatricNo(matricNo);

            subject.setSubjectCode(
                    request.getParameter("subjectCode")
            );

            subject.setSubjectName(
                    request.getParameter("subjectName")
            );

            subjectDAO.addSubject(subject);

            response.sendRedirect(
                    "viewSubjects.jsp"
            );
        }

        // UPDATE SUBJECT
        else if ("update".equals(action)) {

            SubjectBean subject =
                    new SubjectBean();

            subject.setId(
                    Integer.parseInt(
                            request.getParameter("id")
                    )
            );

            subject.setSubjectCode(
                    request.getParameter("subjectCode")
            );

            subject.setSubjectName(
                    request.getParameter("subjectName")
            );

            subjectDAO.updateSubject(subject);

            response.sendRedirect(
                    "viewSubjects.jsp"
            );
        }
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String action =
                request.getParameter("action");

        // DELETE SUBJECT
        if ("delete".equals(action)) {

            int id =
                    Integer.parseInt(
                            request.getParameter("id")
                    );

            subjectDAO.deleteSubject(id);

            response.sendRedirect(
                    "viewSubjects.jsp"
            );
        }

        // EDIT SUBJECT
        else if ("edit".equals(action)) {

            int id =
                    Integer.parseInt(
                            request.getParameter("id")
                    );

            SubjectBean subject =
                    subjectDAO.getSubjectById(id);

            request.setAttribute(
                    "subject",
                    subject
            );

            request.getRequestDispatcher(
                    "updateSubject.jsp"
            ).forward(request, response);
        }
    }
}