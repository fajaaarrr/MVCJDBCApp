<%-- 
    Document   : index
    Created on : 11 Dec 2025, 09.25.03
    Author     : FAJAR
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%> 
 
<%-- index.jsp: mengarahkan ke Home melalui redirect sederhana --%> 
<% 
     response.sendRedirect(request.getContextPath() + "/home"); 
%> 
