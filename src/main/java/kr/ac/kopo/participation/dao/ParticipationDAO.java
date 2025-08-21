package kr.ac.kopo.participation.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.participation.vo.ParticipationVO;

@Repository
public class ParticipationDAO {

    @Autowired
    private SqlSessionTemplate sqlSessionTemplate;

    // 센터/날짜별 예약 현황 조회
    public List<ParticipationVO> getReservations(int centerNo, String reserveDate) {
        Map<String, Object> params = new HashMap<>();
        params.put("centerNo", centerNo);
        params.put("reserveDate", reserveDate);
        return sqlSessionTemplate.selectList("participation.dao.ParticipationDAO.reservation", params);
    }

    
    // 월별 예약 데이터 조회
    public List<ParticipationVO> selectMonth(String date) {
        return sqlSessionTemplate.selectList("participation.dao.ParticipationDAO.reservation", date);
    }
    
    public void reserve(int centerNo, Long userNo, int bloodTypeNo, String reserveTime, String reserveDate) {
        Map<String, Object> params = new HashMap<>();
        params.put("centerNo", centerNo);
        params.put("userNo", userNo);
        params.put("bloodTypeNo", bloodTypeNo);
        params.put("reserveTime", reserveTime);
        params.put("reserveDate", reserveDate);
        sqlSessionTemplate.insert("participation.dao.ParticipationDAO.reserve", params);
    }
}