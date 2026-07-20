class SiteAnimations {
  static init() {
    this.initScrollAnimations();
    this.initTiltCards();
    this.initMagneticButtons();
    this.initTextReveal();
    this.initCounters();
    this.initParallax();
  }

  static initScrollAnimations() {
    const observerOptions = {
      threshold: 0.1,
      rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.classList.add('visible');
          if (entry.target.dataset.delay) {
            entry.target.style.transitionDelay = entry.target.dataset.delay + 'ms';
          }
        }
      });
    }, observerOptions);

    document.querySelectorAll('.fade-in, .fade-in-left, .fade-in-right, .fade-in-scale, .stagger-item').forEach(el => {
      observer.observe(el);
    });
  }

  static initTiltCards() {
    document.querySelectorAll('.tilt-card').forEach(card => {
      card.addEventListener('mousemove', (e) => {
        const rect = card.getBoundingClientRect();
        const x = e.clientX - rect.left;
        const y = e.clientY - rect.top;
        const centerX = rect.width / 2;
        const centerY = rect.height / 2;
        const rotateX = ((y - centerY) / centerY) * -8;
        const rotateY = ((x - centerX) / centerX) * 8;
        const inner = card.querySelector('.tilt-card-inner');
        if (inner) {
          inner.style.setProperty('--rotateX', rotateX + 'deg');
          inner.style.setProperty('--rotateY', rotateY + 'deg');
        }
      });

      card.addEventListener('mouseleave', () => {
        const inner = card.querySelector('.tilt-card-inner');
        if (inner) {
          inner.style.setProperty('--rotateX', '0deg');
          inner.style.setProperty('--rotateY', '0deg');
        }
      });
    });
  }

  static initMagneticButtons() {
    document.querySelectorAll('.magnetic-btn').forEach(btn => {
      btn.addEventListener('mousemove', (e) => {
        const rect = btn.getBoundingClientRect();
        const x = e.clientX - rect.left - rect.width / 2;
        const y = e.clientY - rect.top - rect.height / 2;
        btn.style.transform = `translate(${x * 0.3}px, ${y * 0.3}px)`;
      });

      btn.addEventListener('mouseleave', () => {
        btn.style.transform = 'translate(0, 0)';
      });
    });
  }

  static initTextReveal() {
    document.querySelectorAll('.reveal-text').forEach(el => {
      const text = el.textContent.trim();
      el.innerHTML = '';
      const span = document.createElement('span');
      span.className = 'reveal-inner';
      span.textContent = text;
      el.appendChild(span);
    });
  }

  static initCounters() {
    const observerOptions = {
      threshold: 0.5
    };

    const observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          const el = entry.target;
          const target = parseInt(el.dataset.count, 10);
          if (isNaN(target)) return;
          const duration = 2000;
          const startTime = performance.now();

          function update(currentTime) {
            const elapsed = currentTime - startTime;
            const progress = Math.min(elapsed / duration, 1);
            const eased = 1 - Math.pow(1 - progress, 3);
            const current = Math.floor(eased * target);
            el.textContent = current.toLocaleString();
            if (progress < 1) {
              requestAnimationFrame(update);
            } else {
              el.textContent = target.toLocaleString();
            }
          }

          requestAnimationFrame(update);
          observer.unobserve(el);
        }
      });
    }, observerOptions);

    document.querySelectorAll('.counter-value').forEach(el => {
      observer.observe(el);
    });
  }

  static initParallax() {
    window.addEventListener('scroll', () => {
      const scrolled = window.pageYOffset;
      document.querySelectorAll('.parallax').forEach(el => {
        const speed = parseFloat(el.dataset.speed) || 0.5;
        el.style.transform = `translateY(${scrolled * speed}px)`;
      });
    });
  }
}

class AOSFallback {
  static init() {
    if (typeof AOS !== 'undefined') {
      AOS.init({
        duration: 800,
        once: true,
        offset: 100,
        easing: 'ease-out-cubic'
      });
    } else {
      SiteAnimations.initScrollAnimations();
    }
  }
}

if (typeof module !== 'undefined' && module.exports) {
  module.exports = { SiteAnimations, AOSFallback };
}
