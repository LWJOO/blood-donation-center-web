<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="kr.ac.kopo.login.vo.MemberVO" %>
<%
    Object loginUser = session.getAttribute("memberVO");
	long userNo = 0;
	if (loginUser != null) {
	    userNo = ((MemberVO)loginUser).getUserNo();
	}
    if (loginUser == null) {
        response.setContentType("text/html; charset=UTF-8");
        response.getWriter().println("<script>alert('로그인이 필요합니다.'); location.href='" + request.getContextPath() + "/login';</script>");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>헌혈 예약</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
<style>
section { max-width: 900px; margin: 40px auto; padding: 40px 32px; background: #fff; border-radius: 18px; box-shadow: 0 4px 24px rgba(200,0,0,0.06);}
#reservationTable th, #reservationTable td { text-align: center; padding: 10px; }
#reservationTable th { background: #fff7f7; color: #c82333; }
#reservationTable td { background: #e0ffe0; cursor: pointer; transition: background 0.15s; }
#reservationTable td.possible { background: #b6fcb6 !important; color: #222; }
#reservationTable td.impossible { background: #ffb6b6 !important; color: #aaa; }
#reservationTable td:hover:not(.impossible) { background: #8be88b; }
#centerTable { width: 100%; border-collapse: collapse; margin-top: 18px; }
#centerTable th, #centerTable td { border: 1px solid #ccc; padding: 8px; text-align: center; }
#centerTable th { background: #fff7f7; color: #c82333; }
.center-name-link { color: #c82333; text-decoration: none; cursor: pointer; font-weight: bold; }
.center-name-link:hover { text-decoration: underline; }
#reselectBtn { margin: 18px 0 12px 0; display: inline-block; background: #fff7f7; color: #c82333; border: 1px solid #c82333; border-radius: 5px; padding: 6px 18px; font-weight: 600; cursor: pointer; }
#reselectBtn:hover { background: #c82333; color: #fff; }
</style>
<script>
var userNo = <%= userNo %>;
let seatCount = 0;
let reservations = [];
const bloodTypeList = [
    { no: "2", name: "전혈", duration: 30 },
    { no: "3", name: "혈소판", duration: 60 },
    { no: "4", name: "혈장", duration: 60 },
    { no: "5", name: "혈소판혈장", duration: 90 }
];

// 09:00~17:30, 30분 단위 18칸
function getAllTimeSlots() {
    let slots = [];
    let start = 9 * 60;
    for (let i = 0; i < 18; i++) {
        let t = start + i * 30;
        let h = Math.floor(t / 60);
        let m = t % 60;
        slots.push((h < 10 ? '0' : '') + h + ':' + (m === 0 ? '00' : '30'));
    }
    return slots;
}

// 날짜 선택 시 예약 데이터 받아오기
function fetchAvailability() {
    let a = '${pageContext.request.contextPath}';
    const centerId = document.getElementById('centerSelect').value;
    const date = document.getElementById('date').value;
    if (!centerId || !date) return;
    console.log("Fetching availability for center:", centerId, "date:", date);
    fetch(a + "/participation/available?centerNo=" + centerId + "&date=" + date)
        .then(res => res.json())
        .then(data => {
            // 서버에서 받은 'data' 자체가 배열이므로, 'reservations' 변수에 직접 할당합니다.
            reservations = data; // <-- 이 부분을 수정했습니다.
            console.log("Received raw data from server:", data); // <-- 추가: 원본 데이터 확인
            console.log("Assigned to reservations:", reservations); // <-- 추가: reservations 변수 확인

            // renderTable 함수는 이제 올바른 reservationList (즉, data 자체)를 받게 됩니다.
            renderTable(reservations);
        })
        .catch(error => {
            console.error("Error fetching availability:", error);
        });
}

// 예약표 렌더링 (6x3 표, 헌혈타입별 연속칸 체크)
function formatTime(str) {
    if (!str) return "";
    if (str.length === 3) return "0" + str[0] + ":" + str.slice(1);
    if (str.length === 4) return str.slice(0,2) + ":" + str.slice(2);
    return str;
}

function renderTable(reservationList) {
    console.log("renderTable called with reservationList:", reservationList); // <-- 추가
    if (!reservationList || !Array.isArray(reservationList)) {
        reservationList = [];
        console.warn("reservationList is not an array or is empty. Initializing as empty array."); // <-- 추가
    }   
    const table = document.getElementById('reservationTableBody');
    table.innerHTML = '';
    const slots = getAllTimeSlots();
    console.log("All time slots:", slots); // <-- 추가

    const reservationMap = {};
    // Extract the center's total seat count from the first item if available, otherwise default to 1.
    // This value represents the total capacity of the center for a given time slot.
    const centerTotalSeatCount = reservationList.length > 0 ? reservationList[0].seatCount : 1; 
    console.log("Center Total Seat Count:", centerTotalSeatCount); // <-- 추가

    reservationList.forEach(function(item) {
        let timeKey = formatTime(item.reserveTime);
        reservationMap[timeKey] = item;
    });
    console.log("Reservation Map (formatted times to reservation items):", reservationMap); // <-- 추가

    const bloodType = document.getElementById('bloodSelect').value;
    let span = 1;
    const typeObj = bloodTypeList.find(function(t) { return t.no == bloodType; });
    if (typeObj) {
        if (typeObj.duration >= 90) span = 3;
        else if (typeObj.duration >= 60) span = 2;
    }
    console.log("Selected Blood Type:", bloodType, "Duration Span (30-min units):", span); // <-- 추가

    for (let row = 0; row < 3; row++) {
        let tr = '<tr>';
        for (let col = 0; col < 6; col++) {
            let idx = row * 6 + col;
            if (idx >= slots.length) continue;
            let possible = true;
            let debugSlotInfo = []; // <-- 추가: 디버깅 정보 저장
            for (let s = 0; s < span; s++) {
                let slotIdx = idx + s;
                if (slotIdx >= slots.length) { possible = false; break; }
                let slotTime = slots[slotIdx];
                let item = reservationMap[slotTime];
                
                let bookedSeats = item ? item.seatNo : 0; 
                
                debugSlotInfo.push({ time: slotTime, item: item, booked: bookedSeats, total: centerTotalSeatCount }); // <-- 추가

                if (bookedSeats >= centerTotalSeatCount) {
                    possible = false;
                    break;
                }
            }
            console.log(`Slot ${slots[idx]} (span: ${span}) - Debug Info:`, debugSlotInfo, "Is Possible:", possible); // <-- 추가
            let cellClass = possible ? "possible" : "impossible";
            let cellText = possible ? "예약가능" : "예약불가";
            let onclick = possible ? 'onclick="reserve(\'' + slots[idx] + '\')"' : '';
            tr += '<td class="' + cellClass + '" ' + onclick + '>' + slots[idx] + '<br>' + cellText + '</td>';
        }
        tr += '</tr>';
        table.innerHTML += tr;
    }
}


function reserve(time) {
    if (!confirm(time + " 예약하시겠습니까?")) return;
    let a = '${pageContext.request.contextPath}';
    const centerNo = document.getElementById('centerSelect').value;
    const reserveDate = document.getElementById('date').value;
    const bloodTypeNo = document.getElementById('bloodSelect').value;
    // userNo는 JSP에서 전달받은 전역 변수 사용
    // time은 "10:00" 형식이므로, DB가 NUMBER면 "1000"으로 변환
    let reserveTime = time.replace(':', '');
    location.href = a + "/participation/reserve"
        + "?centerNo=" + centerNo
        + "&userNo=" + userNo
        + "&bloodTypeNo=" + bloodTypeNo
        + "&reserveTime=" + reserveTime
        + "&reserveDate=" + reserveDate;
}

function selectCenter(centerId, centerName) {
    document.getElementById('centerSelect').value = centerId;
    document.getElementById('selectedCenterName').innerText = centerName;
    document.getElementById('centerSelect').dispatchEvent(new Event('change'));
    document.getElementById('reservationStep').style.display = '';
    document.getElementById('centerStep').style.display = 'none';
    console.log("Center selected:", centerName, "(ID:", centerId, ")"); // <-- 추가
}

function reselectCenter() {
    document.getElementById('reservationStep').style.display = 'none';
    document.getElementById('centerStep').style.display = '';
    console.log("Reselecting center."); // <-- 추가
}

window.onload = function() {
    document.getElementById('date').addEventListener('change', fetchAvailability);
    document.getElementById('centerSelect').addEventListener('change', fetchAvailability);
    document.getElementById('bloodSelect').addEventListener('change', function() {
        console.log("Blood type changed. Re-rendering table with current reservations."); // <-- 추가
        renderTable(reservations);
    });
    document.getElementById('reservationStep').style.display = 'none';
    console.log("Page loaded. Initializing event listeners."); // <-- 추가
};
</script>
</head>
<body>
<header>
    <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section>
    <h2>헌혈 예약</h2>

    <div id="centerStep">
        <h3>헌혈의 집 찾기</h3>
        <table id="centerTable">
            <thead>
                <tr>
                    <th>센터명</th>
                    <th>주소</th>
                    <th>전화번호</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="center" items="${centerList}">
                    <tr>
                        <td>
                            <a href="javascript:void(0)" class="center-name-link"
                               onclick="selectCenter('${center.bloodCenterId}', '${center.centerName}')">
                                ${center.centerName}
                            </a>
                        </td>
                        <td>${center.address}</td>
                        <td>${center.phone}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div id="reservationStep">
        <h3>선택 센터: <span id="selectedCenterName"></span></h3>
        <button id="reselectBtn" onclick="reselectCenter()">← 다시 선택</button>
        <div style="margin-bottom:18px;">
            <label>예약 날짜</label>
            <input type="date" id="date" name="date" value="${param.date}">
            <label style="margin-left:18px;">헌혈 종류</label>
            <select id="bloodSelect" name="bloodSelect">
                <option value="2">전혈</option>
                <option value="3">혈소판</option>
                <option value="4">혈장</option>
                <option value="5">혈소판혈장</option>
            </select>
            <input type="hidden" id="centerSelect" name="centerSelect" />
        </div>
        <table border="1" style="width:100%;" id="reservationTable">
            <thead>
                <tr>
                    <th colspan="6">예약시간</th>
                </tr>
            </thead>
            <tbody id="reservationTableBody">
                </tbody>
        </table>
    </div>
</section>
<footer>
    <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>
</body>
</html>