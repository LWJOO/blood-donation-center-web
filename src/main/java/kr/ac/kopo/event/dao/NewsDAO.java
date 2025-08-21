package kr.ac.kopo.event.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import kr.ac.kopo.event.vo.NewsVO;

@Repository
public class NewsDAO {
    @Autowired
    private SqlSessionTemplate sqlSessionTemplate;

    public List<NewsVO> selectPage(int offset, int limit) {
        Map<String, Integer> param = new HashMap<>();
        param.put("offset", offset);
        param.put("limit", limit);
        return sqlSessionTemplate.selectList("event.dao.NewsDAO.newsListPage", param);
    }

    public int countAll() {
        return sqlSessionTemplate.selectOne("event.dao.NewsDAO.newsTotalCount");
    }
    
    public void insertNews(NewsVO news) {
    	sqlSessionTemplate.insert("event.dao.NewsDAO.insertNews",news);
    }
}