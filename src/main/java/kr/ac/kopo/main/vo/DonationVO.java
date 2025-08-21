package kr.ac.kopo.main.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class DonationVO {
	
	private String bloodDonationTypeNo; // 헌혈 종류
	private Long   count;               // 종류별 합

}
