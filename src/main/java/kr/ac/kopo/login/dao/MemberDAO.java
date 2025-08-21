package kr.ac.kopo.login.dao;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;


import kr.ac.kopo.login.vo.MemberVO;

@Repository
public class MemberDAO {
	
	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;
	
	public void signup(MemberVO data) {
		sqlSessionTemplate.insert("login.dao.MemberDAO.join", data);
	}
	
	public MemberVO login(MemberVO data) {
		return sqlSessionTemplate.selectOne("login.dao.MemberDAO.login", data);
	}
	
	public void update(MemberVO data) {
		sqlSessionTemplate.update("login.dao.MemberDAO.update", data);
	}

}
