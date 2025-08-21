package kr.ac.kopo.participation.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import java.util.Date;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class SurveyVO {
	
	private Long id;
    private String name;
    private String juminFront;
    private String juminBack;
    private String answers;      // JSON 문자열 (CLOB)
    private String details;      // JSON 문자열 (CLOB)
    private String agree;        // 'Y' 또는 'N'
    private String isStudent;    // 'Y' 또는 'N'
    private Date surveyDate;
	
}
