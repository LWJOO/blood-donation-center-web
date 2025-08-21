package kr.ac.kopo.costomercenter.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.ac.kopo.costomercenter.dao.BloodFAQDAO;
import kr.ac.kopo.costomercenter.vo.BloodFAQVO;
import kr.ac.kopo.participation.dao.BloodCenterDAO;
import kr.ac.kopo.participation.dao.ParticipationDAO;
import kr.ac.kopo.participation.dao.SurveyDAO;
import kr.ac.kopo.participation.vo.BloodCenterVO;
import kr.ac.kopo.participation.vo.ParticipationVO;
import kr.ac.kopo.participation.vo.SurveyVO;

@Service
public class BloodFAQService {
    @Autowired
    private BloodFAQDAO bloodFAQDao;

    public List<BloodFAQVO> selectpage(int page) {
        return bloodFAQDao.selectPage(page);
    }

    public int getTotalCount() {
        return bloodFAQDao.getTotalCount();
    }
}