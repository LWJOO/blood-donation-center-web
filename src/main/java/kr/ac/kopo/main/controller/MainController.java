package kr.ac.kopo.main.controller;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import kr.ac.kopo.login.service.LoginService;
import kr.ac.kopo.login.vo.MemberVO;
import kr.ac.kopo.main.service.MainService;
import kr.ac.kopo.main.vo.BloodVO;
import kr.ac.kopo.main.vo.DonationVO;
import kr.ac.kopo.main.vo.ReservationVO;


@Controller
public class MainController {
	
	@Autowired
	private MainService mainService;

	@Autowired
	private LoginService memberService;

	@GetMapping({"/", "/main"})
	public String announcement(Model model) {

	    List<BloodVO> bloodList = mainService.main();

	    Map<Long, Map<String, Integer>> stockMap = new HashMap<>();
	    Map<Long, String> bloodTypeNames = new HashMap<>();
	    bloodTypeNames.put(1L, "A형");
	    bloodTypeNames.put(2L, "B형");
	    bloodTypeNames.put(3L, "O형");
	    bloodTypeNames.put(4L, "AB형");

	    List<Long> bloodTypeNos = Arrays.asList(1L, 2L, 3L, 4L);

	    if (bloodList != null && !bloodList.isEmpty()) {
	        for (BloodVO vo : bloodList) {
	            Long typeNo = vo.getBloodTypeNo();
	            String productType = vo.getProductType();
	            Integer cnt = Integer.parseInt(vo.getAvailableCnt());
	            stockMap.computeIfAbsent(typeNo, k -> new HashMap<>()).put(productType, cnt);
	        }

	        String logDate = bloodList.get(0).getLogDate(); // 첫 번째 데이터 날짜 사용
	        model.addAttribute("stockLogDate", logDate);
	    } else {
	        // 데이터 없을 때 기본값 설정
	        model.addAttribute("stockLogDate", "데이터 없음");
	        for (Long typeNo : bloodTypeNos) {
	            stockMap.put(typeNo, new HashMap<>());
	            stockMap.get(typeNo).put("전혈", 0);
	            stockMap.get(typeNo).put("혈소판", 0);
	        }
	    }

	    model.addAttribute("stockMap", stockMap);
	    model.addAttribute("bloodTypeNos", bloodTypeNos);
	    model.addAttribute("bloodTypeNames", bloodTypeNames);

	    return "index";
	}
		

	@GetMapping("/mypage")
    public String mypage(HttpSession session, Model model) {
		MemberVO vo = (MemberVO) session.getAttribute("memberVO");
		if(vo == null) {
            return "redirect:/login"; // 로그인 필요
        }
		Long userNo = vo.getUserNo();        

        List<DonationVO> donationList = mainService.getDonationCount(userNo);
        List<ReservationVO> reservationList = mainService.getMyReservation(userNo);

        model.addAttribute("donationList", donationList);
        model.addAttribute("reservationList", reservationList);
        
        return "/mypage"; // mypageMain.jsp
    }
	
	
	@GetMapping("/checkpw")
	public void checkPW() {
		
	}
	@PostMapping("/checkpw")
	public String checkPassword(@RequestParam("password") String password, HttpSession session, Model model) {
	    MemberVO member = (MemberVO) session.getAttribute("memberVO");
	    if (password.equals(member.getPassword())) {
	        return "redirect:/myinfo";
	    } else {
	        model.addAttribute("errorMsg", "비밀번호가 일치하지 않습니다.");
	        return "/checkpw";
	    }
	}
	
	@GetMapping("/myinfo")
	public void myinfo() {
		
	}
	
	@PostMapping("/modify")
	public String memberModify(MemberVO vo, HttpSession session) {
	    // id, ssnFront, ssnBack, bloodTypeNo는 read-only지만 vo객체 내에 존재
	    Long userNo = ((MemberVO)session.getAttribute("memberVO")).getUserNo();
	    vo.setUserNo(userNo); // 세션에서 userNo만 보장적으로 설정

	    memberService.updateMember(vo); // Service→DAO에서 해당 userNo에 대해 UPDATE

	    session.setAttribute("memberVO", vo); // 세션 정보도 갱신
	    return "redirect:/mypage";
	}

}
