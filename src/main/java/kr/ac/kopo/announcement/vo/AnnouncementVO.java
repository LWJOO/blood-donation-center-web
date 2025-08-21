package kr.ac.kopo.announcement.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class AnnouncementVO {
	
	private Long noticeNo;     // 공지사항 넘버 (PK)
	private String title;      // 공지사항 제목
	private String content;    // 공지사항 내용
	private String writeTime;  // 작성 시간
	private Long writerNo;     // 작성자 넘버

}
