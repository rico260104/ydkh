<script>
  import { enhance } from '$app/forms';
  export let data;
  export let form;
  const { contact } = data;
</script>

<svelte:head>
  <title>Kontak — Yayasan Dhamar Kahuripan Haqqullah</title>
</svelte:head>

<section class="bg-primary text-white py-16">
  <div class="max-w-4xl mx-auto px-4 text-center">
    <p class="section-subtitle text-accent">Hubungi Kami</p>
    <h1 class="text-4xl md:text-5xl font-bold mb-4">Informasi Kontak</h1>
    <p class="text-green-100 text-lg max-w-2xl mx-auto">
      Jangan ragu untuk menghubungi kami. Kami siap melayani dengan sepenuh hati.
    </p>
  </div>
</section>

<section class="max-w-5xl mx-auto px-4 py-16">
  <!-- Info Cards -->
  <div class="grid md:grid-cols-3 gap-6 mb-12">
    <div class="card p-6 text-center hover:border-primary hover:border transition-colors duration-200">
      <div class="w-14 h-14 rounded-full bg-primary flex items-center justify-center mx-auto mb-4">
        <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
        </svg>
      </div>
      <h3 class="font-bold text-primary-dark mb-2">Alamat</h3>
      <p class="text-gray-600 text-sm leading-relaxed">{contact?.address ?? 'Alamat belum tersedia.'}</p>
    </div>

    <div class="card p-6 text-center hover:border-primary hover:border transition-colors duration-200">
      <div class="w-14 h-14 rounded-full bg-primary flex items-center justify-center mx-auto mb-4">
        <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
        </svg>
      </div>
      <h3 class="font-bold text-primary-dark mb-2">Email</h3>
      {#if contact?.email}
        <a href="mailto:{contact.email}" class="text-primary hover:text-primary-dark text-sm">{contact.email}</a>
      {:else}
        <p class="text-gray-400 text-sm italic">Belum tersedia</p>
      {/if}
    </div>

    <div class="card p-6 text-center hover:border-primary hover:border transition-colors duration-200">
      <div class="w-14 h-14 rounded-full bg-primary flex items-center justify-center mx-auto mb-4">
        <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z"/>
        </svg>
      </div>
      <h3 class="font-bold text-primary-dark mb-2">Telepon</h3>
      {#if contact?.phone}
        <a href="tel:{contact.phone}" class="text-primary hover:text-primary-dark text-sm">{contact.phone}</a>
      {:else}
        <p class="text-gray-400 text-sm italic">Belum tersedia</p>
      {/if}
    </div>
  </div>

  <!-- Contact Form -->
  <div class="grid md:grid-cols-2 gap-10">
    <div>
      <h2 class="section-title mb-2">Kirim Pesan</h2>
      <p class="text-gray-500 text-sm mb-6">Isi formulir di bawah ini dan kami akan segera menghubungi Anda.</p>

      {#if form?.success}
        <div class="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded-lg mb-4 text-sm">
          Pesan Anda berhasil dikirim. Terima kasih!
        </div>
      {/if}
      {#if form?.error}
        <div class="bg-red-50 border border-red-200 text-red-600 px-4 py-3 rounded-lg mb-4 text-sm">
          {form.error}
        </div>
      {/if}

      <form method="POST" use:enhance class="flex flex-col gap-4">
        <div>
          <label for="name" class="block text-sm font-medium text-gray-700 mb-1">Nama Lengkap</label>
          <input id="name" name="name" type="text" required
            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
            placeholder="Nama Anda" />
        </div>
        <div>
          <label for="email" class="block text-sm font-medium text-gray-700 mb-1">Email</label>
          <input id="email" name="email" type="email" required
            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
            placeholder="email@contoh.com" />
        </div>
        <div>
          <label for="message" class="block text-sm font-medium text-gray-700 mb-1">Pesan</label>
          <textarea id="message" name="message" rows="5" required
            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-none"
            placeholder="Tuliskan pesan Anda..."></textarea>
        </div>
        <button type="submit" class="btn-primary w-full">Kirim Pesan</button>
      </form>
    </div>

    <!-- Maps -->
    <div>
      {#if contact?.maps_embed_url}
        <div class="card overflow-hidden h-full min-h-64">
          <iframe src={contact.maps_embed_url} title="Peta Lokasi"
            class="w-full h-full min-h-64 border-0" allowfullscreen loading="lazy"
            referrerpolicy="no-referrer-when-downgrade"></iframe>
        </div>
      {:else}
        <div class="card p-8 h-full flex items-center justify-center text-center">
          <div>
            <span class="text-6xl block mb-4">🗺️</span>
            <p class="text-gray-400 text-sm">Peta lokasi belum tersedia.</p>
          </div>
        </div>
      {/if}
    </div>
  </div>
</section>
