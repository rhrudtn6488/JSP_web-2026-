importScripts("https://www.gstatic.com/firebasejs/9.23.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/9.23.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyDXw7V-WkExNucYvPbd-QgYIQ5FzVdjOaE",
  authDomain: "gabiaproject.firebaseapp.com",
  projectId: "gabiaproject",
  messagingSenderId: "920514617964",
  appId: "1:920514617964:web:8178d53bf12e18dab82e49"
});

const messaging = firebase.messaging();

// 🔹 백그라운드 푸시 처리
messaging.onBackgroundMessage((payload) => {
  self.registration.showNotification(payload.notification.title, {
    body: payload.notification.body
    
  });
});
	