package kr.ac.kopo.main.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ReservationVO {
	
	private String reserveDate; // 날짜
	private String centerName;  // 센터명
	private Long   bloodTypeNo; // 현혈 타입

}
