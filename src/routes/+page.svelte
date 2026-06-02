<script>
  export let data;
  const { profile } = data;
</script>

<svelte:head>
  <title>Beranda — Yayasan Dhamar Kahuripan Haqqullah</title>
</svelte:head>

<!-- Hero Section -->
<section class="relative bg-primary text-white overflow-hidden">
  <div class="absolute -top-20 -right-20 w-96 h-96 rounded-full bg-primary-light opacity-20"></div>
  <div class="absolute -bottom-10 -left-10 w-64 h-64 rounded-full bg-accent opacity-10"></div>

  <div class="relative max-w-6xl mx-auto px-4 py-20 md:py-28 flex flex-col md:flex-row items-center gap-10">
    <div class="flex-1 text-center md:text-left">
      <p class="text-accent font-semibold uppercase tracking-widest text-sm mb-3">
        Yayasan Sosial & Kemasyarakatan
      </p>
      <h1 class="text-4xl md:text-5xl font-bold leading-tight mb-4">
        {profile?.name ?? 'Yayasan Dhamar Kahuripan Haqqullah'}
      </h1>
      <p class="text-lg text-green-100 mb-8 max-w-xl">
        {profile?.tagline ?? 'Berkhidmat untuk masyarakat, berlandaskan nilai-nilai kebaikan.'}
      </p>
      <div class="flex flex-wrap gap-3 justify-center md:justify-start">
        <a href="/history" class="btn-accent">Sejarah Kami</a>
        <a href="/management" class="border-2 border-white text-white px-6 py-3 rounded-lg font-semibold hover:bg-white hover:text-primary-dark transition-colors duration-200">
          Pengurus
        </a>
      </div>
    </div>

    <!-- Logo hero -->
    <div class="flex-shrink-0 flex items-center justify-center py-4">
      <div class="relative">
        <div class="absolute -inset-5 rounded-full bg-accent opacity-15 blur-md"></div>
        <div class="absolute -inset-3 rounded-full border-2 border-accent opacity-50"></div>
        <div class="absolute -inset-1 rounded-full border border-white opacity-30"></div>
        <div class="w-60 h-60 md:w-80 md:h-80 rounded-full bg-white border-4 border-accent shadow-2xl overflow-hidden flex items-center justify-center">
          <img
            src="/logo.png"
            alt="Logo Yayasan Dhamar Kahuripan Haqqullah"
            class="w-full h-full object-contain"
          />
        </div>
      </div>
    </div>
  </div>
</section>

<!-- Stats Bar -->
<section class="bg-accent py-8">
  <div class="max-w-6xl mx-auto px-4 grid grid-cols-2 md:grid-cols-3 gap-6 text-center text-primary-dark">
    <div>
      <p class="text-4xl font-bold">{data.total_members}</p>
      <p class="text-sm font-medium mt-1">Anggota Pengurus</p>
    </div>
    <div>
      <p class="text-4xl font-bold">1</p>
      <p class="text-sm font-medium mt-1">Yayasan</p>
    </div>
    <div class="col-span-2 md:col-span-1">
      <p class="text-4xl font-bold">&#x221E;</p>
      <p class="text-sm font-medium mt-1">Komitmen untuk Masyarakat</p>
    </div>
  </div>
</section>

<!-- About / Visi & Misi -->
<section class="max-w-6xl mx-auto px-4 py-16">
  <div class="grid md:grid-cols-2 gap-12 items-center">
    <div>
      <p class="section-subtitle">Tentang Kami</p>
      <h2 class="section-title">Mengenal Yayasan Dhamar Kahuripan Haqqullah</h2>
      <p class="text-gray-600 leading-relaxed mb-6">
        {profile?.description ?? 'Yayasan Dhamar Kahuripan Haqqullah adalah lembaga nirlaba yang berdedikasi untuk kemajuan masyarakat melalui pendidikan, pemberdayaan, dan pelayanan sosial yang berlandaskan nilai-nilai kemanusiaan.'}
      </p>
      <a href="/history" class="btn-primary inline-block">Baca Sejarah Lengkap &rarr;</a>
    </div>
    <div class="flex flex-col gap-5">
      <div class="card p-6 border-l-4 border-primary">
        <h3 class="text-lg font-bold text-primary mb-2">Visi</h3>
        <p class="text-gray-600 text-sm leading-relaxed">
          {profile?.vision ?? 'Menjadi yayasan terdepan dalam mendorong kemajuan dan kesejahteraan masyarakat Indonesia.'}
        </p>
      </div>
      <div class="card p-6 border-l-4 border-accent">
        <h3 class="text-lg font-bold text-primary mb-2">Misi</h3>
        <p class="text-gray-600 text-sm leading-relaxed whitespace-pre-line">
          {profile?.mission ?? 'Menyelenggarakan kegiatan pendidikan dan pemberdayaan masyarakat.\nMemberikan pelayanan sosial kepada masyarakat yang membutuhkan.\nMembina generasi penerus yang berkarakter dan berdaya saing.'}
        </p>
      </div>
    </div>
  </div>
</section>

<!-- Navigation Cards -->
<section class="bg-gray-50 py-16">
  <div class="max-w-6xl mx-auto px-4">
    <p class="section-subtitle text-center">Jelajahi</p>
    <h2 class="section-title text-center mb-10">Informasi Yayasan</h2>
    <div class="grid sm:grid-cols-2 md:grid-cols-3 gap-6">
      {#each [
        { href: '/history', icon: '📜', title: 'Sejarah Pendirian', desc: 'Perjalanan dan latar belakang berdirinya yayasan.' },
        { href: '/management', icon: '👥', title: 'Susunan Pengurus', desc: 'Kenali para pengurus dan penggerak yayasan.' },
        { href: '/contact', icon: '📍', title: 'Hubungi Kami', desc: 'Informasi kontak dan lokasi yayasan.' }
      ] as card}
        <a href={card.href} class="card p-6 hover:shadow-lg hover:-translate-y-1 transition-all duration-200 group">
          <span class="text-4xl mb-4 block">{card.icon}</span>
          <h3 class="font-bold text-primary-dark text-lg mb-2 group-hover:text-primary transition-colors">{card.title}</h3>
          <p class="text-gray-500 text-sm">{card.desc}</p>
        </a>
      {/each}
    </div>
  </div>
</section>
