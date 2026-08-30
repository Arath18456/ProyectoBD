<%

if(session.getAttribute("id_usuario") == null){

    response.sendRedirect("index.jsp");

    return;

}

%>