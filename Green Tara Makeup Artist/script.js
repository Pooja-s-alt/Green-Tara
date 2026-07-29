/**
 * Green Tara Makeup Artist - Complete Interaction & Animation Engine
 */

document.addEventListener('DOMContentLoaded', () => {

  // ==========================================
  // 1. FLOATING GOLD DUST PARTICLES CANVAS
  // ==========================================
  const particleCanvas = document.createElement('canvas');
  particleCanvas.id = 'gold-particles-canvas';
  document.body.appendChild(particleCanvas);

  const ctx = particleCanvas.getContext('2d');
  let width = particleCanvas.width = window.innerWidth;
  let height = particleCanvas.height = window.innerHeight;

  window.addEventListener('resize', () => {
    width = particleCanvas.width = window.innerWidth;
    height = particleCanvas.height = window.innerHeight;
  });

  const particles = [];
  const particleCount = 45;

  class GoldParticle {
    constructor() { this.reset(); }
    reset() {
      this.x = Math.random() * width;
      this.y = Math.random() * height;
      this.size = Math.random() * 2 + 0.6;
      this.speedY = -(Math.random() * 0.3 + 0.1);
      this.speedX = (Math.random() - 0.5) * 0.2;
      this.opacity = Math.random() * 0.6 + 0.2;
      this.fadeSpeed = Math.random() * 0.006 + 0.002;
    }
    update() {
      this.y += this.speedY;
      this.x += this.speedX;
      this.opacity += this.fadeSpeed;
      if (this.opacity > 0.75 || this.opacity < 0.15) {
        this.fadeSpeed = -this.fadeSpeed;
      }
      if (this.y < 0) {
        this.y = height + 10;
        this.x = Math.random() * width;
      }
    }
    draw() {
      ctx.beginPath();
      ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
      ctx.fillStyle = `rgba(212, 175, 55, ${this.opacity})`;
      ctx.shadowBlur = 6;
      ctx.shadowColor = '#F3E5AB';
      ctx.fill();
    }
  }

  for (let i = 0; i < particleCount; i++) {
    particles.push(new GoldParticle());
  }

  function animateParticles() {
    ctx.clearRect(0, 0, width, height);
    particles.forEach(p => {
      p.update();
      p.draw();
    });
    requestAnimationFrame(animateParticles);
  }
  animateParticles();


  // ==========================================
  // 2. DIRECTIONAL SECTION SCROLL REVEAL OBSERVER
  // ==========================================
  const revealElements = document.querySelectorAll('.reveal-from-left, .reveal-from-right, .reveal-from-bottom, .reveal-scale-up');

  const revealObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('revealed');
      }
    });
  }, {
    threshold: 0.12,
    rootMargin: '0px 0px -40px 0px'
  });

  revealElements.forEach(el => revealObserver.observe(el));


  // ==========================================
  // 3. 3D CARD PERSPECTIVE TILT TRANSFORMATIONS
  // ==========================================
  const tiltCards = document.querySelectorAll('.service-card, .stat-card, .why-card, .hero-image-frame');

  tiltCards.forEach(card => {
    card.addEventListener('mousemove', (e) => {
      const rect = card.getBoundingClientRect();
      const x = e.clientX - rect.left;
      const y = e.clientY - rect.top;
      const centerX = rect.width / 2;
      const centerY = rect.height / 2;
      const rotateX = ((y - centerY) / centerY) * -6;
      const rotateY = ((x - centerX) / centerX) * 6;

      card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) translateY(-6px)`;
    });

    card.addEventListener('mouseleave', () => {
      card.style.transform = 'perspective(1000px) rotateX(0deg) rotateY(0deg) translateY(0px)';
    });
  });


  // ==========================================
  // 4. PORTFOLIO GALLERY FILTERS & LIGHTBOX MODAL
  // ==========================================
  const filterBtns = document.querySelectorAll('.filter-btn');
  const portfolioItems = document.querySelectorAll('.portfolio-item');
  const lightbox = document.getElementById('lightbox');
  const lightboxImg = document.getElementById('lightbox-img');
  const lightboxCaption = document.getElementById('lightbox-caption');
  const lightboxClose = document.getElementById('lightbox-close');
  const lightboxPrev = document.getElementById('lightbox-prev');
  const lightboxNext = document.getElementById('lightbox-next');
  let currentImageIndex = 0;
  let visibleItems = Array.from(portfolioItems);

  filterBtns.forEach(btn => {
    btn.addEventListener('click', () => {
      filterBtns.forEach(b => b.classList.remove('active'));
      btn.classList.add('active');

      const filter = btn.getAttribute('data-filter');
      visibleItems = [];

      portfolioItems.forEach(item => {
        const category = item.getAttribute('data-category');
        if (filter === 'all' || category === filter) {
          item.style.display = 'block';
          visibleItems.push(item);
        } else {
          item.style.display = 'none';
        }
      });
    });
  });

  portfolioItems.forEach((item) => {
    item.addEventListener('click', () => {
      currentImageIndex = visibleItems.indexOf(item);
      if (currentImageIndex === -1) currentImageIndex = 0;
      openLightbox(visibleItems[currentImageIndex]);
    });
  });

  function openLightbox(item) {
    if (!item) return;
    const src = item.getAttribute('data-src') || item.querySelector('img').src;
    const title = item.getAttribute('data-title') || '';
    lightboxImg.src = src;
    lightboxCaption.innerText = title;
    lightbox.classList.add('active');
  }

  function closeLightbox() {
    if (lightbox) lightbox.classList.remove('active');
  }

  if (lightboxClose) lightboxClose.addEventListener('click', closeLightbox);

  if (lightboxPrev) {
    lightboxPrev.addEventListener('click', (e) => {
      e.stopPropagation();
      currentImageIndex = (currentImageIndex - 1 + visibleItems.length) % visibleItems.length;
      openLightbox(visibleItems[currentImageIndex]);
    });
  }

  if (lightboxNext) {
    lightboxNext.addEventListener('click', (e) => {
      e.stopPropagation();
      currentImageIndex = (currentImageIndex + 1) % visibleItems.length;
      openLightbox(visibleItems[currentImageIndex]);
    });
  }

  if (lightbox) {
    lightbox.addEventListener('click', (e) => {
      if (e.target === lightbox) closeLightbox();
    });
  }


  // ==========================================
  // 5. TESTIMONIALS CAROUSEL
  // ==========================================
  const testimonialSlides = document.querySelectorAll('.testimonial-slide');
  const carouselDots = document.querySelectorAll('.carousel-dot');
  let currentSlide = 0;
  let slideInterval;

  function showSlide(index) {
    testimonialSlides.forEach(slide => slide.classList.remove('active'));
    carouselDots.forEach(dot => dot.classList.remove('active'));

    currentSlide = (index + testimonialSlides.length) % testimonialSlides.length;
    if (testimonialSlides[currentSlide]) testimonialSlides[currentSlide].classList.add('active');
    if (carouselDots[currentSlide]) carouselDots[currentSlide].classList.add('active');
  }

  function startSlideTimer() {
    slideInterval = setInterval(() => {
      showSlide(currentSlide + 1);
    }, 5000);
  }

  carouselDots.forEach((dot, index) => {
    dot.addEventListener('click', () => {
      clearInterval(slideInterval);
      showSlide(index);
      startSlideTimer();
    });
  });

  if (testimonialSlides.length > 0) {
    startSlideTimer();
  }


  // ==========================================
  // 6. FAQ ACCORDION
  // ==========================================
  const faqItems = document.querySelectorAll('.faq-item');

  faqItems.forEach(item => {
    const header = item.querySelector('.faq-header');
    if (header) {
      header.addEventListener('click', () => {
        const isActive = item.classList.contains('active');
        faqItems.forEach(i => i.classList.remove('active'));
        if (!isActive) {
          item.classList.add('active');
        }
      });
    }
  });


  // ==========================================
  // 7. BOOKING FORM & TOAST MODAL
  // ==========================================
  const bookingForm = document.getElementById('booking-form');
  const toastModal = document.getElementById('toast-modal');
  const toastMessage = document.getElementById('toast-message');

  if (bookingForm) {
    bookingForm.addEventListener('submit', (e) => {
      e.preventDefault();
      const name = document.getElementById('name').value;
      const date = document.getElementById('date').value;
      const occasion = document.getElementById('occasion').value;

      if (toastModal && toastMessage) {
        toastMessage.innerHTML = `<i class="fa-solid fa-circle-check" style="color:var(--secondary);"></i> Thank you <strong>${name}</strong>! Your appointment inquiry for <strong>${occasion}</strong> on <strong>${date}</strong> has been received. Green Tara will call you shortly!`;
        toastModal.classList.add('show');

        setTimeout(() => {
          toastModal.classList.remove('show');
        }, 5000);
      }

      bookingForm.reset();
    });
  }


  // ==========================================
  // 8. MOBILE NAVIGATION TOGGLE
  // ==========================================
  const mobileToggle = document.getElementById('mobile-toggle');
  const navMenu = document.getElementById('nav-menu');

  if (mobileToggle && navMenu) {
    mobileToggle.addEventListener('click', () => {
      const isVisible = navMenu.style.display === 'flex';
      if (isVisible) {
        navMenu.style.display = 'none';
      } else {
        navMenu.style.display = 'flex';
        navMenu.style.flexDirection = 'column';
        navMenu.style.position = 'absolute';
        navMenu.style.top = '70px';
        navMenu.style.left = '0';
        navMenu.style.width = '100%';
        navMenu.style.background = '#041B15';
        navMenu.style.padding = '20px';
        navMenu.style.borderBottom = '1px solid rgba(212, 175, 55, 0.3)';
      }
    });
  }

});
