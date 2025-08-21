package kr.ac.kopo.event.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.event.vo.EventProductVO;
import kr.ac.kopo.event.vo.EventVO;

@Repository
public class EventDAO {

    @Autowired
    private SqlSessionTemplate sqlSessionTemplate;

    public List<EventVO> eventList() {
        return sqlSessionTemplate.selectList("event.dao.EventDAO.eventList");
    }
    
    public EventVO eventDetail(int no) {
    	return sqlSessionTemplate.selectOne("event.dao.EventDAO.eventOne", no);
    }
    
    public List<EventProductVO> eventProducts(int no) {
    	return sqlSessionTemplate.selectList("event.dao.EventDAO.eventProducts", no);
    }
    
    public void insertEventApply(Long eventNo, Long userNo, Long condNo) {
        Map<String, Object> params = new HashMap<>();
        params.put("eventNo", eventNo);
        params.put("userNo", userNo);
        params.put("condNo", condNo);
        sqlSessionTemplate.insert("event.dao.EventDAO.insertEventApply", params);
    }
    
    public int insertEvent(EventVO event) {
        return sqlSessionTemplate.insert("event.dao.EventDAO.insertEvent", event);
    }
    
    public void insertEventProduct(String product) {
    	sqlSessionTemplate.insert("event.dao.EventDAO.insertEventProduct", product);
    }
    
    public boolean getcondition(Long userNo, String start, String end) {
    	Map<String, Object> params = new HashMap<>();
        params.put("userNo",    userNo);
        params.put("startDate", start );
        params.put("endDate",   end   );
    	String data = sqlSessionTemplate.selectOne("event.dao.EventDAO.selectdonation", params);
    	if(data == null) {
    		return true;
    	}
    	return false;
    }
}
