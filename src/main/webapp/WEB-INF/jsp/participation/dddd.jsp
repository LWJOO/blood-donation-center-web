<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>
<!DOCTYPE html>
<html>
<head>
	<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap" rel="stylesheet">
    <title>전자 문진</title>
	<style>

		body {
		    background: #f9f5f2;
		    font-family: 'Noto Sans KR', 'Apple SD Gothic Neo', Arial, sans-serif;
		    color: #222;
		    margin: 0;
		    min-height: 100vh;
		}
		
		form#surveyForm {
		    max-width: 430px;
		    margin: 48px auto 0 auto;
		    background: #fff;
		    border-radius: 18px;
		    box-shadow: 0 4px 24px rgba(200,0,0,0.05), 0 1.5px 8px rgba(0,0,0,0.06);
		    padding: 36px 32px 32px 32px;
		    position: relative;
		}
		
		h3 {
		    font-size: 1.28rem;
		    color: #c82333;
		    margin-bottom: 18px;
		    font-weight: 700;
		    letter-spacing: -0.5px;
		}
		
		label {
		    display: block;
		    margin-bottom: 8px;
		    font-size: 1.04rem;
		    cursor: pointer;
		    transition: color 0.2s;
		}
		
		input[type="text"], input[type="password"], textarea {
		    width: 100%;
		    padding: 10px 12px;
		    margin: 8px 0 18px 0;
		    border: 1.5px solid #e2e2e2;
		    border-radius: 7px;
		    font-size: 1rem;
		    background: #fafafa;
		    transition: border 0.2s;
		}
		
		input[type="text"]:focus, input[type="password"]:focus, textarea:focus {
		    border: 1.5px solid #c82333;
		    outline: none;
		    background: #fff;
		}
		
		input[type="checkbox"] {
		    accent-color: #c82333;
		    margin-right: 7px;
		    vertical-align: middle;
		}
		
		button {
		    background: #c82333;
		    color: #fff;
		    border: none;
		    border-radius: 6px;
		    padding: 11px 28px;
		    font-size: 1.08rem;
		    font-weight: 600;
		    margin: 7px 6px 0 0;
		    cursor: pointer;
		    transition: background 0.2s, box-shadow 0.2s;
		    box-shadow: 0 2px 8px rgba(200,35,51,0.04);
		}
		
		button:disabled {
		    background: #e2e2e2;
		    color: #aaa;
		    cursor: not-allowed;
		}
		
		.step {
		    animation: fadeIn 0.3s;
		}
		
		@keyframes fadeIn {
		    from { opacity: 0; transform: translateY(14px);}
		    to { opacity: 1; transform: translateY(0);}
		}
		
		textarea[readonly] {
		    background: #f5f5f5;
		    border: 1.5px solid #e2e2e2;
		    color: #444;
		    resize: none;
		    margin-bottom: 18px;
		}
		
		input[type="text"]::placeholder,
		input[type="password"]::placeholder,
		textarea::placeholder {
		    color: #bbb;
		    font-size: 0.98rem;
		}
		
		input[type="checkbox"]:focus-visible {
		    outline: 2px solid #c82333;
		}
		
		#completeModal {
		    display: none;
		    position: fixed;
		    left:0; top:0; width:100vw; height:100vh;
		    background: rgba(0,0,0,0.27);
		    z-index: 9999;
		    justify-content: center;
		    align-items: center;
		}
		
		#completeModal[style*="display: flex"] {
		    display: flex !important;
		}
		
		#completeModal > div {
		    background: #fff;
		    padding: 38px 44px;
		    border-radius: 13px;
		    box-shadow: 0 4px 24px rgba(200,0,0,0.10), 0 2px 8px rgba(0,0,0,0.09);
		    text-align: center;
		}
		
		#completeModal h3 {
		    color: #c82333;
		    margin-bottom: 18px;
		}
		
		@media (max-width: 600px) {
		    form#surveyForm {
		        max-width: 99vw;
		        padding: 18px 6vw 22px 6vw;
		    }
		    #completeModal > div {
		        padding: 22px 8vw;
		    }
		    h3 {
		        font-size: 1.08rem;
		    }
		    label, input, button, textarea {
		        font-size: 0.97rem;
		    }
		}
				
	</style>
    <script>
        // 질문 예시 (원하는 만큼 추가)
        const questions = [
        	{
                id: 'q1',
                title: '1. 오늘',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '몸상태 안 좋음'},
                ]
            },
            {
                id: 'q2',
                title: '2. 최근 3일 이내',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '발열'},
                    {value: '3', label: '인두통'},
                    {value: '4', label: '설사'},
                ]
            },
            {
                id: 'q3',
                title: '3. 최근 1주일 이내',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '약물복용'},
                    {value: '3', label: '주사'},
                ]
            },
            {
                id: 'q4',
                title: '4. 최근 1개월 이내',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '반복적인 고열, 춥고 떨림, 땀흘림'},
                    {value: '3', label: '외국 여행'},
                    {value: '4', label: '치과치료'},
                    {value: '5', label: '의료기관에서 단순 감기 이외의 질병 진단 또는 치료'},
                    {value: '6', label: '시술(내시경, 조직검사, 레이저 시술 등)'},
                    {value: '7', label: '기타'},
                ]
            },
            {
                id: 'q5',
                title: '5. 최근 6개월 이내',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '21', label: '임신'},
                    {value: '22', label: '분만'},
                    {value: '23', label: '유산'},
                    {value: '3', label: '사마귀, 점제거, 피어씽(귀뚫음 등), 문신(반영구화장 포함)'},
                    {value: '4', label: '침술, 부항(사혈)'},
                ]
            },
            {
                id: 'q6',
                title: '6. 최근 1년 이내',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '입원'},
                    {value: '3', label: '수혈'},
                    {value: '4', label: '수술'},
                    {value: '5', label: '경련'},
                    {value: '6', label: '의식소실'},
                    {value: '7', label: '다른 사람이 사용한 주사침에 찔림'},
                    {value: '8', label: '예방접종'},
                    {value: '9', label: '마약주사'},
                    {value: '10', label: '교도소(소년교도소 포함), 구치소 등에 3일 이상 수감'},
                    {value: '11', label: '불특정 이성과의 성접촉 또는 남성의 경우 남성과의 성접촉'},
                    {value: '12', label: '기타'},
                ]
            },
            {
                id: 'q7',
                title: '7. 기간에 관계 없이',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '암'},
                    {value: '3', label: '심장질환'},
                    {value: '4', label: '신장질환'},
                    {value: '5', label: '간질환'},
                    {value: '6', label: '호흡기질환'},
                    {value: '7', label: '혈액질환(혈우병, 적혈구증다증 등)'},
                    {value: '8', label: '당뇨병'},
                    {value: '9', label: '피부질환(건선 등)'},
                    {value: '10', label: '알코올 또는 마약 중독'},
                    {value: '11', label: '정신질환'},
                    {value: '12', label: '경련성질환'},
                    {value: '13', label: '자가면역질환(류마티즘 등)'},
                    {value: '14', label: '장기이식(신장, 간장, 췌장, 심장, 폐, 골수, 안구 등)'},
                    {value: '15', label: '기타'},
                ]
            },
            {
                id: 'q8',
                title: '8. 헌혈금지약물',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '건선치료제(에트레티네이트, 아시트레틴)'},
                    {value: '3', label: '소에서 유래한 인슐린'},
                    {value: '4', label: '전립선치료제(두타스테라이드, 피나스테라이드)'},
                    {value: '5', label: '탈모증 치료제(피나스테라이드)'},
                    {value: '6', label: '뇌하수체 유래 성장호르몬'},
                    {value: '7', label: '여드름치료제(이소트레티노인)'},
                    {value: '8', label: '기타'},
                ]
            },
            {
                id: 'q9',
                title: '9. 감염병',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '간염(B형, C형 등)'},
                    {value: '3', label: '에이즈'},
                    {value: '4', label: '말라리아'},
                    {value: '5', label: '성병(임질, 매독 등)'},
                    {value: '6', label: '한센병'},
                    {value: '7', label: '바베스열원충증'},
                    {value: '8', label: '샤가스병'},
                    {value: '9', label: '변종 크로이츠펠트-야콥병(vCJD)'},
                    {value: '10', label: '브루셀라증'},
                    {value: '11', label: '기타'},
                ]
            },
            {
                id: 'q10',
                title: '10. 말라리아',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '최근 1년 이내에 국내 말라리아 관련 헌혈제한지역에서 1일 이상 숙박(거주 또는 군복무 포함)'},
                    {value: '3', label: '최근 1년 이내에 국외 말라리아 관련 헌혈 제한 지역에서 1일 이상 6개월 미만 숙박'},
                    {value: '4', label: '최근 3년 이내에 국외 말라리아 관련 헌혈제한지역에서 6개월 이상 거주 또는 군복무'},
                ]
            },
            {
                id: 'q11',
                title: '11. 변종 크로이츠펠트-야콥병(vCJD)',
                options: [
                    {value: '1', label: '해당없음'},
                    {value: '2', label: '1980년~1996년까지 3개월 이상 "영국" 거주/방문/여행'},
                    {value: '3', label: '1980년~2001년까지 5년 이상 "프랑스, 아일랜드" 거주/방문/여행'},
                    {value: '4', label: '1980년 이후 "영국, 프랑스, 아일랜드"에서의 수혈'},
                ]
            }
            // ... 추가 질문
        ];


		window.onload = function() {
            generateQuestionSteps();
            showStep(0);
        };

        // 다음 버튼 활성/비활성 제어
        function updateNextButton(qid) {
            const checkboxes = document.querySelectorAll(`input[name="${qid}"]`);
            const nextBtn = document.querySelector(`#${qid}_next`);
            let checked = false;
            checkboxes.forEach(cb => { if(cb.checked) checked = true; });
            nextBtn.disabled = !checked;
        }

        function generateQuestionSteps() {
            const form = document.getElementById('surveyForm');
            // 개인정보 단계
            form.insertAdjacentHTML('beforeend', `
                <div class="step" style="display:none;">
                    <h3>개인정보 입력</h3>
                    이름: <input type="text" name="name" required><br>
                    주민번호 앞자리: <input type="text" name="juminFront" maxlength="6" required><br>
                    주민번호 뒷자리: <input type="password" name="juminBack" maxlength="7" required><br>
                    <button type="button" onclick="nextStep()">다음</button>
                </div>
            `);

            // 질문 단계 생성
            questions.forEach((q, idx) => {
			    let optionsHTML = '';
			    q.options.forEach((opt, optIdx) => {
			        if (optIdx === 0) {
			            // "해당없음" 체크박스: 클릭 시 toggleNone 호출
			            optionsHTML += `
			                <label>
			                    <input type="checkbox" name="${q.id}" value="${opt.value}" id="${q.id}_none"
			                        onclick="toggleNone('${q.id}'); updateNextButton('${q.id}')">
			                    ${opt.label}
			                </label><br>
			            `;
			        } else {
			            // 나머지 체크박스: 클릭 시 uncheckNone 호출
			            optionsHTML += `
			                <label>
			                    <input type="checkbox" name="${q.id}" value="${opt.value}" class="${q.id}_others"
			                        onclick="uncheckNone('${q.id}'); updateNextButton('${q.id}')">
			                    ${opt.label}
			                </label><br>
			            `;
			        }
			    });
			    form.insertAdjacentHTML('beforeend', `
			        <div class="step" style="display:none;">
			            <h3>${q.title}</h3>
			            ${optionsHTML}
			            <input type="text" name="${q.id}_detail" placeholder="상세내용 입력"><br>
			            <button type="button" onclick="prevStep()">이전</button>
			            <button type="button" id="${q.id}_next" onclick="nextStep()" disabled>다음</button>
			        </div>
			    `);
			});

            // 동의서 및 제출
            form.insertAdjacentHTML('beforeend', `
                <div class="step" style="display:none;">
                    <h3>동의서</h3>
                    <textarea readonly rows="8" style="width:100%;">
                    동의서
                    「혈액관리법」제4조의4제4항에 따라 헌혈에 관한 유의사항을 설명 받았으며 다음 사항에 동의합니다.
                    
                    나는 생명을 살리고자 하는 고귀한 뜻에 동참하여 자발적으로 헌혈하는데 동의합니다.
                    나는 문진사항과 헌혈관련증상에 대해 읽고 충분히 이해하였으며, 모든 질문에 정직하게 답하였습니다.
                    나는 수혈받는 환자를 보호하기 위하여 필요한 검사를 시행하고, 그 결과를 포함하여 과거의 헌혈 경력, 검사 결과 및 세부사항(헌혈부적격 관련 정보 등)을 관리, 전산 조회하는 것에 동의합니다.
                    만약 나의 혈액이 수혈에 부적합한 것으로 판정되면, 채혈금지대상자로 등록될 수 있음에 동의하며 이로 인한 어떠한 불이익도 없다는 점을 이해합니다.
                    내가 헌혈한 혈액(검체 등 포함)이 최소 10년간 보관되어야 한다는 사실에 동의하며, 아래와 같은 목적으로 사용될 수 있다는 사실에 동의합니다.
                    의학적 연구, 의약품·의료기기 개발, 혈액관리에 필요한 품질관리 및 시약평가, 수혈부작용 원인규명, 헌혈경력이 있는 군 장병 및 해양경찰청과 그 소속기관 근무자 유해 신원확인, 6.25 전사자 신원확인 및 유가족 찾기를 위한 DNA 시료 채취
					</textarea><br>
                    <input type="checkbox" name="agree" value="Y" required> 동의합니다<br>
                    <input type="hidden" name="isStudent" id="isStudentHidden" value="N">
                    <input type="checkbox" id="isStudentCheckbox" 
                           onchange="document.getElementById('isStudentHidden').value = this.checked ? 'Y' : 'N'">
                    <label for="isStudentCheckbox">고등학생입니다</label><br>
                    <button type="button" onclick="prevStep()">이전</button>
                    <button type="button" onclick="makeJsonAndSubmit()">제출</button>
                </div>
            `);
        }

        // 단계 관리
        let currentStep = 0;
        function showStep(step) {
            document.querySelectorAll('.step').forEach((el, idx) => {
                el.style.display = (idx === step) ? 'block' : 'none';
            });
        }
        function nextStep() {
            const steps = document.querySelectorAll('.step');
            if (currentStep < steps.length - 1) {
                currentStep++;
                showStep(currentStep);
            }
        }
        function prevStep() {
            if (currentStep > 0) {
                currentStep--;
                showStep(currentStep);
            }
        }
        
    	// answers/details를 JSON 문자열로 변환해서 hidden input에 넣고 submit
        function makeJsonAndSubmit() {
            const answers = {};
            const details = {};
            questions.forEach(q => {
                const checked = [];
                document.querySelectorAll(`input[name="${q.id}"]:checked`).forEach(cb => {
                    checked.push(cb.value);
                });
                answers[q.id] = checked;
                const detail = document.querySelector(`input[name="${q.id}_detail"]`);
                if (detail) details[`${q.id}_detail`] = detail.value;
            });
            document.getElementById('answersInput').value = JSON.stringify(answers);
            document.getElementById('detailsInput').value = JSON.stringify(details);

            document.getElementById('surveyForm').submit();
            setTimeout(function() {
                showCompleteModal(); // 모달 띄우기
                // window.close(); // 창닫기는 모달의 버튼에서 실행
            }, 100);
        }
        
        function toggleNone(qid) {
            const noneCheckbox = document.getElementById(`${qid}_none`);
            const others = document.querySelectorAll(`input[name="${qid}"].${qid}_others`);
            if (noneCheckbox.checked) {
                others.forEach(cb => {
                    cb.checked = false;
                    cb.disabled = true;
                });
            } else {
                others.forEach(cb => {
                    cb.disabled = false;
                });
            }
        }

        function uncheckNone(qid) {
            const noneCheckbox = document.getElementById(`${qid}_none`);
            if (noneCheckbox.checked) {
                noneCheckbox.checked = false;
                toggleNone(qid);
            }
        }
        
     // 모달 표시 함수
        function showCompleteModal() {
          document.getElementById('completeModal').style.display = 'flex';
          // 배경 스크롤 방지 (선택)
          document.body.style.overflow = 'hidden';
        }

        // 창닫기 함수
        function closeWindow() {
          window.close();
        }
    </script>
</head>
<body>
    <form id="surveyForm" method="post" action="http://localhost:8080/RedCross-SPRING/participation/dddd">
        <input type="hidden" name="answers" id="answersInput">
        <input type="hidden" name="details" id="detailsInput">
        <!-- 동적으로 단계가 생성됨 -->
    </form>
    <div id="completeModal" style="display:none; position:fixed; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.3); z-index:9999; justify-content:center; align-items:center;">
	  <div style="background:white; padding:30px 40px; border-radius:10px; box-shadow:0 2px 8px rgba(0,0,0,0.2); text-align:center;">
	    <h3>전자 문진이 완료되었습니다!</h3>
	    <button onclick="closeWindow()">창닫기</button>
	  </div>
	</div>	
</body>
</html>