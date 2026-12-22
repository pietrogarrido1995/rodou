# Rodou

Controle financeiro para motoristas e entregadores de aplicativo: receitas, despesas, jornadas, desgaste por km, manutenção e simulador de custo por km.

- Site estático (um único `index.html`), publicado pelo GitHub Pages.
- Login e dados na nuvem pelo Supabase (opcional). Sem configuração, os dados ficam só no navegador.

## Configurar o Supabase
1. Rode `supabase.sql` no SQL Editor do seu projeto.
2. Em `index.html`, preencha `window.RODOU_CONFIG` com a Project URL e a chave anon/publishable.
   Nunca use a chave `service_role`.
3. Em Authentication > URL Configuration, coloque o endereço do site em Site URL e em Redirect URLs.
