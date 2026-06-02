<script>
  export let data;
  const { entries } = data;
</script>

<svelte:head>
  <title>Sejarah Pendirian — Yayasan Dhamar Kahuripan Haqqullah</title>
</svelte:head>

<!-- Page Header -->
<section class="bg-primary text-white py-16">
  <div class="max-w-4xl mx-auto px-4 text-center">
    <p class="section-subtitle text-accent">Perjalanan Kami</p>
    <h1 class="text-4xl md:text-5xl font-bold mb-4">Sejarah Pendirian</h1>
    <p class="text-green-100 text-lg max-w-2xl mx-auto">
      Mengenal akar dan perjalanan Yayasan Dhamar Kahuripan Haqqullah sejak awal berdiri hingga hari ini.
    </p>
  </div>
</section>

<!-- Timeline -->
<section class="max-w-4xl mx-auto px-4 py-16">
  {#if entries.length === 0}
    <p class="text-center text-gray-400 italic">Data sejarah belum tersedia.</p>
  {:else}
    <div class="relative">
      <!-- Vertical line -->
      <div class="absolute left-6 md:left-1/2 top-0 bottom-0 w-0.5 bg-primary-light -translate-x-1/2"></div>

      {#each entries as entry, i}
        <div class="relative flex flex-col md:flex-row {i % 2 === 0 ? 'md:flex-row' : 'md:flex-row-reverse'} items-start md:items-center gap-4 mb-12">
          <!-- Year badge (center dot) -->
          <div class="absolute left-6 md:left-1/2 -translate-x-1/2 w-12 h-12 rounded-full bg-primary border-4 border-accent flex items-center justify-center z-10 flex-shrink-0">
            <span class="text-white text-xs font-bold leading-none text-center">{entry.year}</span>
          </div>

          <!-- Card -->
          <div class="ml-20 md:ml-0 md:w-[45%] {i % 2 === 0 ? 'md:mr-auto md:pr-8' : 'md:ml-auto md:pl-8'}">
            <div class="card p-6 hover:shadow-lg transition-shadow duration-200">
              <span class="inline-block bg-accent text-primary-dark text-xs font-bold px-3 py-1 rounded-full mb-3">
                {entry.year}
              </span>
              <h2 class="text-xl font-bold text-primary-dark mb-3">{entry.title}</h2>
              <p class="text-gray-600 leading-relaxed text-sm whitespace-pre-line">{entry.description}</p>
            </div>
          </div>
        </div>
      {/each}
    </div>
  {/if}
</section>
