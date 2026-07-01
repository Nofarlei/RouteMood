(function () {
  var STORAGE_KEY = 'routemood_user';

  function getUser() {
    try {
      return JSON.parse(localStorage.getItem(STORAGE_KEY));
    } catch (e) {
      return null;
    }
  }

  function setUser(user) {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(user));
  }

  function logout() {
    localStorage.removeItem(STORAGE_KEY);
    window.location.href = 'index.html';
  }

  function renderNavAuth() {
    var user = getUser();
    var loginLink = document.getElementById('nav-login');
    var registerLink = document.getElementById('nav-register');
    var logoutLink = document.getElementById('nav-logout');
    if (!loginLink || !registerLink || !logoutLink) return;

    loginLink.style.display = user ? 'none' : '';
    registerLink.style.display = user ? 'none' : '';
    logoutLink.style.display = user ? '' : 'none';
  }

  document.addEventListener('DOMContentLoaded', function () {
    renderNavAuth();
    document.querySelectorAll('#nav-logout, .nav-logout-link').forEach(function (link) {
      link.addEventListener('click', function (e) {
        e.preventDefault();
        logout();
      });
    });
  });

  window.RouteMoodAuth = { getUser: getUser, setUser: setUser, logout: logout };
})();
