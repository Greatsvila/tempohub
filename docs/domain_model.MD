# Domain Model

# 1. Objetivo do Domínio
O domínio do TempoHub tem como objetivo registrar atividades, pausas e regras de funcionamento de forma consistente, permitindo calcular métricas, gerar relatórios e oferecer assistência inteligente ao usuário sem duplicação de informações.

# 2. Princípios do Domínio
Essa seção eu considero extremamente importante.

Ela conteria decisões como:

1

Os dados representam fatos.

Exemplo:

Sessão iniciada

Sessão finalizada

Pausa iniciada

Pausa finalizada

Nunca armazenamos informações derivadas.

2

Todo cálculo deve ser realizado a partir dos fatos registrados.

Exemplo:

Tempo Trabalhado

Tempo Produtivo

Banco de Horas

Relatórios

Estatísticas
3

Nenhum histórico será apagado.

Utilizamos arquivamento.

4

Toda Category possui uma ActivityPolicy.

Mesmo que seus valores estejam zerados.

5

O sistema deve ajudar o usuário sempre que possível.

Exemplo:

Encerrar uma sessão encerra automaticamente a pausa ativa.

Essa seção define a filosofia do projeto.
# 3. Entidades
Aqui entram:

Category
ActivityPolicy
PauseType
Session
Pause

Cada uma com:

Responsabilidade
Campos
Observações
# 4. Relacionamentos
Aqui quero fazer uma alteração em relação ao que discutimos ontem.

Em vez de:

Category

↓

PauseType

Eu colocaria explicitamente a tabela de associação.

Category

↓

CategoryPauseType

↓

PauseType

Isso deixa claro que uma categoria pode ter vários tipos de pausa e um tipo de pausa pode ser reutilizado em várias categorias.
# 5. Regras de Negócio
Aqui quero ser bastante detalhado.

Exemplo:

Sessão

✔ Apenas uma sessão ativa.

✔ Categoria arquivada não inicia sessão.

✔ Encerrar sessão encerra pausa ativa.

✔ Sessão encerrada não pode ser alterada.

Pausa

✔ Apenas uma pausa ativa.

✔ Toda pausa pertence a uma sessão.

✔ Toda pausa possui um tipo.

✔ Description é opcional.

ActivityPolicy

✔ Sempre existe.

✔ Pode possuir duração zero.

✔ Define comportamento da categoria.

PauseType

✔ Pode possuir duração padrão.

✔ Pode gerar lembretes.

✔ Pode gerar alertas de atraso.
# 6. Fluxos
Aqui desenhamos o funcionamento.

Exemplo:

Iniciar Sessão

↓

Carregar Categoria

↓

Carregar ActivityPolicy

↓

Carregar PauseTypes

↓

Criar Session

↓

Sessão Ativa
# 7. Estados
Essa seção merece um cuidado especial.

Eu faria assim.

Category
Ativa

Arquivada
Session
Ativa

Finalizada

Não colocaria "Pausada" como estado.

Porque a pausa é outra entidade.

Pause
Ativa

Finalizada
PauseType
Ativo

Arquivado
# 8. Eventos
Aqui começam as notificações.

SessionStarted

SessionFinished

PauseStarted

PauseFinished

PauseReminder

PauseExpired

CategoryArchived

Esses eventos serão muito úteis quando implementarmos notificações.
# 9. Objetos Calculados
Essa seção eu acho que será uma das mais importantes.

Ela responde:

O que NÃO fica salvo.

Exemplo.

Tempo Total

↓

Calculado
Tempo Produtivo

↓

Calculado
Banco de Horas

↓

Calculado
Tempo das Pausas

↓

Calculado
Relatórios

↓

Calculados

Essa seção evita que, no futuro, alguém armazene um campo que deveria ser derivado.
# 10. Evoluções Futuras
Aqui colocaríamos ideias aprovadas, mas ainda não implementadas.

