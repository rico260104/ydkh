<script>
  export let data;
  const { members } = data;
</script>

<svelte:head>
  <title>Pengurus — Yayasan Dhamar Kahuripan Haqqullah</title>
</svelte:head>

<!-- Page Header -->
<section class="bg-primary text-white py-16">
  <div class="max-w-4xl mx-auto px-4 text-center">
    <p class="section-subtitle text-accent">Struktur Organisasi</p>
    <h1 class="text-4xl md:text-5xl font-bold mb-4">Susunan Pengurus</h1>
    <p class="text-green-100 text-lg max-w-2xl mx-auto">
      Para pengurus yang berdedikasi menjalankan amanah dan visi Yayasan Dhamar Kahuripan Haqqullah.
    </p>
  </div>
</section>

<!-- Members Grid -->
<section class="max-w-6xl mx-auto px-4 py-16">
  {#if members.length === 0}
    <p class="text-center text-gray-400 italic">Data pengurus belum tersedia.</p>
  {:else}
    <div class="grid sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">
      {#each members as member}
        <div class="card group hover:shadow-xl hover:-translate-y-1 transition-all duration-200">
          <!-- Photo -->
          <div class="relative overflow-hidden bg-primary-light h-52 flex items-center justify-center">
            {#if member.photo_url}
              <img
                src={member.photo_url}
                alt={member.name}
                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
              />
            {:else}
              <!-- Fallback avatar -->
              <div class="w-24 h-24 rounded-full bg-white flex items-center justify-center text-primary text-4xl font-bold">
                {member.name.charAt(0).toUpperCase()}
              </div>
            {/if}
            <!-- Position badge -->
            <div class="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-primary to-transparent py-4 px-3">
              <p class="text-accent text-xs font-bold uppercase tracking-wide text-center">{member.position}</p>
            </div>
          </div>

          <!-- Info -->
          <div class="p-4 text-center">
            <h3 class="font-bold text-primary-dark text-base mb-1">{member.name}</h3>
            {#if member.bio}
              <p class="text-gray-500 text-xs leading-relaxed line-clamp-3">{member.bio}</p>
            {/if}
          </div>
        </div>
      {/each}
    </div>
  {/if}
</section>
