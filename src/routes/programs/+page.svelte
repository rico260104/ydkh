<script>
  export let data;
  const { programs } = data;
</script>

<svelte:head>
  <title>Program & Kegiatan — Yayasan Dhamar Kahuripan Haqqullah</title>
</svelte:head>

<section class="bg-primary text-white py-16">
  <div class="max-w-4xl mx-auto px-4 text-center">
    <p class="section-subtitle text-accent">Yang Kami Lakukan</p>
    <h1 class="text-4xl md:text-5xl font-bold mb-4">Program & Kegiatan</h1>
    <p class="text-green-100 text-lg max-w-2xl mx-auto">
      Berbagai program nyata untuk memberdayakan dan meningkatkan kualitas kehidupan masyarakat.
    </p>
  </div>
</section>

<section class="max-w-6xl mx-auto px-4 py-16">
  {#if programs.length === 0}
    <p class="text-center text-gray-400 italic">Data program belum tersedia.</p>
  {:else}
    <div class="grid sm:grid-cols-2 md:grid-cols-3 gap-8">
      {#each programs as program}
        <div class="card group hover:shadow-xl hover:-translate-y-1 transition-all duration-200 overflow-hidden">
          <!-- Image / Placeholder -->
          <div class="h-48 bg-primary-light flex items-center justify-center overflow-hidden">
            {#if program.image_url}
              <img src={program.image_url} alt={program.title}
                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
            {:else}
              <span class="text-6xl opacity-60">🌱</span>
            {/if}
          </div>
          <div class="p-6">
            <h3 class="font-bold text-primary-dark text-lg mb-3 group-hover:text-primary transition-colors">
              {program.title}
            </h3>
            <p class="text-gray-500 text-sm leading-relaxed line-clamp-4">{program.description}</p>
          </div>
          <div class="px-6 pb-5">
            <span class="inline-block bg-accent text-primary-dark text-xs font-semibold px-3 py-1 rounded-full">
              Program Aktif
            </span>
          </div>
        </div>
      {/each}
    </div>
  {/if}
</section>
