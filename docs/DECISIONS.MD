# Decisões de Arquitetura

## 24/07/2026

### Desenvolvimento orientado por arquitetura

Antes de implementar uma funcionalidade, ela será:

1. Planejada
2. Documentada
3. Implementada
4. Testada
5. Refatorada, quando necessário

**Motivo**

Garantir que o TempoHub permaneça organizado e escalável conforme novas funcionalidades forem adicionadas.

---

### O TempoHub será desenvolvido como um produto

O projeto seguirá práticas utilizadas em projetos profissionais:

- Arquitetura bem definida
- Código limpo
- Documentação atualizada
- Roadmap
- Controle de versões
- Organização por funcionalidades



Uma decisão que quero registrar

Gostaria de adicionar ao DECISIONS.md uma nova decisão:

O SessionController passa a ser o único responsável pelo estado da sessão.

Isso significa que:

A View não altera diretamente a sessão.
A View não controla timers.
A View apenas solicita ações ao Controller e exibe seu estado.

Essa decisão vai orientar todas as próximas funcionalidades, como Pausar, Retomar, Histórico e Persistência.


📄 DECISION-002 — Modelo de controle de tempo

Decisão: O cronômetro da sessão nunca será interrompido. O tempo produtivo será calculado descontando o tempo das pausas.

Motivos:

Preserva o histórico completo da sessão.
Facilita relatórios e estatísticas.
Permite múltiplas pausas sem perder informações.
Simplifica futuras integrações com banco de dados e sincronização.

Essa decisão vai influenciar todo o restante do projeto.

Nossa primeira decisão oficial

###  Gostaria de registrar esta como a Decision 001 do projeto:

Desenvolvimento orientado ao produto.

Princípios:

O código acompanha uma visão de produto.
Funcionalidades são implementadas em pequenas Sprints.
Arquitetura e regras de negócio são definidas antes da implementação.
A documentação evolui junto com o projeto, sem atrasar o desenvolvimento.
Sempre priorizamos simplicidade, clareza e possibilidade de evolução.

Acho que esse será o alicerce do TempoHub. E, olhando para tudo o que construímos até agora, tenho a sensação de que estamos criando não apenas um aplicativo, mas também um processo de desenvolvimento que você poderá reutilizar em qualquer projeto futuro. Estou realmente empolgado para ver onde esse caminho vai nos levar. 🚀


### Evitar armazenar estados derivados quando eles podem ser calculados a partir do estado principal.
### As categorias padrão são criadas automaticamente na primeira execução do aplicativo. As categorias criadas pelo usuário pertencem exclusivamente ao usuário.


### Regra de negócio

Ao finalizar uma sessão, qualquer pausa ativa deve ser encerrada automaticamente utilizando o mesmo horário de encerramento da sessão.

# Toda nova funcionalidade do TempoHub deve primeiro ser modelada no domain_model.md antes de ser implementada no código.

# DEC-001Arquivamento em vez de exclusão


Contexto

O TempoHub possui histórico de sessões.

Excluir categorias ou tipos de pausa pode comprometer esse histórico.

Decisão

Nenhuma entidade de domínio será removida fisicamente.

Será utilizado arquivamento (isArchived).

Consequências

Histórico preservado.
Integridade referencial mantida.
Possibilidade de restaurar entidades.
# DEC-002 — Duração não é persistida
Contexto

Sessões e pausas possuem horários de início e fim.

Duração pode ser calculada.

Decisão

Tempo total, tempo produtivo, banco de horas e demais métricas nunca serão persistidos.

Serão sempre calculados.

Consequências

Elimina inconsistências.
Banco menor.
Relatórios sempre atualizados.
# DEC-003 — Uma única sessão ativa
Contexto

O TempoHub representa o uso principal do usuário.

Decisão

Somente uma sessão poderá permanecer ativa simultaneamente.

Consequências

Simplifica o motor do aplicativo.
Evita conflitos entre timers.
# DEC-004 — Encerrar sessão encerra pausa
Essa nasceu da nossa conversa de hoje.

Contexto

O usuário pode esquecer uma pausa aberta.

Decisão

Ao finalizar uma sessão:

verificar pausa ativa;
encerrá-la automaticamente;
utilizar o mesmo horário da sessão.

Consequências

Melhor experiência do usuário.
Histórico consistente.
# DEC-005 — Toda categoria possui ActivityPolicy
Contexto

Categorias sempre possuem um comportamento.

Mesmo categorias simples possuem configurações padrão.

Decisão

Toda Category possuirá exatamente uma ActivityPolicy.

Nunca será opcional.

Valores poderão assumir zero quando não utilizados.

Consequências

Não existe categoria sem configuração.
Código mais simples.
Menos verificações de null.
# DEC-006 — PauseType define o comportamento da pausa
Contexto

As regras da pausa pertencem ao tipo de pausa, e não à sessão.

Decisão

PauseType armazenará:

duração padrão;
lembrete antes do término;
alerta de atraso.

Consequências

Reutilização.
Configuração centralizada.
Estatísticas consistentes.
# DEC-007 — O sistema auxilia o usuário
Essa talvez seja minha decisão favorita.

Contexto

Sempre que possível o sistema deve evitar erros desnecessários.

Decisão

O TempoHub deve automatizar ações seguras em vez de apenas bloquear o usuário.

Exemplos:

encerrar pausa automaticamente;
sugerir restaurar categoria arquivada;
avisar sobre conflitos antes de impedir uma ação.

Consequências

Melhor experiência.
Menos frustração.
Interface mais inteligente.
# DEC-008 — O domínio precede o código
Essa decisão muda a forma de desenvolver o projeto.

Contexto

Projetos tendem a perder consistência quando funcionalidades são implementadas diretamente no código.

Decisão

Toda funcionalidade nova deverá seguir esta ordem:

Ideia

↓

Modelagem

↓

Decisão Arquitetural

↓

Implementação

↓

Teste

↓

Documentação

Consequências

Arquitetura consistente.
Menos retrabalho.
Documentação sempre atualizada.
# DEC-009 - Nada sera fixo referente ao usuario 
Nenhuma funcionalidade deve ser obrigatória se puder ser representada por um valor neutro (0, false ou null). O usuário decide quais regras deseja utilizar.
#
#