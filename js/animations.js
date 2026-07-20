class SiteAnimations {
  static init() {
    this.initScrollAnimations();
    this.initTiltCards();
    this.initMagneticButtons();
    this.initCounters();
    this.initParallax();
    this.initGSAPAnimations();
    this.initFloatingIcons();
  }

  static initGSAPAnimations() {
    if (typeof gsap === 'undefined') return;

    gsap.registerEffect && gsap.registerEffect({
      name: 'fadeInUp',
      effect: (targets, config) => gsap.from(targets, {
        y: config.y || 60,
        opacity: 0,
        duration: config.duration || 1,
        stagger: config.stagger || 0.1,
        ease: 'power3.out',
        scrollTrigger: config.trigger ? {
          trigger: config.trigger,
          start: 'top 85%',
          toggleActions: 'play none none reverse'
        } : undefined
      })
    });

    const heroTitle = document.querySelector('.hero-title');
    if (heroTitle) {
      const chars = heroTitle.textContent.trim().split('');
      heroTitle.innerHTML = '';
      const wrapper = document.createElement('span');
      wrapper.style.display = 'inline-block';
      chars.forEach((char, i) => {
        const span = document.createElement('span');
        span.textContent = char === ' ' ? '\u00A0' : char;
        span.style.display = 'inline-block';
        span.style.opacity = '0';
        span.style.transform = 'translateY(40px) rotateX(40deg)';
        span.style.transition = `opacity 0.6s ease, transform 0.6s ease`;
        span.style.transitionDelay = `${i * 0.03}s`;
        wrapper.appendChild(span);
      });
      heroTitle.innerHTML = '';
      heroTitle.appendChild(wrapper);

      requestAnimationFrame(() => {
        wrapper.querySelectorAll('span').forEach((span, i) => {
          setTimeout(() => {
            span.style.opacity = '1';
            span.style.transform = 'translateY(0) rotateX(0deg)';
          }, i * 30);
        });
      });
    }

    const heroSubtitle = document.querySelector('.hero-subtitle');
    if (heroSubtitle) {
      gsap.from(heroSubtitle, {
        y: 30,
        opacity: 0,
        duration: 1,
        delay: 0.8,
        ease: 'power3.out'
      });
    }

    const heroActions = document.querySelector('.hero-actions');
    if (heroActions) {
      gsap.from(heroActions.children, {
        y: 30,
        opacity: 0,
        duration: 0.8,
        stagger: 0.15,
        delay: 1.2,
        ease: 'back.out(1.7)'
      });
    }

    const heroBadge = document.querySelector('.hero-badge');
    if (heroBadge) {
      gsap.from(heroBadge, {
        y: 20,
        opacity: 0,
        duration: 0.6,
        delay: 0.3,
        ease: 'power3.out'
      });
    }

    const heroStats = document.querySelector('.hero-stats');
    if (heroStats) {
      gsap.from(heroStats, {
        y: 40,
        opacity: 0,
        duration: 1,
        delay: 1.6,
        ease: 'power3.out'
      });
    }

    gsap.utils.toArray('.section-header[data-gsap]').forEach(header => {
      gsap.from(header, {
        y: 50,
        opacity: 0,
        duration: 1,
        ease: 'power3.out',
        scrollTrigger: {
          trigger: header,
          start: 'top 80%',
          toggleActions: 'play none none reverse'
        }
      });
    });

    document.querySelectorAll('.glass-card, .service-card, .why-card, .tech-card, .industry-card, .testimonial-card, .career-card, .portfolio-card').forEach(card => {
      if (card.closest('.stagger-container')) return;
      gsap.from(card, {
        y: 50,
        opacity: 0,
        duration: 0.7,
        ease: 'power2.out',
        scrollTrigger: {
          trigger: card,
          start: 'top 85%',
          toggleActions: 'play none none reverse'
        }
      });
    });

    gsap.utils.toArray('.stat-item').forEach(stat => {
      gsap.from(stat, {
        scale: 0.8,
        opacity: 0,
        duration: 0.8,
        ease: 'back.out(1.7)',
        scrollTrigger: {
          trigger: stat,
          start: 'top 85%',
          toggleActions: 'play none none reverse'
        }
      });
    });
  }

  static initFloatingIcons() {
    document.querySelectorAll('.float-icon').forEach(icon => {
      const delay = parseFloat(icon.dataset.delay) || 0;
      const duration = parseFloat(icon.dataset.duration) || 3;
      const distance = parseFloat(icon.dataset.distance) || 15;

      if (typeof gsap !== 'undefined') {
        gsap.to(icon, {
          y: distance,
          duration: duration,
          delay: delay,
          repeat: -1,
          yoyo: true,
          ease: 'sine.inOut'
        });
      }
    });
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

          if (typeof gsap !== 'undefined') {
            const obj = { val: 0 };
            gsap.to(obj, {
              val: target,
              duration: 2,
              ease: 'power3.out',
              onUpdate: () => {
                el.textContent = Math.floor(obj.val).toLocaleString();
              }
            });
          } else {
            const duration = 2000;
            const startTime = performance.now();
            function update(currentTime) {
              const elapsed = currentTime - startTime;
              const progress = Math.min(elapsed / duration, 1);
              const eased = 1 - Math.pow(1 - progress, 3);
              const current = Math.floor(eased * target);
              el.textContent = current.toLocaleString();
              if (progress < 1) requestAnimationFrame(update);
              else el.textContent = target.toLocaleString();
            }
            requestAnimationFrame(update);
          }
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
