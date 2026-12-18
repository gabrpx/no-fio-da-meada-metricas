# No fio da Meada — Métricas

Site React + Three.js com métricas somadas e individuais de Facebook, TikTok e YouTube. Os números ficam separados em `public/data.json`; atualizar o painel não exige mexer no código da página.

## Rodar localmente

```bash
npm install
npm start
```

Abra `http://localhost:3000`. Endpoints de saúde: `/healthz` e `/ping`.

## Atualização 3x/dia

1. Colete os números sem estimar valores não verificados.
2. Edite somente `public/data.json`, incluindo `updatedAt`, totais, plataformas, vídeos, ranking e ressalvas.
3. Valide e publique:

```bash
npm run check
./scripts/update-data.sh
```

O script valida o JSON, faz commit apenas de `public/data.json` e envia para `main`. Com o Render conectado ao repositório e deploy automático ligado, cada commit atualiza o site.

## Render

O `render.yaml` define um Web Service Node no plano free, `npm install`, `npm start` e health check em `/healthz`.

## Polling anti-sleep

`.github/workflows/keepalive.yml` roda a cada 10 minutos e chama `$RENDER_URL/healthz`.

Depois de criar o serviço no Render:

1. Copie a URL pública, por exemplo `https://no-fio-da-meada-metricas.onrender.com`.
2. No GitHub, abra **Settings → Secrets and variables → Actions → Variables**.
3. Crie `RENDER_URL` com a URL pública, sem barra no final.
4. Rode manualmente **Actions → Keep Render awake → Run workflow** para testar.

Observação: o GitHub pode atrasar agendamentos e desativa workflows agendados em forks inativos. O polling reduz o sleep do Render free, mas não transforma o plano free em hospedagem sempre ativa garantida.

## Estrutura

- `public/index.html` — entrada React/Three.js via CDN
- `public/app.js` — componentes animados e cena Three.js
- `public/styles.css` — identidade visual
- `public/data.json` — única fonte dos números
- `server.js` — Express, arquivos estáticos e health check
- `render.yaml` — Blueprint do Render
- `.github/workflows/keepalive.yml` — polling a cada 10 minutos

## Indicativo vs. dia anterior (pedido de Ayrton em 18/12/2026)

- `public/data.json` traz `previousDay` com o fechamento do dia anterior (totais e por plataforma) e `coverageNote` quando a cobertura muda. O site exibe ▲/▼/= com variação absoluta e percentual nos cartões de views/seguidores e em cada plataforma.
- `historico-diario.json` guarda o fechamento de cada dia (a última coleta do dia é o fechamento). A cada coleta, atualize a entrada do dia atual; na virada do dia, `previousDay` passa a ser o fechamento do dia anterior registrado no histórico.
- Se a cobertura mudar (ex.: mais vídeos medidos numa plataforma), rotule no resumo e no `coverageNote` que parte do salto é cobertura, não crescimento.
