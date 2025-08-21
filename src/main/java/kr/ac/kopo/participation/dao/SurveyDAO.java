package kr.ac.kopo.participation.dao;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.participation.vo.SurveyVO;

@Repository
public class SurveyDAO {
	
	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;
	
	public void insertSurvey(SurveyVO survey) {
        sqlSessionTemplate.insert("participation.dao.SurveyDAO.insertSurvey", survey);
    }

}
