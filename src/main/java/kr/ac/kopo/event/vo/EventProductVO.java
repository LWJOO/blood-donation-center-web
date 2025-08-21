package kr.ac.kopo.event.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class EventProductVO {
	
	private Long   eventProductNo;  // 이벤트 상품 넘버 (PK)
	private Long   eventNo;         // 이벤트 넘버     (FK)
	private String productName;    // 이벤트 상품명

}
