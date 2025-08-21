package kr.ac.kopo.costomercenter.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.ac.kopo.costomercenter.dao.BloodQAADAO;
import kr.ac.kopo.costomercenter.vo.BloodQAAVO;


@Service
public class BloodQAAService {
    @Autowired
    private BloodQAADAO bloodQAADAO;

    public List<BloodQAAVO> selectPage(int page, int pageSize) {
        return bloodQAADAO.selectPage(page, pageSize);
    }

    public int getTotalCount() {
        return bloodQAADAO.getTotalCount();
    }

    public BloodQAAVO selectDetail(int questionNo) {
        return bloodQAADAO.selectDetail(questionNo);
    }

    public void insertQna(BloodQAAVO vo) {
    	bloodQAADAO.insertQna(vo);
    }
}
