## Sistema de Laudos Laboratoriais Veterinários

Plataforma online para cadastro, solicitação, processamento, acompanhamento e emissão de laudos de exames laboratoriais veterinários, com ambiente próprio para cada clínica.

> **Status:** em concepção · **Documento de visão:** versão 1.0, de 18/11/2026

## Sumário

- [Visão geral](#visão-geral)
- [Objetivos](#objetivos)
- [Perfis de usuário e permissões](#perfis-de-usuário-e-permissões)
- [Fluxo principal e fila de exames](#fluxo-principal-e-fila-de-exames)
- [Catálogo e valores de referência](#catálogo-e-valores-de-referência)
- [Laudo em PDF e identidade visual](#laudo-em-pdf-e-identidade-visual)
- [Assinatura eletrônica e digital](#assinatura-eletrônica-e-digital)
- [Relatórios](#relatórios)
- [Segurança e conformidade](#segurança-e-conformidade)
- [Escopo da primeira versão (MVP)](#escopo-da-primeira-versão-mvp)
- [Próximos passos](#próximos-passos)
- [Aviso importante](#aviso-importante)

## Visão geral

Na primeira versão não existe um laboratório central. Cada clínica tem o seu próprio ambiente, com laboratório interno, usuários, pacientes, catálogo configurável, valores de referência e identidade visual. A plataforma pode atender várias clínicas, mas os dados e os acessos de cada uma ficam segregados.

O cadastro inicial de cada clínica é feito manualmente pelo administrador geral.

## Objetivos

1. Simplificar o cadastro de tutores, animais e solicitações.
2. Organizar a fila de exames e seus estados.
3. Registrar resultados e conclusões e liberar laudos.
4. Gerar PDFs com a logo da clínica e a assinatura do profissional.
5. Oferecer relatórios mensais com exportação para planilha.
6. Configurar catálogo, valores de referência e modelo visual por clínica.

## Perfis de usuário e permissões

Há quatro papéis:

- **Administrador geral:** cadastra as clínicas e administra a plataforma.
- **Responsável da clínica:** administra os usuários locais.
- **Usuário da clínica:** opera cadastros e solicitações.
- **Veterinário patologista:** preenche resultados, assina e libera os laudos.

Permissões dos dois perfis operacionais:

| Funcionalidade | Usuário da clínica | Patologista |
| --- | :---: | :---: |
| Cadastrar tutores e animais | Sim | Sim |
| Solicitar exames | Sim | Sim |
| Visualizar a fila da clínica | Sim | Sim |
| Preencher resultados | Não | Sim |
| Inserir observações e conclusões | Não | Sim |
| Assinar e liberar laudos | Não | Sim |
| Baixar PDFs liberados | Sim | Sim |
| Consultar histórico e relatórios | Sim | Sim |
| Administrar catálogo e referências | Se autorizado | Conforme permissão |

**Regra:** ambos os perfis podem solicitar exames, mas somente o patologista preenche resultados, assina e libera o laudo. O acesso é validado no servidor e no banco de dados, e não apenas na interface.

## Fluxo principal e fila de exames

1. Cadastro de tutor e animal
2. Solicitação de exames
3. Fila da clínica
4. Resultados e conclusão
5. Assinatura e liberação
6. PDF para consulta

A etapa de revisão é opcional, se habilitada.

### Estados da fila

| Status | Significado | Ação típica |
| --- | --- | --- |
| Solicitado | Pedido registrado, aguardando processamento. | Entra na fila do patologista. |
| Em processamento | Exame em análise, resultados em preenchimento. | Patologista trabalha no formulário. |
| Aguardando revisão | Resultados prontos, aguardando conferência final. | Conferência antes da assinatura. |
| Liberado | Laudo assinado e disponibilizado. | Clínica visualiza e baixa o PDF. |
| Cancelado | Solicitação cancelada, com motivo e registro. | Fica só no histórico. |

Solicitações canceladas ficam no histórico e não contam como concluídas.

## Catálogo e valores de referência

O catálogo é administrável por clínica, sem alterar o código da plataforma. A clínica pode adicionar, editar, ativar ou desativar exames e categorias.

| Categoria | Exemplos iniciais |
| --- | --- |
| Hematologia | Hemograma, reticulócitos |
| Bioquímica | Ureia, creatinina, ALT, AST |
| Urinálise | Urina tipo I e sedimento |
| Parasitologia | Coproparasitológicos |
| Outros | Definidos pela clínica |

**Cada exame define:**

- Nome, código, categoria e material de coleta
- Espécies atendidas e prazo estimado
- Parâmetros com unidade, casas decimais e obrigatoriedade
- Campos de observação, interpretação e conclusão

**Valores de referência:**

- Limites inferior e superior por espécie, sexo ou idade
- Referência qualitativa quando não há intervalo
- Autor, data e motivo registrados a cada alteração
- Versão usada gravada em cada laudo liberado

A administração do catálogo é recomendada ao patologista e, se desejado, ao responsável da clínica por permissão específica. Os valores de referência são definidos e revisados pelo profissional responsável, considerando método analítico, equipamento e população atendida. Os exemplos do sistema não são orientação clínica universal, e laudos já liberados não são recalculados.

## Laudo em PDF e identidade visual

Cada clínica escolhe entre dois modelos:

- **Modelo padrão:** layout pronto e consistente, com clínica, paciente, resultados, referências, conclusão e assinatura.
- **Modelo personalizado:** logo, cores, cabeçalho, rodapé e contatos configuráveis, com pré-visualização antes de ativar.

**O laudo exibe:**

- Logo da clínica (obrigatória)
- Número único e data de emissão
- Paciente e tutor identificados
- Patologista com CRMV/UF
- Modalidade de assinatura
- Código de validação e QR Code

**Regras de preservação:**

- Modelo, logo e referências ficam gravados na versão emitida.
- Alterar o modelo não modifica PDFs antigos.
- Correção gera nova versão, com motivo e vínculo à anterior.

## Assinatura eletrônica e digital

A modalidade usada deve ser identificada claramente em cada documento.

### Eletrônica interna

- Conta individual com autenticação em dois fatores
- Ação expressa: "Assinar e liberar laudo"
- Registro de identidade, data, hora e sessão
- Hash criptográfico e trilha de auditoria
- Código único e página de validação

### Digital ICP-Brasil

- Integração com provedor compatível com ICP-Brasil
- Assinatura criptográfica do PDF, de preferência PAdES
- Verificação de certificado, validade e revogação
- Chave privada nunca armazenada na plataforma
- Validação possível em ferramenta independente

### Fluxo de assinatura

Preencher resultados → Revisar laudo → Escolher modalidade → Autenticar e assinar → Gerar PDF protegido → Disponibilizar à clínica

> A assinatura interna não é apresentada como avançada ou qualificada. O QR Code complementa a conferência, mas não substitui a validação criptográfica.

A classificação jurídica da assinatura interna depende dos mecanismos efetivamente implementados e dos requisitos legais (Lei 14.063/2020). A assinatura digital segue a MP 2.200-2/2001. A aplicabilidade a laudos veterinários deve ser confirmada com assessoria jurídica.

## Relatórios

O painel gerencial apresenta indicadores do mês e permite detalhamento por período, categoria, exame e espécie.

**Relatórios mensais:**

- Total de solicitações no período
- Exames por tipo e por espécie
- Status: pendentes, em processamento, liberados e cancelados
- Tempo entre solicitação e liberação
- Detalhamento por período, categoria e exame

**Exportação:** planilha detalhada em Excel e CSV, com datas, pedido, tutor, animal, espécie, solicitante, exame, status, patologista e valor.

O relatório informa se conta solicitações, itens de exame ou laudos liberados, evitando dupla contagem.

## Segurança e conformidade

- Dados isolados por clínica, no servidor e no banco de dados
- Contas individuais e 2FA para patologistas e responsáveis
- Permissões verificadas em cada operação, com menor privilégio
- Auditoria de criação, alteração, assinatura, download e configurações
- Backup automatizado e testes de restauração
- Aderência à LGPD, à Lei 14.063/2020 e às normas do CFMV

Requisitos não funcionais: isolamento de dados, autenticação, autorização, auditoria, integridade (versões de laudos e referências, hash), backup e recuperação, privacidade (minimização, retenção e direitos dos titulares) e disponibilidade.

## Escopo da primeira versão (MVP)

O desenvolvimento é recomendado em seis etapas:

| Etapa | Foco | Entregas |
| :---: | --- | --- |
| 1 | Fundação | Clínicas cadastradas manualmente, login, perfis e isolamento de dados |
| 2 | Cadastros | Tutores, animais, catálogo configurável e solicitações |
| 3 | Operação | Fila, formulários de resultados e referências por clínica |
| 4 | Laudos | PDF com logo, personalização, assinatura interna e versionamento |
| 5 | ICP-Brasil | Integração com provedor, assinatura PAdES e validação externa |
| 6 | Gestão | Relatórios mensais, filtros e exportação de planilha |

## Próximos passos

- Protótipos das telas
- Especificação dos campos
- Diagrama entidade-relacionamento
- Matriz de permissões
- Especificação do PDF
- Plano de testes

## Aviso importante

Este documento registra a visão e os requisitos preliminares do projeto. Ele não substitui a validação clínica dos intervalos de referência, o parecer jurídico, a análise de segurança ou a especificação técnica final. A implementação deve passar por revisão jurídica e profissional antes de entrar em produção.

## Tecnologias

[Preencher quando a stack for definida]

## Licença

[Preencher com a licença escolhida]

## Autor

[Seu nome e link do perfil]