package kr.ac.kopo.costomercenter.dao;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.costomercenter.vo.BloodFAQVO;

@Repository
public class BloodFAQDAO {
	
	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;
	
	public List<BloodFAQVO> selectPage(int page) {
		return sqlSessionTemplate.selectList("participation.dao.BloodFAQDAO.selectpage", page);
	}

	public int getTotalCount() {
		int num = sqlSessionTemplate.selectOne("participation.dao.BloodFAQDAO.getTotalCount");
		System.out.println(num);
		return num;
	}

}
