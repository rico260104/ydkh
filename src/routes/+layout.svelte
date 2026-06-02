<script>
  import '../app.css';
  import { page } from '$app/stores';

  const navLinks = [
    { href: '/', label: 'Beranda' },
    { href: '/history', label: 'Sejarah' },
    { href: '/management', label: 'Pengurus' },
    { href: '/contact', label: 'Kontak' }
  ];

  let mobileMenuOpen = false;
  function toggleMenu() { mobileMenuOpen = !mobileMenuOpen; }
</script>

<!-- Navbar -->
<header class="bg-primary shadow-md sticky top-0 z-50">
  <div class="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between">
    <!-- Logo & Name -->
    <a href="/" class="flex items-center gap-3">
      <img src="/logo.png" alt="Logo YDKH" class="h-12 w-12 object-contain rounded-full bg-white p-0.5" />
      <span class="text-white font-bold text-sm leading-tight hidden sm:block">
        Yayasan Dhamar<br />Kahuripan Haqqullah
      </span>
    </a>

    <!-- Desktop nav -->
    <nav class="hidden md:flex items-center gap-1">
      {#each navLinks as link}
        <a
          href={link.href}
          class="px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-200
            {$page.url.pathname === link.href
              ? 'bg-accent text-primary-dark'
              : 'text-white hover:bg-primary-light'}"
        >
          {link.label}
        </a>
      {/each}
    </nav>

    <!-- Mobile hamburger -->
    <button
      class="md:hidden text-white p-2 rounded-lg hover:bg-primary-light transition-colors"
      on:click={toggleMenu}
      aria-label="Toggle menu"
    >
      <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        {#if mobileMenuOpen}
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
        {:else}
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
        {/if}
      </svg>
    </button>
  </div>

  <!-- Mobile menu -->
  {#if mobileMenuOpen}
    <nav class="md:hidden bg-primary-dark px-4 pb-4 flex flex-col gap-1">
      {#each navLinks as link}
        <a
          href={link.href}
          class="px-4 py-2 rounded-lg text-sm font-medium text-white hover:bg-primary-light transition-colors"
          on:click={() => { mobileMenuOpen = false; }}
        >
          {link.label}
        </a>
      {/each}
    </nav>
  {/if}
</header>

<!-- Page content -->
<main>
  <slot />
</main>

<!-- Footer -->
<footer class="bg-primary-dark text-white mt-16">
  <div class="max-w-6xl mx-auto px-4 py-10 grid grid-cols-1 md:grid-cols-3 gap-8">
    <!-- Brand -->
    <div class="flex flex-col items-start gap-3">
      <img src="/logo.png" alt="Logo YDKH" class="h-16 w-16 object-contain rounded-full bg-white p-1" />
      <p class="font-bold text-accent">Yayasan Dhamar Kahuripan Haqqullah</p>
      <p class="text-sm text-gray-300">Berkhidmat untuk umat, berlandaskan kebenaran ilahi.</p>
    </div>

    <!-- Quick links -->
    <div>
      <h3 class="font-semibold text-accent mb-3 uppercase tracking-wider text-sm">Navigasi</h3>
      <ul class="space-y-2">
        {#each navLinks as link}
          <li>
            <a href={link.href} class="text-gray-300 hover:text-accent text-sm transition-colors">
              {link.label}
            </a>
          </li>
        {/each}
      </ul>
    </div>

    <!-- Contact info (placeholder) -->
    <div>
      <h3 class="font-semibold text-accent mb-3 uppercase tracking-wider text-sm">Kontak</h3>
      <address class="not-italic text-sm text-gray-300 space-y-1">
        <p>Indonesia</p>
        <a href="/contact" class="hover:text-accent transition-colors">Lihat detail kontak &rarr;</a>
      </address>
    </div>
  </div>

  <div class="border-t border-primary text-center py-4 text-xs text-gray-400">
    &copy; {new Date().getFullYear()} Yayasan Dhamar Kahuripan Haqqullah. Hak cipta dilindungi.
  </div>
</footer>
