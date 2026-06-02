<script>
  export let data;
  const { profile, milestones } = data;
</script>

<svelte:head>
  <title>Tentang Kami — Yayasan Dhamar Kahuripan Haqqullah</title>
</svelte:head>

<!-- Header -->
<section class="bg-primary text-white py-16">
  <div class="max-w-4xl mx-auto px-4 text-center">
    <p class="section-subtitle text-accent">Mengenal Kami</p>
    <h1 class="text-4xl md:text-5xl font-bold mb-4">Tentang Yayasan</h1>
    <p class="text-green-100 text-lg max-w-2xl mx-auto">
      Sejarah, visi, misi, dan perjalanan Yayasan Dhamar Kahuripan Haqqullah.
    </p>
  </div>
</section>

<!-- Founding Story -->
<section class="max-w-4xl mx-auto px-4 py-16">
  <p class="section-subtitle">Latar Belakang</p>
  <h2 class="section-title mb-6">Sejarah Pendirian</h2>
  <div class="prose prose-lg text-gray-600 leading-relaxed">
    <p class="whitespace-pre-line">
      {profile?.founding_story ?? 'Yayasan Dhamar Kahuripan Haqqullah didirikan atas dorongan kepedulian terhadap kondisi masyarakat yang memerlukan perhatian dan pemberdayaan. Berawal dari inisiatif sekelompok individu yang berdedikasi, yayasan ini tumbuh menjadi lembaga yang memberikan dampak nyata bagi kehidupan masyarakat.'}
    </p>
  </div>
</section>

<!-- Visi Misi -->
<section class="bg-gray-50 py-16">
  <div class="max-w-4xl mx-auto px-4 grid md:grid-cols-2 gap-8">
    <div class="card p-8 border-t-4 border-primary">
      <div class="w-12 h-12 rounded-full bg-primary flex items-center justify-center mb-4">
        <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
        </svg>
      </div>
      <h3 class="text-xl font-bold text-primary-dark mb-3">Visi</h3>
      <p class="text-gray-600 leading-relaxed">
        {profile?.vision ?? 'Menjadi yayasan terdepan dalam mewujudkan kehidupan masyarakat yang berdaya, sejahtera, dan bermartabat.'}
      </p>
    </div>
    <div class="card p-8 border-t-4 border-accent">
      <div class="w-12 h-12 rounded-full bg-accent flex items-center justify-center mb-4">
        <svg class="w-6 h-6 text-primary-dark" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/>
        </svg>
      </div>
      <h3 class="text-xl font-bold text-primary-dark mb-3">Misi</h3>
      <ul class="text-gray-600 leading-relaxed space-y-2 text-sm">
        {#each (profile?.mission ?? 'Menyelenggarakan program pendidikan dan pemberdayaan masyarakat.\nMemberikan pelayanan sosial kepada yang membutuhkan.\nMembina generasi penerus yang berkarakter dan berdaya saing.\nMembangun kemitraan strategis untuk dampak yang lebih luas.').split('\n') as item}
          <li class="flex gap-2">
            <span class="text-accent font-bold mt-0.5">✓</span>
            <span>{item}</span>
          </li>
        {/each}
      </ul>
    </div>
  </div>
</section>

<!-- Milestone Timeline -->
<section class="max-w-4xl mx-auto px-4 py-16">
  <p class="section-subtitle">Perjalanan Kami</p>
  <h2 class="section-title mb-12">Tonggak Sejarah</h2>

  {#if milestones.length === 0}
    <p class="text-center text-gray-400 italic">Data belum tersedia.</p>
  {:else}
    <div class="relative">
      <div class="absolute left-6 md:left-1/2 top-0 bottom-0 w-0.5 bg-primary-light -translate-x-1/2"></div>
      {#each milestones as milestone, i}
        <div class="relative flex flex-col md:flex-row {i % 2 === 0 ? 'md:flex-row' : 'md:flex-row-reverse'} items-start md:items-center gap-4 mb-12">
          <div class="absolute left-6 md:left-1/2 -translate-x-1/2 w-12 h-12 rounded-full bg-primary border-4 border-accent flex items-center justify-center z-10">
            <span class="text-white text-xs font-bold">{milestone.year}</span>
          </div>
          <div class="ml-20 md:ml-0 md:w-[45%] {i % 2 === 0 ? 'md:mr-auto md:pr-8' : 'md:ml-auto md:pl-8'}">
            <div class="card p-6 hover:shadow-lg transition-shadow">
              <span class="inline-block bg-accent text-primary-dark text-xs font-bold px-3 py-1 rounded-full mb-3">{milestone.year}</span>
              <h3 class="text-lg font-bold text-primary-dark mb-2">{milestone.title}</h3>
              <p class="text-gray-600 text-sm leading-relaxed">{milestone.description}</p>
            </div>
          </div>
        </div>
      {/each}
    </div>
  {/if}
</section>
