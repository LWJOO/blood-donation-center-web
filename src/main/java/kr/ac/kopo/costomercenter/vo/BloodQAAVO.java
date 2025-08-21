package kr.ac.kopo.costomercenter.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class BloodQAAVO {
	
	private int questionNo;  
	private Long writerNo;
    private String title; 
    private String content;
    private String writeTime;
    private int answererNo;
    private String answer;  
    private String answerTime;  

}
