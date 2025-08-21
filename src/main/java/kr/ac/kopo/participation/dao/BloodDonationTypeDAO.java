package kr.ac.kopo.participation.dao;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.participation.vo.BloodCenterVO;
import kr.ac.kopo.participation.vo.BloodDonationTypeVO;
import kr.ac.kopo.participation.vo.ParticipationVO;

@Repository
public class BloodDonationTypeDAO {
    @Autowired
    private SqlSessionTemplate sqlSessionTemplate;

    public List<BloodDonationTypeVO> selectAllTypes() {
        return sqlSessionTemplate.selectList("participation.dao.BloodDonationTypeDAO.selectAllTypes");
    } 

}
