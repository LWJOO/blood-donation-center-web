package kr.ac.kopo.event.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.ac.kopo.event.dao.EventDAO;
import kr.ac.kopo.event.dao.NewsDAO;
import kr.ac.kopo.event.vo.EventProductVO;
import kr.ac.kopo.event.vo.EventVO;
import kr.ac.kopo.event.vo.NewsVO;

@Service
public class EventService {

    @Autowired
    private EventDAO eventDAO;
    
    @Autowired
    private NewsDAO newsDAO;

    public List<EventVO> getInProgressEvents() {
        return eventDAO.eventList();
    }
    public EventVO getEvent(int no) {
    	return eventDAO.eventDetail(no);
    }
    
    public List<EventProductVO> getProducts(int no) {
    	return eventDAO.eventProducts(no);
    }
    
    public void applyEvent(Long eventNo, Long userNo, Long condNo) {
        eventDAO.insertEventApply(eventNo, userNo, condNo);
    }
    
    public List<NewsVO> selectPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return newsDAO.selectPage(offset, pageSize);
    }

    public int countAll() {
        return newsDAO.countAll();
    }
    
    public int writeEvent(EventVO event) {
        return eventDAO.insertEvent(event);
    }
    
    public void registerEventProduct(String product) {
        eventDAO.insertEventProduct(product);
    }
    
    public boolean getcondition(Long userNo, String start, String end) {
    	return eventDAO.getcondition(userNo, start, end);
    }
    
    public void writeNews(NewsVO news) {
    	newsDAO.insertNews(news);
    }
}