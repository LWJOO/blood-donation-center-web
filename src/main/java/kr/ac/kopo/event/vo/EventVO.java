package kr.ac.kopo.event.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class EventVO {
	
	private Long   eventNo;         // 이벤트 넘버 (PK)
	private String imagePath;       // 이벤트 이미지 주소
	private String thunbnailPath;   // 이벤트 썸네일 주소
	private String title;           // 이벤트 제목
	private String content;         // 이벤트 내용
	private Long   writerNo;        // 작성자 넘버
	private String eventStartDate;  // 이벤트 시작일
	private String eventEndDate;    // 이벤트 종료일
	private String condStartDate;   // 참여 조건 시작일
	private String condEndDate;     // 참여 조건 종료일
}
