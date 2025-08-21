package kr.ac.kopo.login.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.ac.kopo.login.dao.MemberDAO;
import kr.ac.kopo.login.vo.MemberVO;

@Service
public class LoginService {
    @Autowired
    private MemberDAO memberDao;

    public void signup(MemberVO data) {
        memberDao.signup(data);
    }
    
    public MemberVO login(MemberVO data) {
    	return memberDao.login(data);
    }
    
    public void updateMember(MemberVO data) {
    	memberDao.update(data);
    }

}