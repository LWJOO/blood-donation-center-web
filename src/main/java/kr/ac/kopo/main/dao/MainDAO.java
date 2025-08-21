package kr.ac.kopo.main.dao;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.main.vo.BloodVO;
import kr.ac.kopo.main.vo.DonationVO;
import kr.ac.kopo.main.vo.ReservationVO;

@Repository
public class MainDAO {
	
	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;
	
	public List<BloodVO> main() {
		return sqlSessionTemplate.selectList("main.dao.MainDAO.mains");
	}
	
	public List<DonationVO> selectDonationCount(Long userNo) {
        return sqlSessionTemplate.selectList("main.dao.MainDAO.donationCount", userNo);
    }

    public List<ReservationVO> selectMyReservation(Long userNo) {
        return sqlSessionTemplate.selectList("main.dao.MainDAO.myReservation", userNo);
    }

}
