package kr.ac.kopo.costomercenter.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.costomercenter.vo.BloodQAAVO;

@Repository
public class BloodQAADAO {

    @Autowired
    private SqlSessionTemplate sqlSessionTemplate;

    public List<BloodQAAVO> selectPage(int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        Map<String, Object> params = new HashMap<>();
        params.put("offset", offset);
        params.put("limit", pageSize);
        return sqlSessionTemplate.selectList("participation.dao.BloodQAADAO.qaaList", params);
    }

    public int getTotalCount() {
        return sqlSessionTemplate.selectOne("participation.dao.BloodQAADAO.qaaCount");
    }

    public BloodQAAVO selectDetail(int questionNo) {
        return sqlSessionTemplate.selectOne("participation.dao.BloodQAADAO.qaaDetail", questionNo);
    }
    
    public void insertQna(BloodQAAVO vo) {
    	sqlSessionTemplate.insert("participation.dao.BloodQAADAO.insertQna",vo);
    }
}
