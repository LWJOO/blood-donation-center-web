package kr.ac.kopo.participation.dao;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.participation.vo.BloodCenterVO;
import kr.ac.kopo.participation.vo.ParticipationVO;

@Repository
public class BloodCenterDAO {
    @Autowired
    private SqlSessionTemplate sqlSessionTemplate;

    public List<BloodCenterVO> selectAllCenters() {
        return sqlSessionTemplate.selectList("selectAllCenters");
    }

    public List<BloodCenterVO> searchCenters(String query) {
        return sqlSessionTemplate.selectList("searchCenters", query);
    }
    
}
