package kr.ac.kopo.login.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class MemberVO {
	
	private Long userNo;           // 유저 넘버 (PK)
	private String name;           // 이름
	private Long userTypeNo;       // 유저 구분 번호 (FK)
	private String phone;          // 전화번호
	private String email;          // 이메일
	private String ssnFront;       // 주민번호 앞 6자리
	private String ssnBack;        // 주민번호 뒤 7자리
	private String id;             // 아이디
	private String password;       // 비밀번호
	private String address;        // 주소
	private Long bloodTypeNo;      // 혈액형 번호 (FK)
	private Double weight;         // 몸무게(kg)
	private Double height;         // 키(cm)
}
