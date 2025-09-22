package vn.iotstar.contentmanager.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AuthController {

    @GetMapping("/login")
    public String showLoginForm() {
        // Trả về tên của file view (login.jsp)
        // ViewResolver sẽ tự động thêm prefix và suffix
        // -> /WEB-INF/views/login.jsp
        return "login";
    }
}