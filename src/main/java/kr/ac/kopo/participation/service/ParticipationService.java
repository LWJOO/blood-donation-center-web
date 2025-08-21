package kr.ac.kopo.participation.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.ac.kopo.participation.dao.BloodCenterDAO;
import kr.ac.kopo.participation.dao.BloodDonationTypeDAO;
import kr.ac.kopo.participation.dao.ParticipationDAO;
import kr.ac.kopo.participation.dao.SurveyDAO;
import kr.ac.kopo.participation.vo.BloodCenterVO;
import kr.ac.kopo.participation.vo.BloodDonationTypeVO;
import kr.ac.kopo.participation.vo.ParticipationVO;
import kr.ac.kopo.participation.vo.SurveyVO;

@Service
public class ParticipationService {
	
	@Autowired
	private ParticipationDAO participationDao;
	
	@Autowired
    private BloodCenterDAO bloodCenterDao;
	
	@Autowired
    private BloodDonationTypeDAO bloodDonationTypeDao;
	
	@Autowired
	private SurveyDAO surveyDao;
	
	@Transactional
	public List<ParticipationVO> reservation(String date) {
		return participationDao.selectMonth(date);
	}
	
	@Transactional(readOnly = true)
    public List<ParticipationVO> getReservations(int centerNo, String reserveDate) {
        return participationDao.getReservations(centerNo, reserveDate);
    }
	
	public List<BloodCenterVO> getAllCenters() {
        return bloodCenterDao.selectAllCenters();
    }
	
	public List<BloodDonationTypeVO> getAllBloodTypes() {
		return bloodDonationTypeDao.selectAllTypes();
	}

    public List<BloodCenterVO> searchCenters(String query) {
        return bloodCenterDao.searchCenters(query);
    }
    
    public void saveSurvey(SurveyVO survey) {
    	surveyDao.insertSurvey(survey);
    }
    
    public void reserve(int centerNo, Long userNo, int bloodTypeNo, String reserveTime, String reserveDate) {
        participationDao.reserve(centerNo, userNo, bloodTypeNo, reserveTime, reserveDate);
    }
}
