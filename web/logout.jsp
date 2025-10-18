<%-- 
    Document   : logout
    Created on : 29 Apr 2025, 4:39:08 PM
    Author     : Mmaga
--%>

<<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate the current session if one exists
    session.invalidate();

    // Redirect to the login page
    response.sendRedirect(request.getContextPath() + "/login.jsp");
%>

