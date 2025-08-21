package kr.ac.kopo.main.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.ac.kopo.main.dao.MainDAO;
import kr.ac.kopo.main.vo.BloodVO;
import kr.ac.kopo.main.vo.DonationVO;
import kr.ac.kopo.main.vo.ReservationVO;

@Service
public class MainService {
    @Autowired
    private MainDAO mainDao;

    public List<BloodVO> main() {
        return mainDao.main();
    }
    
    public List<DonationVO> getDonationCount(Long userNo) {
        return mainDao.selectDonationCount(userNo);
    }

    public List<ReservationVO> getMyReservation(Long userNo) {
        return mainDao.selectMyReservation(userNo);
    }
}