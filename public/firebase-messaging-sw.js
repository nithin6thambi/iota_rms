importScripts("https://www.gstatic.com/firebasejs/8.10.0/firebase-app.js");
importScripts("https://www.gstatic.com/firebasejs/8.10.0/firebase-messaging.js");

firebase.initializeApp({
  apiKey: "<YOUR-API-KEY>",
  projectId: "<PROJECT-ID>",
  messagingSenderId: "<SENDER-ID>",
  appId: "<APP-ID>"
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage(function(payload) {
  self.registration.showNotification(payload.notification.title, {
    body: payload.notification.body,
    data: { url: payload.data.url }
  });
});
