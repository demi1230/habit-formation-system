importScripts('https://www.gstatic.com/firebasejs/10.12.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.12.0/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: 'AIzaSyAVAG0j6_rSImJZwPXCm6VkIfGMna8dBkU',
  authDomain: 'habit-formation-system.firebaseapp.com',
  projectId: 'habit-formation-system',
  storageBucket: 'habit-formation-system.firebasestorage.app',
  messagingSenderId: '998367110455',
  appId: '1:998367110455:web:eb6d744599213c253d26b2',
  measurementId: 'G-4BS46L3TF1',
});

firebase.messaging();
