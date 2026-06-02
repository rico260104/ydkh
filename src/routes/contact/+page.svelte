<script>
  export let data;
  const { contact } = data;
</script>

<svelte:head>
  <title>Kontak — Yayasan Dhamar Kahuripan Haqqullah</title>
</svelte:head>

<!-- Page Header -->
<section class="bg-primary text-white py-16">
  <div class="max-w-4xl mx-auto px-4 text-center">
    <p class="section-subtitle text-accent">Hubungi Kami</p>
    <h1 class="text-4xl md:text-5xl font-bold mb-4">Informasi Kontak</h1>
    <p class="text-green-100 text-lg max-w-2xl mx-auto">
      Jangan ragu untuk menghubungi kami. Kami siap melayani dengan sepenuh hati.
    </p>
  </div>
</section>

<!-- Contact Cards -->
<section class="max-w-4xl mx-auto px-4 py-16">
  <div class="grid md:grid-cols-3 gap-6 mb-12">
    <!-- Address -->
    <div class="card p-6 text-center group hover:border-primary hover:border transition-colors duration-200">
      <div class="w-14 h-14 rounded-full bg-primary flex items-center justify-center mx-auto mb-4">
        <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
        </svg>
      </div>
      <h3 class="font-bold text-primary-dark mb-2">Alamat</h3>
      <p class="text-gray-600 text-sm leading-relaxed">
        {contact?.address ?? 'Alamat belum tersedia.'}
      </p>
    </div>

    <!-- Email -->
    <div class="card p-6 text-center group hover:border-primary hover:border transition-colors duration-200">
      <div class="w-14 h-14 rounded-full bg-primary flex items-center justify-center mx-auto mb-4">
        <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
        </svg>
      </div>
      <h3 class="font-bold text-primary-dark mb-2">Email</h3>
      {#if contact?.email}
        <a href="mailto:{contact.email}" class="text-primary hover:text-primary-dark text-sm transition-colors">
          {contact.email}
        </a>
      {:else}
        <p class="text-gray-400 text-sm italic">Belum tersedia</p>
      {/if}
    </div>

    <!-- Phone -->
    <div class="card p-6 text-center group hover:border-primary hover:border transition-colors duration-200">
      <div class="w-14 h-14 rounded-full bg-primary flex items-center justify-center mx-auto mb-4">
        <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
        </svg>
      </div>
      <h3 class="font-bold text-primary-dark mb-2">Telepon</h3>
      {#if contact?.phone}
        <a href="tel:{contact.phone}" class="text-primary hover:text-primary-dark text-sm transition-colors">
          {contact.phone}
        </a>
      {:else}
        <p class="text-gray-400 text-sm italic">Belum tersedia</p>
      {/if}
    </div>
  </div>

  <!-- Google Maps embed (optional) -->
  {#if contact?.maps_embed_url}
    <div class="card overflow-hidden">
      <h3 class="font-bold text-primary-dark px-6 pt-5 mb-3">Lokasi</h3>
      <iframe
        src={contact.maps_embed_url}
        title="Peta Lokasi Yayasan"
        class="w-full h-64 md:h-96 border-0"
        allowfullscreen
        loading="lazy"
        referrerpolicy="no-referrer-when-downgrade"
      ></iframe>
    </div>
  {/if}
</section>
