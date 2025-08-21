package kr.ac.kopo.bloodinfo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class BloodInfoController {
	
	@GetMapping("/bloodinfo/knowledge")
	public void knowledge() {
	}
	
	@GetMapping("/bloodinfo/need")
	public void need() {
	}
	
	@GetMapping("/bloodinfo/kind")
	public void kind() {
	}
	
	@GetMapping("/bloodinfo/info")
	public void info() {
	}
}
