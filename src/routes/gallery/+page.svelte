<script>
  export let data;
  const { items } = data;

  let selected = null;
</script>

<svelte:head>
  <title>Galeri — Yayasan Dhamar Kahuripan Haqqullah</title>
</svelte:head>

<section class="bg-primary text-white py-16">
  <div class="max-w-4xl mx-auto px-4 text-center">
    <p class="section-subtitle text-accent">Dokumentasi</p>
    <h1 class="text-4xl md:text-5xl font-bold mb-4">Galeri Kegiatan</h1>
    <p class="text-green-100 text-lg max-w-2xl mx-auto">
      Momen dan dokumentasi dari berbagai kegiatan yang telah kami laksanakan.
    </p>
  </div>
</section>

<section class="max-w-6xl mx-auto px-4 py-16">
  {#if items.length === 0}
    <p class="text-center text-gray-400 italic">Belum ada foto yang diunggah.</p>
  {:else}
    <div class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-4">
      {#each items as item}
        <button
          class="group relative overflow-hidden rounded-xl aspect-square bg-primary-light cursor-pointer border-0 p-0"
          on:click={() => selected = item}
        >
          {#if item.image_url}
            <img src={item.image_url} alt={item.caption ?? ''}
              class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-300" />
          {:else}
            <div class="w-full h-full flex items-center justify-center text-4xl opacity-50">📷</div>
          {/if}
          {#if item.caption}
            <div class="absolute inset-0 bg-primary bg-opacity-0 group-hover:bg-opacity-60 transition-all duration-300 flex items-end">
              <p class="text-white text-xs p-3 translate-y-full group-hover:translate-y-0 transition-transform duration-300">
                {item.caption}
              </p>
            </div>
          {/if}
        </button>
      {/each}
    </div>
  {/if}
</section>

<!-- Lightbox -->
{#if selected}
  <div class="fixed inset-0 bg-black bg-opacity-80 z-50 flex items-center justify-center p-4"
    on:click={() => selected = null}>
    <div class="max-w-3xl w-full" on:click|stopPropagation>
      {#if selected.image_url}
        <img src={selected.image_url} alt={selected.caption ?? ''} class="w-full rounded-xl shadow-2xl" />
      {/if}
      {#if selected.caption}
        <p class="text-white text-center mt-4 text-sm">{selected.caption}</p>
      {/if}
      <button class="absolute top-4 right-4 text-white text-3xl leading-none hover:text-accent transition-colors"
        on:click={() => selected = null}>&times;</button>
    </div>
  </div>
{/if}
