# Que necesitas
## Necesitas tener yt-dlp instalado y ffmpeg para extraer audio de videos de youtube que es basicamente se hace de fondo

# DESCARGAR CANCIONES DE SPOTIFY
### Basicamente tenes que entrar en una playlist de spofity y correr este comando en la consola del navegador
```
async function scrapePlaylist() {
  function findScrollParent(el) {
    while (el && el !== document.body) {
      const style = getComputedStyle(el);
      if ((style.overflowY === 'auto' || style.overflowY === 'scroll') && el.scrollHeight > el.clientHeight) {
        return el;
      }
      el = el.parentElement;
    }
    return document.scrollingElement;
  }

  const getRows = () => [...document.querySelectorAll('[data-testid="tracklist-row"]')];
  const scrollEl = findScrollParent(getRows()[0]);

  const tracks = new Map();
  let stableCount = 0;
  let lastSize = -1;

  while (stableCount < 4) {
    getRows().forEach(row => {
      const link = row.querySelector('a[data-testid="internal-track-link"]');
      if (!link) return;
      const href = link.getAttribute('href');
      const title = link.querySelector('div')?.textContent.trim();
      const artists = [...row.querySelectorAll('a[href*="/artist/"]')]
        .map(a => a.textContent.trim()).join(', ');
      tracks.set(href, `${artists} - ${title}`);
    });

    if (tracks.size === lastSize) stableCount++;
    else { stableCount = 0; lastSize = tracks.size; }

    scrollEl.scrollTop += scrollEl.clientHeight * 0.8;
    await new Promise(r => setTimeout(r, 500));
  }

  const result = [...tracks.values()].join('\n');
  console.log(`${tracks.size} canciones encontradas:\n`, result);

  try {
    await navigator.clipboard.writeText(result);
    console.log('Copiado al portapapeles');
  } catch {
    const ta = document.createElement('textarea');
    ta.value = result;
    document.body.appendChild(ta);
    ta.select();
    document.execCommand('copy');
    ta.remove();
    console.log('Copiado (vía fallback)');
  }

  return result;
}

scrapePlaylist();
```
# DESCARGAR POST DE X
```
async function scrapePosts() {
  const getPosts = () => [
    ...document.querySelectorAll('article[data-testid="tweet"]')
  ];

  const findScrollParent = (el) => {
    while (el && el !== document.body) {
      const style = getComputedStyle(el);

      if (
        (style.overflowY === 'auto' || style.overflowY === 'scroll') &&
        el.scrollHeight > el.clientHeight
      ) {
        return el;
      }

      el = el.parentElement;
    }

    return document.scrollingElement;
  };

  const posts = new Map();
  const scrollEl = findScrollParent(getPosts()[0] || document.body);

  let stableCount = 0;
  let lastSize = -1;

  while (stableCount < 4) {
    getPosts().forEach(post => {
      const links = [...post.querySelectorAll('a[href*="/status/"]')];

      const link = links.find(a =>
        a.querySelector('time')
      );

      if (!link) return;

      const url = new URL(link.href).origin + new URL(link.href).pathname;

      posts.set(url, url);
    });

    if (posts.size === lastSize) {
      stableCount++;
    } else {
      stableCount = 0;
      lastSize = posts.size;
    }

    scrollEl.scrollTop += scrollEl.clientHeight * 0.8;

    await new Promise(r => setTimeout(r, 800));
  }

  const result = [...posts.values()].join('\n');

  console.log(`${posts.size} publicaciones encontradas:\n`, result);

  try {
    await navigator.clipboard.writeText(result);
    console.log('Copiado al portapapeles');
  } catch {
    const ta = document.createElement('textarea');
    ta.value = result;
    document.body.appendChild(ta);
    ta.select();
    document.execCommand('copy');
    ta.remove();

    console.log('Copiado (vía fallback)');
  }

  return result;
}

scrapePosts();
```
# DESCARGAR POST DE X CON LIMITE

```
async function scrapePosts({ min = 0, max = Infinity } = {}) {
  const getPosts = () => [
    ...document.querySelectorAll('article[data-testid="tweet"]')
  ];

  const findScrollParent = (el) => {
    while (el && el !== document.body) {
      const style = getComputedStyle(el);

      if (
        (style.overflowY === 'auto' || style.overflowY === 'scroll') &&
        el.scrollHeight > el.clientHeight
      ) {
        return el;
      }

      el = el.parentElement;
    }

    return document.scrollingElement;
  };

  const posts = new Map();
  const scrollEl = findScrollParent(getPosts()[0] || document.body);

  let stableCount = 0;
  let lastSize = -1;

  while (stableCount < 4 && posts.size < max) {
    getPosts().forEach(post => {
      if (posts.size >= max) return;

      const links = [...post.querySelectorAll('a[href*="/status/"]')];

      const link = links.find(a => a.querySelector('time'));

      if (!link) return;

      const url = new URL(link.href).origin + new URL(link.href).pathname;

      posts.set(url, url);
    });

    if (posts.size === lastSize) {
      stableCount++;
    } else {
      stableCount = 0;
      lastSize = posts.size;
    }

    if (posts.size >= max) break;

    scrollEl.scrollTop += scrollEl.clientHeight * 0.8;

    await new Promise(r => setTimeout(r, 800));
  }

  const result = [...posts.values()].join('\n');

  console.log(`${posts.size} publicaciones encontradas:\n`, result);

  if (posts.size < min) {
    console.warn(`No se alcanzó el mínimo solicitado: ${min}`);
  }

  try {
    await navigator.clipboard.writeText(result);
    console.log('Copiado al portapapeles');
  } catch {
    const ta = document.createElement('textarea');
    ta.value = result;
    document.body.appendChild(ta);
    ta.select();
    document.execCommand('copy');
    ta.remove();

    console.log('Copiado (vía fallback)');
  }

  return result;
}
```

## Llamar a la función con limite
```
scrapePosts({ min: 50, max: 200 });
```

# Esto puede cambiar con el tiempo, pero por ahora funciona bien 2/8/2026
### Esto lo que hace es copiar el artista y el titulo de las canciones de toda las playlist.
### Tal cual esta sin tocar nada, tenes que pegar los titulos en el archivo canciones.txt que esta en este proyecto.
### Despues podes hacer doble clic en el .bat y va descargar todas las canciones de canciones.txt

# Cosas a tener en cuenta
### Si quereas cambiar el nombre de los archivos tambien vas a tener que cambiarlos en el codigo
### El codigo no es complejo ni largo entonces eso deberia ser muy facil, simplemente modicar nombres.
