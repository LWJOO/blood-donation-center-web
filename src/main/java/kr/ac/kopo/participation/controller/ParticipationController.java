package kr.ac.kopo.participation.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import kr.ac.kopo.participation.service.ParticipationService;
import kr.ac.kopo.participation.vo.BloodCenterVO;
import kr.ac.kopo.participation.vo.BloodDonationTypeVO;
import kr.ac.kopo.participation.vo.ParticipationVO;
import kr.ac.kopo.participation.vo.SurveyVO;

@Controller
public class ParticipationController {
	
	@Autowired
	private ParticipationService participationService;

	@GetMapping("/participation/reservation")
	public String reservation(Model model) {
	    List<BloodCenterVO> centerList = participationService.getAllCenters();
	    List<BloodDonationTypeVO> bloodTypeList = participationService.getAllBloodTypes();
	    model.addAttribute("centerList", centerList);
	    model.addAttribute("bloodTypeList", bloodTypeList);
	    return "/participation/reservation";
	}
	
	@GetMapping("/participation/reserve")
	public String reserve(
	    @RequestParam("centerNo") int centerNo,
	    @RequestParam("userNo") Long userNo,
	    @RequestParam("bloodTypeNo") int bloodTypeNo,
	    @RequestParam("reserveTime") String reserveTime,
	    @RequestParam("reserveDate") String reserveDate,
	    Model model
	) {
	    participationService.reserve(centerNo, userNo, bloodTypeNo, reserveTime, reserveDate);
	    return "redirect:/";
	}
	
	@GetMapping("/participation/available")
    @ResponseBody
    public ResponseEntity<List<ParticipationVO>> getAvailability(
        @RequestParam("centerNo") int centerNo,
        @RequestParam("date") String reserveDate
    ) {
        List<ParticipationVO> reservations = participationService.getReservations(centerNo, reserveDate);
        return ResponseEntity.ok(reservations);
    }
	
	@PostMapping("/participation/reservation")
	public void reservation(@RequestParam("date") String date, HttpServletRequest request) {
		List<ParticipationVO> reservation = participationService.reservation(date);
		System.out.println(reservation);
		request.setAttribute("reservation", reservation);
	}
	
	@GetMapping("/participation/questionnaire")
	public void questionnaire() {
	}
	
	
	@GetMapping("/participation/findhouse")
    public String findhouse(HttpServletRequest request) {
        List<BloodCenterVO> centers = participationService.getAllCenters();
        request.setAttribute("centers", centers); // request 영역에 저장
        return "/participation/findhouse"; 
    }
	
	@GetMapping("/participation/dddd")
	public void dddd() {
	}
	
	@PostMapping("/participation/dddd")
	public void dddds(@Valid SurveyVO survey) {
		participationService.saveSurvey(survey);
	}

	// 검색 JSON 응답
	@GetMapping("/participation/search")
	@ResponseBody
	public List<BloodCenterVO> searchCenters(@RequestParam("query") String query) {
	    return participationService.searchCenters(query);
	}
	
}
