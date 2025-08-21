package kr.ac.kopo.event.controller;

import java.io.File;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import kr.ac.kopo.event.service.EventService;
import kr.ac.kopo.event.vo.EventProductVO;
import kr.ac.kopo.event.vo.EventVO;
import kr.ac.kopo.event.vo.NewsVO;
import kr.ac.kopo.login.vo.MemberVO;
import lombok.Data;

@Controller
public class EventController {
	
	@Autowired
    private EventService eventService;
	
	@GetMapping("/event/event")
	public void eventList(Model model) {
        List<EventVO> eventList = eventService.getInProgressEvents();
        model.addAttribute("eventList", eventList);
    }	
	
	@GetMapping("/event/detail")
	public String eventDetail(@RequestParam("no") int no, Model model, HttpSession session) {
		EventVO eventData = eventService.getEvent(no);
		List<EventProductVO> eventProducts = eventService.getProducts(no);
		
		MemberVO loginUser = (MemberVO) session.getAttribute("memberVO");
	    Long userNo = (loginUser != null) ? loginUser.getUserNo() : null;
	    boolean condition = true;
	    if(userNo != null) {
	    	condition = eventService.getcondition(userNo, eventData.getCondStartDate(), eventData.getCondEndDate());
	    }	     
		model.addAttribute("eventList", eventData);
		model.addAttribute("eventProducts", eventProducts);	
		model.addAttribute(condition);
		return "event/eventDetail";
	}
	
	@PostMapping("/event/apply")
	public String applyEvent(
	        @RequestParam("eventNo") Long eventNo,
	        @RequestParam("userNo") Long userNo,
	        @RequestParam("condNo") Long condNo,
	        RedirectAttributes redirectAttributes) {
	    try {
	        eventService.applyEvent(eventNo, userNo, condNo);
	        redirectAttributes.addFlashAttribute("msg", "이벤트 응모가 완료되었습니다!");
	    } catch (org.springframework.dao.DuplicateKeyException e) {
	        // PK 중복: 이미 응모한 경우
	        redirectAttributes.addFlashAttribute("msg", "이미 응모하셨습니다.");
	    } catch (Exception e) {
	        redirectAttributes.addFlashAttribute("msg", "응모 처리 중 문제가 발생했습니다.");
	    }
	    // 상세로 이동 (이벤트 번호 유지)
	    return "redirect:/event/detail?no=" + eventNo;
	}
	
	@GetMapping("/event/news")
	public void newsList(@RequestParam(name="page", defaultValue="1") int page, Model model) {
        int pageSize = 10;
        List<NewsVO> newsList = eventService.selectPage(page, pageSize);
        int totalCount = eventService.countAll();
        int totalPages = (int)Math.ceil((double)totalCount / pageSize);

        model.addAttribute("newsList", newsList);
        model.addAttribute("page", page);
        model.addAttribute("totalPages", totalPages);
    }
	
	// 이벤트 작성 페이지 보여주기
    @GetMapping("/event/write")
    public String eventWriteForm(HttpSession session, Model model) {
        return "event/write";
    }

    // 이벤트 등록 처리
    @PostMapping("/event/write")
    public String eventWrite(
		@RequestParam("thumbnail") MultipartFile thumbnail,
	    @RequestParam("images") MultipartFile images,
	    @RequestParam("title") String title,
	    @RequestParam("content") String content,
	    @RequestParam("writerNo") Long writerNo,
	    @RequestParam("eventStartDate") String eventStartDate,
	    @RequestParam("eventEndDate") String eventEndDate,
	    @RequestParam("condStartDate") String condStartDate,
	    @RequestParam("condEndDate") String condEndDate,
	    @RequestParam(value = "eventProducts", required = false) List<String> eventProductNames,
        HttpServletRequest request,
        HttpSession session
    ) throws Exception {
    	EventVO event = new EventVO();
        event.setTitle(title);
        event.setContent(content);
        event.setWriterNo(writerNo);
        event.setEventStartDate(eventStartDate);
        event.setEventEndDate(eventEndDate);
        event.setCondStartDate(condStartDate);
        event.setCondEndDate(condEndDate);

        String uploadDir = request.getSession().getServletContext().getRealPath("/resources/images/event/"
        		+ "");
        File dir = new File(uploadDir);
        if (!dir.exists()) dir.mkdirs();

        String thunbFile = UUID.randomUUID() + "_" + thumbnail.getOriginalFilename();
        String imgFile = UUID.randomUUID() + "_" + images.getOriginalFilename();
        thumbnail.transferTo(new File(dir, thunbFile));
        images.transferTo(new File(dir, imgFile));

        event.setThunbnailPath("/resources/images/event/" + thunbFile);
        event.setImagePath("/resources/images/event/" + imgFile);

        eventService.writeEvent(event);
        if(eventProductNames != null) {
            for(String productName : eventProductNames) {
                eventService.registerEventProduct(productName);
            }
        }
        return "redirect:/event/event";
    }
    
    @GetMapping("/event/newswrite")
    public void newsWriteForm() {
    }
    
    @PostMapping("/event/newswrite")
    public String newsWrite(
    		@RequestParam("title")   String title,
    	    @RequestParam("link")    String link,
    	    @RequestParam("source")  String source,
    	    @RequestParam("pubDate") String pubDate
    	    ) {
    	NewsVO news = new NewsVO();
    	news.setTitle(title);
    	news.setLink(link);
    	news.setSource(source);
    	news.setPubDate(pubDate);
    	
    	eventService.writeNews(news);
    	
    	return "redirect:/event/news";
    }
}
