package kr.ac.kopo.announcement.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import kr.ac.kopo.announcement.service.AnnouncementService;
import kr.ac.kopo.announcement.vo.AnnouncementVO;

@Controller
public class AnnouncementController {
	
	@Autowired
    private AnnouncementService announcementService;

	@GetMapping("/announcement/announcement")
	public void announcement(@RequestParam(name="page", defaultValue="1") int page,
	    Model model
	) {
		int pageSize = 10;
		List<AnnouncementVO> noticeList = announcementService.selectPage(page, pageSize);
		int totalCount = announcementService.countAll();
		int totalPages = (int)Math.ceil((double)totalCount / pageSize);
		
		model.addAttribute("noticeList", noticeList);
		model.addAttribute("page", page);
		model.addAttribute("totalPages", totalPages);
	}
	
	// 공지사항 상세
	@GetMapping("/announcement/detail")
	public String detail(@RequestParam("no") Long no, Model model) {
		AnnouncementVO notice = announcementService.selectDetail(no);
		model.addAttribute("notice", notice);
		return "announcement/announcementDetail";
	}
	
	@GetMapping("/announcement/write")
	public String announcementWriteForm() {
		return "/announcement/announcementwrite";
	}
	
	@PostMapping("/announcement/write")
	public String announcementWrite(
			@RequestParam("title")    String title,
			@RequestParam("content")  String content,
    	    @RequestParam("writerNo") Long   writerNo
			) {
		AnnouncementVO ann = new AnnouncementVO();
		ann.setTitle(title);
		content = content.replace("\r\n", "<br/>");
		ann.setContent(content);
		ann.setWriterNo(writerNo);
		
		announcementService.insertAnnouncement(ann);
		
		return "redirect:/announcement/announcement";
	}
}
