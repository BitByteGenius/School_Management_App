String getDashboardRoute(String role) {
  switch (role) {
    case "admin":
      return "/admin_dashboard";
    case "teacher":
      return "/teacher_dashboard";
    case "student":
      return "/student_dashboard";
    default:
      return "/login";
  }
}