defmodule ConcurrentProcesses do
  @moduledoc """
  Module to demonstrate Elixir's concurrency with processes
  """

  def run do
    # Start multiple processes to perform concurrent work
    processes = for n <- 1..5 do
      Task.async(fn -> 
        # Simulate some work with random sleep time
        :timer.sleep(:rand.uniform(1000))
        result = n * n
        IO.puts("Process #{n} calculated: #{n} * #{n} = #{result}")
        {n, result}
      end)
    end

    # Collect results from all processes
    results = Task.await_many(processes, 10_000)
    
    # Format the results
    output = """
    Elixir Concurrency Demo Results
    ===============================
    #{format_results(results)}
    
    Total processes executed: #{length(results)}
    Timestamp: #{DateTime.utc_now()}
    """
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write results to the file
    File.write(random_filename, output)
    
    IO.puts("\nResults saved to: #{random_filename}")
    IO.puts(output)
  end
  
  defp format_results(results) do
    results
    |> Enum.map(fn {n, result} -> 
      "Process #{n}: #{n} * #{n} = #{result}"
    end)
    |> Enum.join("\n")
  end
  
  defp generate_random_filename do
    timestamp = DateTime.utc_now() |> DateTime.to_unix()
    random_part = :rand.uniform(999999) |> Integer.to_string()
    "elixir_concurrent_#{timestamp}_#{random_part}.txt"
  end
end

# Run the concurrent processes demo
ConcurrentProcesses.run()