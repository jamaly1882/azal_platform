// Apply page: works standalone and when embedded inside another page/iframe.
const year = document.querySelector('#year');
if (year) year.textContent = new Date().getFullYear();

const frame = document.getElementById('kobo-form');
const warning = document.getElementById('frame-warning');
if (frame && warning) {
  let loaded = false;
  frame.addEventListener('load', () => {
    loaded = true;
    warning.hidden = true;
  });
  // KoboToolbox may load slowly or block embedding; show a clear fallback after 15 seconds.
  setTimeout(() => {
    if (!loaded) warning.hidden = false;
  }, 15000);
}

// When embedded inside the platform browser, hide the introductory UI and keep only the form.
try {
  if (window.self !== window.top) {
    document.body.classList.add('embedded');
    document.querySelector('.apply-hero')?.remove();
    document.querySelector('.apply-form-header')?.remove();
    document.querySelector('.apply-note')?.remove();
    document.querySelector('.site-header')?.remove();
    document.querySelector('footer')?.remove();
  }
} catch (_) {}
