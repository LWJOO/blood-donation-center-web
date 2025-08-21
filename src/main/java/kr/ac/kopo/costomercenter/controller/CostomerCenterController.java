package kr.ac.kopo.costomercenter.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import kr.ac.kopo.costomercenter.service.BloodFAQService;
import kr.ac.kopo.costomercenter.service.BloodQAAService;
import kr.ac.kopo.costomercenter.vo.BloodFAQVO;
import kr.ac.kopo.costomercenter.vo.BloodQAAVO;

@Controller
public class CostomerCenterController {
	
	@Autowired
	private BloodFAQService bloodFAQService;

	@Autowired
    private BloodQAAService bloodQAAServce;

    @GetMapping("/costomercenter/qanda")
    public String qanda(
        @RequestParam(name = "page", defaultValue = "1") int page,
        Model model
    ) {
        int pageSize = 8;
        List<BloodQAAVO> qaaList = bloodQAAServce.selectPage(page, pageSize);
        int totalCount = bloodQAAServce.getTotalCount();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);

        model.addAttribute("qaaList", qaaList);
        model.addAttribute("page", page);
        model.addAttribute("totalPages", totalPages);

        return "costomercenter/qanda";
    }

    @GetMapping("/costomercenter/qanda/detail")
    public String qandaDetail(@RequestParam("no") int questionNo, Model model) {
        BloodQAAVO qaa = bloodQAAServce.selectDetail(questionNo);
        model.addAttribute("qaa", qaa);
        return "costomercenter/qandaDetail";
    }
	
	@GetMapping("/costomercenter/frequently")
	public String FandQ(@RequestParam(name = "page", defaultValue = "1") int page, Model model) {
	    
	    // FAQ 목록 조회
	    List<BloodFAQVO> faqList = bloodFAQService.selectpage(page);
	    model.addAttribute("faqList", faqList);
	    
	    // 페이징 정보 계산
	    int totalCount = bloodFAQService.getTotalCount();
	    int pageSize = 8;
	    int totalPages = (int) Math.ceil((double) totalCount / pageSize);
	    
	    // 페이징 정보 전달
	    model.addAttribute("page", page);
	    model.addAttribute("totalPages", totalPages);
	    
	    return "costomercenter/frequently"; // ⭐ 같은 페이지로 반환
	}
	
	@GetMapping("/costomercenter/qanda/write")
	public String qandaWrite() {
		return "costomercenter/qandaWrite";
	}
	
	@PostMapping("/costomercenter/qanda/write")
	public String qandaWrite(
			@RequestParam("writerNo") Long writerNo,
		    @RequestParam("title") String title,
		    @RequestParam("content") String content,
		    Model model) {
		BloodQAAVO vo = new BloodQAAVO();
	    vo.setWriterNo(writerNo);
	    vo.setTitle(title);
	    vo.setContent(content);
	    bloodQAAServce.insertQna(vo);

		return "redirect:/costomercenter/qanda/detail?no=" + vo.getQuestionNo();
	}
}
