package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class index_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <title>Banking Management System</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"style.css\">\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    ");
      org.apache.jasper.runtime.JspRuntimeLibrary.include(request, response, "header.jsp", out, false);
      out.write("\n");
      out.write("    <div class=\"main-content\">\n");
      out.write("        <h1>Welcome to Secure Bank</h1>\n");
      out.write("        <h2>Anywhere, Anytime Banking</h2>\n");
      out.write("        <p>\n");
      out.write("            Manage your money securely and easily with our Secure Bank.\n");
      out.write("            From checking balances to transferring funds, everything is just one click away.\n");
      out.write("            Experience a new standard of financial freedom with our intuitive and powerful online banking platform.\n");
      out.write("        </p>\n");
      out.write("        <hr>\n");
      out.write("        <h3>Key Features</h3>\n");
      out.write("        <ul>\n");
      out.write("            <li>\n");
      out.write("                <strong>24/7 Account Access:</strong> View your balances, manage transactions, and monitor your accounts anytime, from any device.\n");
      out.write("            </li>\n");
      out.write("            <li>\n");
      out.write("                <strong>Instant Fund Transfers:</strong> Send money to friends and family with just a few clicks, or set up recurring payments for bills.\n");
      out.write("            </li>\n");
      out.write("            <li>\n");
      out.write("                <strong>Comprehensive Transaction History:</strong> Keep track of your spending with a detailed history of all your transactions, easily filterable by date and type.\n");
      out.write("            </li>\n");
      out.write("        </ul>\n");
      out.write("        <hr>\n");
      out.write("        <h3>Our Commitment to Security</h3>\n");
      out.write("        <p>\n");
      out.write("            Your financial security is our top priority. We use advanced encryption protocols and multi-factor authentication to ensure your data and transactions are always protected. Our team works tirelessly to monitor for fraudulent activity, giving you peace of mind with every transaction.\n");
      out.write("        </p>\n");
      out.write("    </div>\n");
      out.write("    ");
      org.apache.jasper.runtime.JspRuntimeLibrary.include(request, response, "footer.jsp", out, false);
      out.write("\n");
      out.write("</body>\n");
      out.write("</html>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
