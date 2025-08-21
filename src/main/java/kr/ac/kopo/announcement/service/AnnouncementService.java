package kr.ac.kopo.announcement.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.ac.kopo.announcement.dao.AnnouncementDAO;
import kr.ac.kopo.announcement.vo.AnnouncementVO;

@Service
public class AnnouncementService {

	@Autowired
    private AnnouncementDAO announcementDAO;

    public List<AnnouncementVO> selectPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return announcementDAO.selectPage(offset, pageSize);
    }

    public int countAll() {
        return announcementDAO.countAll();
    }

    public AnnouncementVO selectDetail(Long noticeNo) {
        return announcementDAO.selectDetail(noticeNo);
    }
    
    public void insertAnnouncement(AnnouncementVO ann) {
    	announcementDAO.insertAnnouncement(ann);
    }
}