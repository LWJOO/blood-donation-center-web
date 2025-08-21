package kr.ac.kopo.login.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import jakarta.servlet.http.HttpSession;
import kr.ac.kopo.login.service.LoginService;
import kr.ac.kopo.login.vo.MemberVO;

@Controller
public class loginController {
	
	@Autowired
	private LoginService LoginService;

	@GetMapping("/login")
	public String login() {
		return "/login/login";
	}
	
	@PostMapping("/login")
	public String login(MemberVO data, HttpSession model) throws Exception {
		MemberVO memberVO = LoginService.login(data);
		
		if(memberVO == null) {
			//로그인 실패
			
			return "redirect:/login";
		}
		//로그인 성공
		System.out.println(memberVO);
		model.setAttribute("memberVO", memberVO);
		return "redirect:/";
	}
	
	@GetMapping("/login/signup")
	public void signup() {
	}
	
	@PostMapping("/login/signup")
	public String signup(MemberVO data) {
		LoginService.signup(data);
		return "redirect:/";
	}
	
	@PostMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/";
	}

}
