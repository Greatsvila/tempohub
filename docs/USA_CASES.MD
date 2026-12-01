# Use Cases

## 1. Objetivo
Este documento descreve todos os casos de uso do TempoHub.

Um caso de uso representa uma ação executada pelo sistema para atender uma necessidade do usuário.

Cada caso de uso deve possuir uma única responsabilidade.

Os casos de uso concentram toda a lógica de negócio da aplicação.

Repositories são responsáveis apenas pela persistência dos dados.

Um caso de uso pode depender de vários repositórios, mas um repositório nunca deve depender de um caso de uso.

## 2. Convenções
Antes de listar os casos de uso, eu definiria algumas convenções.

Nomenclatura

Todos os casos de uso começam com um verbo.

Exemplos:

CreateCategory

UpdateCategory

ArchiveCategory

StartSession

FinishSession

StartPause

FinishPause

GenerateReport
Estrutura

Todo caso de uso documentará:

Objetivo
Entrada
Validações
Fluxo
Resultado
Erros possíveis

Isso cria um padrão para toda a equipe (mesmo que hoje a equipe seja apenas você).

## 3. Categorias
CreateCategory

Objetivo

Criar uma nova categoria.

Entrada

Nome

Ícone

Contabiliza jornada

Configuração inicial (ActivityPolicy)

Validações

Nome obrigatório.
Nome único.
Criar ActivityPolicy automaticamente.

Resultado

Nova categoria criada.

UpdateCategory

Atualiza os dados da categoria.

ArchiveCategory

Arquiva uma categoria.

Validações:

Não pode haver sessão ativa utilizando essa categoria.
RestoreCategory

Restaura uma categoria arquivada.

GetCategories

Lista categorias ativas.

GetArchivedCategories

Lista categorias arquivadas.

## 4. Sessões
Aqui começa a parte mais interessante.

StartSession

Objetivo:

Iniciar uma sessão.

Fluxo:

Receber categoryId

↓

Buscar Category

↓

Categoria existe?

↓

Categoria arquivada?

↓

Existe sessão ativa?

↓

Buscar ActivityPolicy

↓

Criar Session

↓

Salvar

↓

Retornar Session

Validações:

Categoria válida.
Categoria ativa.
Apenas uma sessão ativa.
FinishSession

Fluxo:

Buscar sessão ativa

↓

Existe pausa ativa?

↓

Sim

↓

Encerrar pausa

↓

Finalizar sessão

↓

Salvar
GetActiveSession

Retorna a sessão ativa.

GetSessionHistory

Lista histórico.

Filtros:

Categoria.
Data inicial.
Data final.
## 5. Pausas
StartPause

Fluxo:

Existe sessão ativa?

↓

Existe pausa ativa?

↓

Buscar PauseType

↓

PauseType permitido?

↓

Criar Pause

↓

Agendar lembretes

↓

Salvar
FinishPause

Finaliza a pausa.

GetActivePause

Retorna pausa ativa.

## 6. Tipos de Pausa
CreatePauseType
UpdatePauseType
ArchivePauseType
RestorePauseType
GetPauseTypes

## 7. Activity Policies
CreateActivityPolicy

Provavelmente será interno, chamado ao criar uma categoria.

UpdateActivityPolicy

Atualiza:

jornada;
notificações;
hora extra;
etc.
GetActivityPolicy

Busca política da categoria.

## 8. Dashboard
Aqui entram casos de uso que não salvam nada.

Eles apenas calculam.

CalculateWorkedTime
CalculateProductiveTime
CalculatePauseTime
CalculateOvertime
CalculateDailySummary
CalculateMonthlySummary
CalculateYearSummary

Todos eles retornam objetos prontos para serem exibidos.

## 9. Relatórios
GeneratePdfReport
GenerateExcelReport
ExportSessions
ExportStatistics

## 10. Sincronização (Futuro)
Deixaria reservado.

Exemplo:

UploadData

DownloadData

ResolveConflicts

MergeSessions
Acho que ainda falta uma classificação

Nem todos os casos de uso têm a mesma natureza. Eu criaria três categorias:

1. Comandos (Commands)

Alteram o estado do sistema.

Exemplos:

CreateCategory

StartSession

FinishPause

ArchiveCategory
2. Consultas (Queries)

Apenas retornam informações.

Exemplos:

GetCategories

GetSessionHistory

GetDashboard

GetStatistics
3. Cálculos (Calculations)

Geram informações derivadas, sem modificar dados.

Exemplos:

CalculateWorkedTime

CalculateProductiveTime

CalculateBankHours

CalculatePauseTime

Essa separação deixa muito claro o propósito de cada caso de uso e ajuda a manter o código organizado.