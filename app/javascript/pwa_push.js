async function registerPush() {
  const registration = await navigator.serviceWorker.register("/firebase-messaging-sw.js");

  const messaging = firebase.messaging();
  messaging.useServiceWorker(registration);

  await Notification.requestPermission();

  const token = await messaging.getToken({
    vapidKey: "<YOUR-FCM-VAPID-KEY>"
  });

  await fetch("/device_registration", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "X-CSRF-Token": document.querySelector("meta[name='csrf-token']").content
    },
    body: JSON.stringify({
      device_token: token,
      platform: "web"
    })
  });
}

window.registerPush = registerPush;
