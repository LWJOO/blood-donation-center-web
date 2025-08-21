package kr.ac.kopo.announcement.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.announcement.vo.AnnouncementVO;
import kr.ac.kopo.event.vo.EventProductVO;
import kr.ac.kopo.event.vo.EventVO;

@Repository
public class AnnouncementDAO {

	@Autowired
    private SqlSessionTemplate sqlSessionTemplate;

    public List<AnnouncementVO> selectPage(int offset, int limit) {
        Map<String, Integer> param = new HashMap<>();
        param.put("offset", offset);
        param.put("limit", limit);
        return sqlSessionTemplate.selectList("event.dao.AnnouncementDAO.noticeListPage", param);
    }

    public int countAll() {
        return sqlSessionTemplate.selectOne("event.dao.AnnouncementDAO.noticeTotalCount");
    }

    public AnnouncementVO selectDetail(Long noticeNo) {
        return sqlSessionTemplate.selectOne("event.dao.AnnouncementDAO.noticeDetail", noticeNo);
    }
    
    public void insertAnnouncement(AnnouncementVO ann) {
    	sqlSessionTemplate.insert("event.dao.AnnouncementDAO.insertAnnouncement", ann);
    }

}
