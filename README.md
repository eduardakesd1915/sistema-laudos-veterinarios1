# VetLaudos — Back-end inicial

API inicial em **Node.js + TypeScript + NestJS + Prisma + PostgreSQL**. O HTML/CSS do front-end não foi alterado. Este projeto é a base do servidor para substituir os dados fictícios por dados persistidos.

## O que já está implementado
- Cadastro de conta de clínica e patologista (hash de senha com bcrypt).
- Login e JWT com validade de 8 horas.
- Cadastro/listagem de animais isolados por clínica.
- Solicitação e listagem de exames.
- Atribuição de exame ao patologista autenticado.
- Registro de resultados numéricos e observações.
- Mudança de status para revisão e liberação.
- Download/visualização de PDF já armazenado, com isolamento da clínica.
- Estrutura de auditoria e hash SHA-256 no modelo de laudo (a geração/assinatura ainda precisa ser integrada).

## Requisitos
- Node.js 20 ou superior
- Docker Desktop (ou PostgreSQL 16 instalado)
- VS Code

## Como executar (Windows / VS Code)
1. Extraia o ZIP e abra a pasta `VetLaudos-backend` no VS Code.
2. Copie `.env.example` para `.env`. Troque `JWT_SECRET` por uma chave longa e aleatória.
3. No terminal, execute `docker compose up -d`.
4. Execute:
   ```bash
   npm install
   npx prisma generate
   npx prisma migrate dev --name init
   npm run start:dev
   ```
5. A API ficará em `http://localhost:3000/api`.

## Endpoints principais
| Método | Rota | Acesso |
|---|---|---|
| POST | `/api/auth/register` | Público |
| POST | `/api/auth/login` | Público |
| GET | `/api/clinics/me` | Autenticado |
| GET/POST | `/api/animals` | Clínica |
| GET/POST | `/api/exams` | Autenticado / Clínica para criar |
| PATCH | `/api/exams/:id/assign` | Patologista/Admin |
| POST | `/api/exams/:id/results` | Patologista/Admin |
| PATCH | `/api/exams/:id/release` | Patologista/Admin |
| GET | `/api/reports/:examId` | Clínica dona do exame ou equipe autorizada |

Para rotas protegidas, envie `Authorization: Bearer SEU_TOKEN`.

### Exemplo de cadastro de clínica
```json
{
  "name": "Clínica PetCare",
  "email": "contato@petcare.com.br",
  "password": "SenhaForte!2026",
  "role": "CLINIC",
  "clinicName": "Clínica PetCare",
  "cnpj": "00000000000100"
}
```

### Exemplo de cadastro de patologista
```json
{
  "name": "Isadora Ribeiro",
  "email": "isadora@vetlaudos.com.br",
  "password": "SenhaForte!2026",
  "role": "PATHOLOGIST",
  "crmv": "CRMV-GO 18482"
}
```

### Exemplo de resultado
```json
{
  "results": [
    {
      "parameter": "Hemoglobina",
      "value": "13.8",
      "unit": "g/dL",
      "referenceRange": "12 - 18",
      "notes": null
    }
  ]
}
```

## Integração com o HTML atual
O arquivo `VetLaudos.html` foi mantido separado e intacto. O front-end atual ainda contém dados demonstrativos e controles que não enviam formulários à API. A próxima etapa é criar um pequeno arquivo JavaScript de integração e incluir uma referência a ele no HTML, sem alterar CSS, cores ou estrutura visual. Precisamos mapear os campos existentes (alguns hoje são gerados dinamicamente sem `id`) e trocar os handlers de demonstração por chamadas `fetch`.

## Pontos que ainda não estão prontos para produção
- A conta de patologista é cadastrada neste MVP, mas em produção precisa de aprovação/verificação de CRMV antes de poder laudar.
- Não há ainda geração do PDF nem assinatura eletrônica/digital. O endpoint de PDF serve arquivos já armazenados; o modelo guarda SHA-256 para verificação de integridade. Hash não comprova autoria e não substitui assinatura.
- A liberação de laudo deve ser condicionada à validação clínica e revisão humana. O sistema não interpreta exames nem define diagnóstico.
- Falta fluxo de recuperação de senha, convite de usuários, rate limiting, política de retenção/backup, armazenamento privado de arquivos, antivírus e testes automatizados.
- Proteger dados pessoais de tutores e usuários conforme LGPD; configurar HTTPS antes de publicar.
- Antes de produção, revisar permissões, auditoria, migrations, logs e segurança com testes.

## Nota
Este é um primeiro back-end funcional como base de desenvolvimento, não um sistema pronto para uso clínico em produção.
