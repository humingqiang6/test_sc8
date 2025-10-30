defmodule ConcurrentProcesses do
  @moduledoc """
  Exemplo de uso de processos em Elixir para demonstrar concorrência.
  """

  # Função que será executada em um processo filho
  def work(name, times) do
    Enum.each(1..times, fn i ->
      IO.puts("#{name} - Executando tarefa #{i}")
      :timer.sleep(500)  # Espera 500ms entre tarefas
    end)
    IO.puts("#{name} - Finalizado!")
  end

  # Função para demonstrar envio e recepção de mensagens entre processos
  def receive_messages(parent_pid) do
    send(parent_pid, {:result, self(), "Olá do processo filho!"})
    
    # Recebe mensagens
    receive do
      {:ping, from_pid} ->
        send(from_pid, {:pong, self()})
        receive_messages(parent_pid)
      :stop ->
        IO.puts("Processo filho encerrando...")
    after
      2000 -> 
        IO.puts("Timeout no processo filho")
    end
  end

  def run do
    IO.puts("=== Demonstração de Processos Concorrentes em Elixir ===\n")

    # Exemplo 1: Criando processos concorrentes com spawn
    IO.puts("Exemplo 1: Criando processos concorrentes")
    
    # Criando 3 processos concorrentes
    spawn_processes = [
      spawn(ConcurrentProcesses, :work, ["Processo A", 3]),
      spawn(ConcurrentProcesses, :work, ["Processo B", 2]),
      spawn(ConcurrentProcesses, :work, ["Processo C", 4])
    ]

    # Aguardando todos os processos terminarem
    :timer.sleep(3000)  # Aguarda tempo suficiente para todos terminarem
    IO.puts("\nTodos os processos concorrentes terminaram!\n")

    # Exemplo 2: Comunicação entre processos
    IO.puts("Exemplo 2: Comunicação entre processos")
    
    # Criando um processo filho que se comunique com o processo pai
    child_pid = spawn(ConcurrentProcesses, :receive_messages, [self()])
    
    # Recebendo mensagem do processo filho
    receive do
      {:result, from_pid, message} ->
        IO.puts("Pai recebeu de #{inspect(from_pid)}: #{message}")
    after
      1000 ->
        IO.puts("Timeout esperando mensagem do filho")
    end
    
    # Enviando mensagem para o processo filho
    send(child_pid, {:ping, self()})
    
    # Recebendo resposta
    receive do
      {:pong, from_pid} ->
        IO.puts("Pai recebeu pong de #{inspect(from_pid)}")
    after
      1000 ->
        IO.puts("Timeout esperando pong")
    end
    
    # Enviando sinal para encerrar o processo filho
    send(child_pid, :stop)
    
    IO.puts("\nExemplo de comunicação entre processos concluído!\n")

    # Exemplo 3: Usando Task para criar processos (abordagem mais idiomática)
    IO.puts("Exemplo 3: Usando Tasks para concorrência")
    
    # Criando tasks concorrentes
    tasks = [
      Task.async(fn -> 
        :timer.sleep(1000)
        IO.puts("Task 1 concluída")
        {:result, 1}
      end),
      Task.async(fn -> 
        :timer.sleep(2000)
        IO.puts("Task 2 concluída")
        {:result, 2}
      end),
      Task.async(fn -> 
        :timer.sleep(1500)
        IO.puts("Task 3 concluída")
        {:result, 3}
      end)
    ]
    
    # Coletando resultados das tasks
    results = Enum.map(tasks, &Task.await/1)
    IO.puts("Resultados das tasks: #{inspect(results)}")
    
    IO.puts("\nDemonstração de processos concorrentes em Elixir concluída!")
  end
end

# Executando a demonstração
ConcurrentProcesses.run()