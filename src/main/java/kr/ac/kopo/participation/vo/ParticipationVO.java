package kr.ac.kopo.participation.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ParticipationVO {
	
    private int reservationNo;    // 예약번호 (PK)
    private int userNo;           // 예약자(회원) 번호
    private int centerNo;         // 헌혈의 집 번호
    private int bloodTypeNo;      // 헌혈 종류 번호
    private String reserveTime;   // 예약 시간 (예: "09:30")
    private String reserveDate;   // 예약 날짜
    private int seatNo;           // 좌석 번호
    private int seatCount;        // 헌혈집 센터 좌석개수

}