Por exemplo:

Pomodoro.
Localização para iniciar sessões automaticamente.
Integração com calendário.
Widget.
Wear OS.
Apple Watch.
Dashboard Web.
Sincronização entre dispositivos.
IA para sugerir pausas.
Estatísticas avançadas.
# Domain Model

## Visão Geral

O TempoHub é uma plataforma para gerenciamento inteligente do tempo.

Seu domínio é baseado em cinco entidades principais:

- Category
- ActivityPolicy
- PauseType
- Session
- Pause

Cada entidade possui uma única responsabilidade.

O sistema registra fatos (sessões e pausas) e calcula métricas (tempo produtivo, banco de horas, estatísticas e relatórios) a partir desses registros.

Category

Responsabilidade

Representa um tipo de atividade.

Exemplos

Trabalho
Estudos
Academia
Leitura

Campos

id

name

icon

countForWorkHours

activityPolicyId

isDefault

isArchived

sortOrder

ActivityPolicy

Responsabilidade

Define como aquela categoria deve funcionar.

Campos iniciais

id

expectedSessionDuration

dailyWorkload

allowOvertime

autoClosePause

notificationsEnabled

E já colocaria uma observação:

A ActivityPolicy poderá crescer conforme novas funcionalidades forem adicionadas.

PauseType

Responsabilidade

Define um tipo reutilizável de pausa.

Campos

id

name

icon

defaultDuration

reminderBeforeEnd

overdueReminder

isDefault

isArchived

sortOrder

Session

Responsabilidade

Representa a execução de uma categoria.

Campos

id

categoryId

startTime

endTime

Observação importante

A Session não armazena duração nem tempo produtivo.

Pause

Responsabilidade

Representa uma interrupção durante uma sessão.

Campos

id

sessionId

pauseTypeId

description

startTime

endTime

Pause

Responsabilidade

Representa uma interrupção durante uma sessão.

Campos

id

sessionId

pauseTypeId

description

startTime

endTime

. Regras de Negócio

Essa talvez seja a seção mais importante.

Por exemplo:

Sessões
Apenas uma sessão ativa por vez.
Categoria arquivada não inicia sessão.
Encerrar uma sessão encerra automaticamente qualquer pausa ativa.
Sessões encerradas não podem ser alteradas.
Pausas
Apenas uma pausa ativa por sessão.
Toda pausa pertence a uma sessão.
Toda pausa possui um tipo.
A descrição é opcional.
ActivityPolicy
Toda categoria possui exatamente uma política.
A política define o comportamento da categoria.
Alterações na política não modificam sessões já encerradas.

Fluxos

Aqui eu colocaria diagramas simples.

Exemplo:

Iniciar Sessão

↓

Carregar Categoria

↓

Carregar ActivityPolicy

↓

Criar Session

↓

Sessão Ativa
Iniciar Pausa

↓

Carregar PauseTypes

↓

Selecionar Tipo

↓

Criar Pause

↓

Pausa Ativa
Finalizar Sessão

↓

Existe pausa ativa?

↓

SIM

↓

Encerrar pausa

↓

Encerrar sessão
6. Estados

Isso vai nos ajudar muito quando implementarmos a interface.

Session
Nova

↓

Ativa

↓

Pausada

↓

Finalizada

Na verdade, eu faria uma pequena correção na nomenclatura.

Em vez de considerar "Pausada" um estado da Session, eu manteria:

Ativa
Finalizada

E o fato de existir uma Pause aberta indicaria que a sessão está temporariamente interrompida. Assim evitamos duplicar estado em dois lugares diferentes.

. Eventos do Sistema

Aqui colocaremos ações importantes.

Exemplo:

SessionStarted

SessionFinished

PauseStarted

PauseFinished

CategoryArchived

PauseReminderTriggered

Isso pode parecer distante da implementação de hoje, mas deixa espaço para recursos como notificações, widgets e sincronização.