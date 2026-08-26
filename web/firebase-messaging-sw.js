importScripts('https://www.gstatic.com/firebasejs/10.13.2/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.13.2/firebase-messaging-compat.js');

firebase.initializeApp({
 apiKey: 'AIzaSyDYzfZmCWi7AW0wIB7UBRrbIoDs0HHf8hI',
 appId: '1:234888009676:web:ebb1528c10f36718376f69',
 messagingSenderId: '234888009676',
 projectId: 'music-74001',
 authDomain: 'music-74001.firebaseapp.com',
 storageBucket: 'music-74001.firebasestorage.app',
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log("Background message received:", payload);

  const notificationTitle =
      payload.notification?.title || "New notification";

  const notificationOptions = {
    body: payload.notification?.body || "",
    icon: "/icons/Icon-192.png"
  };

  self.registration.showNotification(
    notificationTitle,
    notificationOptions
  );
});