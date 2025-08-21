<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>헌혈의 집 찾기</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
    <style>
        #map { width: 100%; height: 600px; margin-top: 20px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1);}
        .search-container { display: flex; gap: 10px; margin: 20px 0;}
        .search-container input, .search-container button { padding: 10px; border-radius: 4px; font-size: 16px;}
        .search-container button { background-color: #e53935; color: white; border: none; font-weight: bold;}
        .info-window { padding: 10px; min-width: 200px;}
        .info-window strong { color: #e53935;}
        table.center-table { width: 100%; border-collapse: collapse; margin-top: 30px;}
        table.center-table th, table.center-table td { border: 1px solid #ccc; padding: 8px; text-align: center;}
        table.center-table th { background: #f9f9f9; color: #e53935;}
        .center-name-link { color: #e53935; text-decoration: none; cursor: pointer; font-weight: bold;}
        .center-name-link:hover { text-decoration: underline; }
    </style>
    <script type="text/javascript" src="https://oapi.map.naver.com/openapi/v3/maps.js?ncpKeyId=o9u1b0q0v8"></script>
</head>
<style>
	section {
	    background: #fff;
	    border-radius: 18px;
	    box-shadow: 0 4px 24px rgba(200,0,0,0.06), 0 1.5px 8px rgba(0,0,0,0.05);
	    max-width: 1050px;
	    margin: 40px auto 40px auto;
	    padding: 40px 32px 48px 32px;
	    box-sizing: border-box;
	}
	
	section h2 {
	    color: #c82333;
	    font-size: 1.7rem;
	    font-weight: 700;
	    margin-bottom: 22px;
	    letter-spacing: -1px;
	    text-align: left;
	}
	
	.search-container {
	    display: flex;
	    gap: 10px;
	    margin: 24px 0 28px 0;
	    justify-content: center;
	    align-items: center;
	}
	
	.search-container input {
	    padding: 11px 14px;
	    border-radius: 6px;
	    border: 1.5px solid #e2e2e2;
	    font-size: 1.05rem;
	    background: #fafafa;
	    transition: border 0.2s;
	    width: 230px;
	}
	
	.search-container input:focus {
	    border: 1.5px solid #c82333;
	    outline: none;
	    background: #fff;
	}
	
	.search-container button {
	    background: #c82333;
	    color: #fff;
	    border: none;
	    border-radius: 6px;
	    padding: 11px 22px;
	    font-size: 1.08rem;
	    font-weight: 600;
	    cursor: pointer;
	    transition: background 0.18s, box-shadow 0.18s;
	    box-shadow: 0 2px 8px rgba(200,35,51,0.04);
	}
	
	.search-container button:hover {
	    background: #a00d22;
	}
	
	#map {
	    width: 100%;
	    height: 400px;
	    margin: 24px 0 32px 0;
	    border-radius: 14px;
	    box-shadow: 0 4px 18px rgba(200,35,51,0.06);
	    border: 1.5px solid #f0c6c6;
	}
	
	.center-table {
	    width: 100%;
	    border-collapse: collapse;
	    margin-top: 30px;
	    background: #fff;
	    border-radius: 12px;
	    overflow: hidden;
	    box-shadow: 0 2px 8px rgba(200,35,51,0.04);
	    font-size: 1.07rem;
	}
	
	.center-table th, .center-table td {
	    border: 1px solid #f0c6c6;
	    padding: 13px 10px;
	    text-align: center;
	}
	
	.center-table th {
	    background: #fff7f7;
	    color: #c82333;
	    font-weight: 700;
	    font-size: 1.09rem;
	    letter-spacing: 0.02em;
	}
	
	.center-table td {
	    color: #333;
	    font-size: 1.03rem;
	}
	
	.center-name-link {
	    color: #c82333;
	    text-decoration: none;
	    cursor: pointer;
	    font-weight: bold;
	    transition: color 0.15s;
	}
	
	.center-name-link:hover {
	    text-decoration: underline;
	    color: #a00d22;
	}
	
	.info-window {
	    padding: 12px 8px;
	    min-width: 210px;
	    font-size: 1.01rem;
	    color: #222;
	}
	
	.info-window strong {
	    color: #c82333;
	    font-size: 1.08rem;
	    font-weight: 700;
	}
	
	@media (max-width: 900px) {
	    section {
	        max-width: 100vw;
	        padding: 18px 2vw 28px 2vw;
	        margin: 18px 0;
	    }
	    #map {
	        height: 270px;
	    }
	    .center-table th, .center-table td {
	        padding: 7px 2px;
	        font-size: 0.96rem;
	    }
	    .search-container input {
	        width: 110px;
	        font-size: 0.98rem;
	        padding: 7px 7px;
	    }
	    .search-container button {
	        padding: 7px 10px;
	        font-size: 0.97rem;
	    }
	}
		
</style>
<body>
<header>
    <jsp:include page="/WEB-INF/jsp/include/topMenu.jsp" />
</header>
<section>
    <h2>헌혈의 집 찾기</h2>
    <div class="search-container">
        <input type="text" id="searchQuery" placeholder="이름 또는 주소로 검색">
        <button onclick="searchCenters()">검색</button>
        <button onclick="loadBloodCenters()">전체보기</button>
    </div>
    <div id="map" style="width:1000px;height:400px;"></div>

    <!-- 표로 센터 정보 보여주기 -->
    <table class="center-table" id="centerTable">
        <thead>
            <tr>
                <th>센터명</th>
                <th>주소</th>
                <th>전화번호</th>
            </tr>
        </thead>
        <tbody id="centerTableBody">
            <c:forEach items="${centers}" var="center">
                <tr data-center-id="${center.bloodCenterId}">
                    <td>
                        <a href="javascript:void(0)" class="center-name-link" 
                           data-lat="${center.latitude}" 
                           data-lng="${center.longitude}"
                           onclick="focusOnCenter(${center.latitude}, ${center.longitude}, '${fn:escapeXml(center.centerName)}')">
                            ${center.centerName}
                        </a>
                    </td>
                    <td>${center.address}</td>
                    <td>${center.phone}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</section>
<footer>
    <jsp:include page="/WEB-INF/jsp/include/footer.jsp" />
</footer>

<%-- 초기 데이터 JS 변수로 변환 --%>
<script>
    var centers = [
        <c:forEach items="${centers}" var="center" varStatus="status">
        {
            bloodCenterId: ${center.bloodCenterId},
            centerType: "${fn:escapeXml(center.centerType)}",
            centerName: "${fn:escapeXml(center.centerName)}",
            address: "${fn:escapeXml(center.address)}",
            phone: "${fn:escapeXml(center.phone)}",
            latitude: ${center.latitude},
            longitude: ${center.longitude}
        }<c:if test="${!status.last}">,</c:if>
        </c:forEach>
    ];
</script>

<script>
    var map;
    var markers = [];
    var infoWindows = [];
    var activeInfoWindow = null; // 현재 활성화된 정보창

    function initMap() {
        var mapContainer = document.getElementById('map');
        var center = new naver.maps.LatLng(36.5, 127.5);
        map = new naver.maps.Map(mapContainer, { center: center, zoom: 8 });
        displayMarkers(centers);
        updateTable(centers);
    }

    function loadBloodCenters() {
    	var query = '센터'
        fetch('${pageContext.request.contextPath}/participation/search?query=' + encodeURIComponent(query))
            .then(response => response.json())
            .then(data => {
                displayMarkers(data);
                updateTable(data);
            })
            .catch(() => alert('헌혈센터 정보를 불러오지 못했습니다'));
    }

    function searchCenters() {
        var query = document.getElementById('searchQuery').value.trim();
        if (!query) {
            alert('검색어를 입력하세요.');
            return;
        }
        fetch('${pageContext.request.contextPath}/participation/search?query=' + encodeURIComponent(query))
            .then(response => response.json())
            .then(data => {
                displayMarkers(data);
                updateTable(data);
            })
            .catch(() => alert('검색 결과를 불러오지 못했습니다'));
    }

    function displayMarkers(centers) {
        clearMarkers();
        if (!centers || centers.length === 0) {
            alert('검색 결과가 없습니다.');
            return;
        }
        centers.forEach(function(center) {
            if (!center.latitude || !center.longitude) return;
            var markerPosition = new naver.maps.LatLng(parseFloat(center.latitude), parseFloat(center.longitude));
            var marker = new naver.maps.Marker({
                position: markerPosition,
                map: map,
                title: center.centerName
            });
            markers.push(marker);

            var content = [
                '<div class="info-window">',
                '<strong>' + center.centerName + '</strong><br>',
                '주소: ' + (center.address || '정보 없음') + '<br>',
                '전화: ' + (center.phone || '정보 없음'),
                '</div>'
            ].join('');
            var infoWindow = new naver.maps.InfoWindow({
                content: content,
                maxWidth: 300,
                backgroundColor: "#fff",
                borderColor: "#e53935",
                borderWidth: 2
            });
            infoWindows.push(infoWindow);

            naver.maps.Event.addListener(marker, "click", function() {
                // 기존 정보창 닫기
                if (activeInfoWindow) activeInfoWindow.close();
                
                // 새 정보창 열기
                infoWindow.open(map, marker);
                activeInfoWindow = infoWindow;
            });
        });
        // 첫 번째 센터로 지도 이동
        if (centers.length > 0) {
            var firstCenter = centers[0];
            map.setCenter(new naver.maps.LatLng(parseFloat(firstCenter.latitude), parseFloat(firstCenter.longitude)));
            map.setZoom(13, true);
        }
    }

    function clearMarkers() {
        markers.forEach(function(marker) { marker.setMap(null); });
        markers = [];
        infoWindows.forEach(function(iw) { iw.close(); });
        infoWindows = [];
        activeInfoWindow = null;
    }

    // 표 업데이트 함수
    function updateTable(centers) {
        var tbody = document.getElementById('centerTableBody');
        tbody.innerHTML = '';
        if (!centers || centers.length === 0) {
            tbody.innerHTML = '<tr><td colspan="3">검색 결과가 없습니다.</td></tr>';
            return;
        }
        centers.forEach(function(center) {
            var row = document.createElement('tr');
            row.innerHTML =
                '<td>' + 
                  '<a href="javascript:void(0)" class="center-name-link" ' +
                  'data-lat="' + center.latitude + '" ' +
                  'data-lng="' + center.longitude + '" ' +
                  'onclick="focusOnCenter(' + center.latitude + ',' + center.longitude + ',\'' + 
                  center.centerName.replace(/'/g, "\\'") + '\')">' +
                  center.centerName + 
                  '</a>' +
                '</td>' +
                '<td>' + (center.address || '') + '</td>' +
                '<td>' + (center.phone || '') + '</td>';
            tbody.appendChild(row);
        });
    }

    // 센터명 클릭 시 해당 위치로 지도 이동
    function focusOnCenter(latitude, longitude, centerName) {
        if (!latitude || !longitude) return;
        
        // 지도 중심 이동
        var position = new naver.maps.LatLng(latitude, longitude);
        map.setCenter(position);
        map.setZoom(15, true);
        
        // 해당 마커 찾기
        var targetMarker = markers.find(function(marker) {
            return marker.getPosition().equals(position);
        });
        
        // 정보창 열기
        if (targetMarker) {
            // 기존 정보창 닫기
            if (activeInfoWindow) activeInfoWindow.close();
            
            // 해당 마커의 정보창 찾기
            var markerIndex = markers.indexOf(targetMarker);
            if (markerIndex !== -1 && infoWindows[markerIndex]) {
                infoWindows[markerIndex].open(map, targetMarker);
                activeInfoWindow = infoWindows[markerIndex];
            }
        }
    }

    window.onload = function() {
        if (window.naver && window.naver.maps) {
            initMap();
        } else {
            setTimeout(initMap, 2000);
        }
    };
</script>
</body>
</html>

