// 🔹 Firebase 설정 (콘솔에서 복사한 값)
firebase.initializeApp({
	apiKey: "AIzaSyDXw7V-WkExNucYvPbd-QgYIQ5FzVdjOaE",
	authDomain: "gabiaproject.firebaseapp.com",
	projectId: "gabiaproject",
	messagingSenderId: "920514617964",
	appId: "1:920514617964:web:8178d53bf12e18dab82e49"
});

const messaging = firebase.messaging();

// 🔹 서비스 워커 등록
navigator.serviceWorker.register("firebase-messaging-sw.js")
	.then((registration) => {
		console.log("Service Worker 등록 완료", registration);
	});

// 🔹 알림 권한 요청
function requestPermission() {
	Notification.requestPermission().then((permission) => {
		if (permission === "granted") {
			messaging.getToken({
				vapidKey: "Cloud Messaging 탭에 있는 공개 키"
			}).then((token) => {
				console.log("FCM 토큰:", token);
				alert("알림 허용 완료 (콘솔 확인)");
			});
		}
	});
}
