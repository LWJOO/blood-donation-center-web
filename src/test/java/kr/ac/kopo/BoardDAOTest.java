package kr.ac.kopo;

import static org.junit.Assert.*;

import java.util.List;

import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;

import kr.ac.kopo.board.dao.BoardDAO;
import kr.ac.kopo.board.dao.BoardDAOImpl;
import kr.ac.kopo.board.vo.BoardVO;

@RunWith(SpringJUnit4ClassRunner.class)
@ContextConfiguration(locations = {"classpath:config/spring/spring-mvc.xml"})
public class BoardDAOTest {
	
	@Autowired
	BoardDAO boardDao;

	@org.junit.Test
	public void 전체글조회테스트() {
		List<BoardVO> list = boardDao.selectBoardAll();
		for(BoardVO board : list) {
			System.out.println(board);
		}
		
	}

}
