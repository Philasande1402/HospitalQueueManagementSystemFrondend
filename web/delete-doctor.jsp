<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String doctorId = request.getParameter("id");
%>
<jsp:forward page="/DoctorManagementServlet">
    <jsp:param name="id" value="<%= doctorId %>" />
</jsp:forward>
