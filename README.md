# Pais de Prematuros — Aplicação React

Aplicação web desenvolvida com React para criar uma experiência digital dedicada ao público de pais de prematuros.

## 🎯 Objetivo do projeto

Construir uma aplicação moderna, componentizada e responsiva utilizando React e Vite, com uma estrutura adequada para evolução de funcionalidades e conteúdo.

## 💡 Solução técnica

O projeto utiliza uma arquitetura baseada em componentes, permitindo separar interface, conteúdo e funcionalidades e facilitando futuras evoluções da aplicação.

## 🧩 Tecnologias

- React 18
- React DOM
- Vite
- Lucide React

## 💼 Aplicações comerciais

A mesma abordagem pode ser aplicada na criação de:

- Portais de conteúdo
- Comunidades digitais
- Áreas de orientação e informação
- Aplicações para nichos específicos
- Interfaces responsivas para projetos institucionais

## 💚 Histórias compartilhadas (Supabase)

Histórias, momentos de fé e palavras de incentivo enviados pelo site vão para
o projeto Supabase `pais-de-prematuro` como **pendentes** e só aparecem para
todas as famílias depois da aprovação do administrador no painel do site
(Entrar > Administrador > link de acesso por e-mail). O esquema do banco e as
políticas de segurança (RLS) estão em `supabase/schema.sql`: visitante só lê
aprovados e só envia pendentes com consentimento; só o e-mail do administrador
aprova, edita ou apaga. As histórias de exemplo (seed) continuam no código.

Publicação no GitHub Pages: o site publicado é o build na pasta `docs/`
(branch `main`). Depois de mudar o código, rode `npm run build`, copie `dist/`
para `docs/` e commite.

## 🚀 Desenvolvimento

```bash
npm install
npm run dev
npm run build
npm run preview
```

## 👨‍💻 Autor

Rodrigo Gomes — Desenvolvedor Full Stack & Especialista em Agentes de IA

> Atenção ao republicar: `docs/og-preview.png` (imagem de prévia do link) existe só em `docs/` no GitHub. Ao gerar novo build e copiar `dist/` para `docs/`, preserve esse arquivo (cópia local em `public/og-preview.png` no clone de trabalho).
