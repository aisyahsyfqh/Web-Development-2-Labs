<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="com.lab.bean.SubjectBean"%>
<%@page import="com.lab.bean.StudentBean"%>
<%@page import="com.lab.dao.SubjectDAO"%>

<!DOCTYPE html>

<html>

    <head>

        <title>View Subjects</title>

    </head>

    <body>

        <%

            StudentBean user
                    = (StudentBean) session.getAttribute(
                            "loggedUser"
                    );

            if (user == null) {

                response.sendRedirect(
                        "login.html"
                );

                return;
            }

            SubjectDAO dao
                    = new SubjectDAO();

            List<SubjectBean> subjectList
                    = dao.getAllSubjects(
                            user.getMatricNo()
                    );

        %>

        <h2>Registered Subjects</h2>

        <table border="1" cellpadding="10">

            <tr>

                <th>ID</th>
                <th>Subject Code</th>
                <th>Subject Name</th>
                <th>Action</th>

            </tr>

            <%    for (SubjectBean subject : subjectList) {

            %>

            <tr>

                <td>
                    <%= subject.getId()%>
                </td>

                <td>
                    <%= subject.getSubjectCode()%>
                </td>

                <td>
                    <%= subject.getSubjectName()%>
                </td>

                <td>

                    <a href="SubjectServlet?action=edit&id=<%= subject.getId()%>">

                        Edit

                    </a>

                    |

                    <a href="SubjectServlet?action=delete&id=<%= subject.getId()%>">

                        Delete

                    </a>

                </td>

            </tr>

            <%

                }

            %>

        </table>

        <br>

        <a href="registerSubject.jsp">

            Add New Subject

        </a>

        <br><br>

        <a href="dashboard.jsp">

            Back to Dashboard

        </a>

    </body>
</html>