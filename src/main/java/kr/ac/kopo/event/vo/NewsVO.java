package kr.ac.kopo.event.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class NewsVO {
	
	private Long   newsNo;    // 뉴스 번호
	private String title;     // 뉴스 제목
	private String link;      // 뉴스 주소
	private String pubDate;  // 작성일
	private String source;    // 뉴스사

}
