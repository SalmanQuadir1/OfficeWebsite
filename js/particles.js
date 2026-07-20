class ParticleBackground {
  constructor(containerId) {
    this.container = document.getElementById(containerId);
    if (!this.container) return;
    this.scene = new THREE.Scene();
    this.camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
    this.renderer = new THREE.WebGLRenderer({
      alpha: true,
      antialias: true
    });
    this.renderer.setSize(window.innerWidth, window.innerHeight);
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    this.container.appendChild(this.renderer.domElement);
    this.particles = [];
    this.mouseX = 0;
    this.mouseY = 0;
    this.init();
    this.animate();
    this.handleResize();
    this.handleMouse();
  }

  init() {
    const count = 80;
    const geometry = new THREE.BufferGeometry();
    const positions = new Float32Array(count * 3);
    const sizes = new Float32Array(count);

    for (let i = 0; i < count; i++) {
      positions[i * 3] = (Math.random() - 0.5) * 20;
      positions[i * 3 + 1] = (Math.random() - 0.5) * 20;
      positions[i * 3 + 2] = (Math.random() - 0.5) * 10 - 5;
      sizes[i] = Math.random() * 0.15 + 0.05;
    }

    geometry.setAttribute('position', new THREE.BufferAttribute(positions, 3));
    geometry.setAttribute('size', new THREE.BufferAttribute(sizes, 1));

    const material = new THREE.PointsMaterial({
      color: 0x2563EB,
      size: 0.08,
      transparent: true,
      opacity: 0.6,
      blending: THREE.AdditiveBlending,
      sizeAttenuation: true
    });

    this.particleSystem = new THREE.Points(geometry, material);
    this.scene.add(this.particleSystem);

    const geometry2 = new THREE.BufferGeometry();
    const positions2 = new Float32Array(count * 3);
    const sizes2 = new Float32Array(count);

    for (let i = 0; i < count; i++) {
      positions2[i * 3] = (Math.random() - 0.5) * 20;
      positions2[i * 3 + 1] = (Math.random() - 0.5) * 20;
      positions2[i * 3 + 2] = (Math.random() - 0.5) * 10 - 5;
      sizes2[i] = Math.random() * 0.12 + 0.03;
    }

    geometry2.setAttribute('position', new THREE.BufferAttribute(positions2, 3));
    geometry2.setAttribute('size', new THREE.BufferAttribute(sizes2, 1));

    const material2 = new THREE.PointsMaterial({
      color: 0x7C3AED,
      size: 0.06,
      transparent: true,
      opacity: 0.4,
      blending: THREE.AdditiveBlending,
      sizeAttenuation: true
    });

    this.particleSystem2 = new THREE.Points(geometry2, material2);
    this.scene.add(this.particleSystem2);

    this.camera.position.z = 8;
  }

  animate() {
    requestAnimationFrame(() => this.animate());

    const time = Date.now() * 0.0001;
    const positions = this.particleSystem.geometry.attributes.position.array;
    const positions2 = this.particleSystem2.geometry.attributes.position.array;

    for (let i = 0; i < positions.length / 3; i++) {
      positions[i * 3 + 1] += Math.sin(time + i) * 0.001;
      positions[i * 3] += Math.cos(time + i) * 0.001;
    }

    for (let i = 0; i < positions2.length / 3; i++) {
      positions2[i * 3 + 1] += Math.sin(time * 1.3 + i * 2) * 0.0008;
      positions2[i * 3] += Math.cos(time * 1.3 + i * 2) * 0.0008;
    }

    this.particleSystem.geometry.attributes.position.needsUpdate = true;
    this.particleSystem2.geometry.attributes.position.needsUpdate = true;

    this.particleSystem.rotation.y += 0.0002;
    this.particleSystem2.rotation.y -= 0.0003;

    this.particleSystem.rotation.x += Math.sin(time * 0.5) * 0.0001;
    this.particleSystem2.rotation.x += Math.cos(time * 0.5) * 0.0001;

    this.renderer.render(this.scene, this.camera);
  }

  handleResize() {
    window.addEventListener('resize', () => {
      this.camera.aspect = window.innerWidth / window.innerHeight;
      this.camera.updateProjectionMatrix();
      this.renderer.setSize(window.innerWidth, window.innerHeight);
    });
  }

  handleMouse() {
    document.addEventListener('mousemove', (e) => {
      this.mouseX = (e.clientX / window.innerWidth - 0.5) * 2;
      this.mouseY = (e.clientY / window.innerHeight - 0.5) * 2;
      this.particleSystem.rotation.y += this.mouseX * 0.0005;
      this.particleSystem.rotation.x += this.mouseY * 0.0003;
      this.particleSystem2.rotation.y += this.mouseX * 0.0003;
      this.particleSystem2.rotation.x += this.mouseY * 0.0002;
    });
  }
}

class ParticlesJS {
  static init() {
    if (typeof THREE !== 'undefined') {
      new ParticleBackground('hero-canvas');
    }
  }
}

if (typeof module !== 'undefined' && module.exports) {
  module.exports = { ParticleBackground, ParticlesJS };
}
