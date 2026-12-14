# NDC Orçamentos

App web da NDC (Nycolas de Castro Unipessoal): orçamentos em PDF com a marca, as medidas desenhadas numa grelha e a vista 3D das paredes (exterior, interior, teto, telhado e elétrica).

É um site estático: não precisa de build. O Supabase guarda os dados, para o telemóvel e o computador verem os mesmos orçamentos.

## 1. Supabase (base de dados e login)
1. Cria um projeto novo em supabase.com com o nome **ndc-orcamentos**.
2. Em **SQL Editor**, cola o conteúdo de `supabase.sql` e carrega em **Run**.
3. Em **Authentication → Users → Add user**, cria o teu utilizador com email e palavra-passe e marca "Auto confirm".
4. Em **Settings → API**, copia o **Project URL** e a chave **anon public**.
5. Abre `config.js` e cola os dois valores:
   ```js
   window.NDC_CONFIG = { supabaseUrl: "https://xxxx.supabase.co", supabaseKey: "eyJ..." };
   ```
   A chave anon pode ficar no site, porque a tabela está protegida por login (RLS).

## 2. GitHub
1. Cria um repositório novo em github.com com o nome **ndc-orcamentos**. Pode ser privado.
2. Carrega em **Add file → Upload files**, arrasta todos os ficheiros desta pasta e faz **Commit**.

## 3. Vercel
1. Em vercel.com, carrega em **Add New → Project** e importa o repositório **ndc-orcamentos**.
2. Em Framework Preset escolhe **Other**. Não é preciso comando de build.
3. Carrega em **Deploy**. O link fica parecido com `ndc-orcamentos.vercel.app`.

Cada alteração enviada para o GitHub publica sozinha uma versão nova no Vercel.

## No telemóvel
Abre o link e escolhe **Partilhar → Adicionar ao ecrã principal** (iPhone) ou **⋮ → Instalar app** (Android). A app fica com o ícone do N.
Na versão do Vercel, o botão **Partilhar** do PDF envia o ficheiro direto para o WhatsApp.
