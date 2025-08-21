package kr.ac.kopo.participation.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import java.util.Date;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class BloodDonationTypeVO {
	
	private int bloodTypeNo;
    private String bloodTypeName;
    private int durationMin;
    private int amountMl;
	
}
