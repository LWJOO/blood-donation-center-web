package kr.ac.kopo.participation.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class BloodCenterVO {
	
	private int bloodCenterId;
    private String centerType;
    private String centerName;
    private String address;
    private String phone;
    private double latitude;
    private double longitude;
    private int seatCount;

}
