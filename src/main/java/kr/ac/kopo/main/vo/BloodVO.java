package kr.ac.kopo.main.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class BloodVO {
	
	private String logDate;      // 날짜
	private Long   bloodTypeNo;  // 혈액형 타입
	private String productType;  // 혈액 구분
	private String availableCnt; // 혈액팩 개수

}
