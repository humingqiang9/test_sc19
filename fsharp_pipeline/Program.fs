open System
open System.IO
open System.Text.Json

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let random = Random()
    let timestamp = DateTime.Now.ToString("yyyyMMddHHmmss")
    let randomNum = random.Next(1000, 9999)
    sprintf "data_%s_%d%s" timestamp randomNum extension

// Função exemplo que processa dados usando pipeline
let processDataPipeline (data: string list) =
    data
    |> List.map (fun s -> s.ToUpper())  // Converte para maiúsculas
    |> List.filter (fun s -> s.Length > 2)  // Filtra strings com mais de 2 caracteres
    |> List.sort  // Ordena alfabeticamente
    |> List.mapi (fun i s -> sprintf "%d: %s" (i + 1) s)  // Adiciona índice

// Função para salvar dados em arquivo com nome aleatório
let saveDataToRandomFile (data: string list) =
    let fileName = generateRandomFileName ".txt"
    let filePath = Path.Combine(Environment.CurrentDirectory, fileName)
    
    data
    |> processDataPipeline
    |> fun processedData -> File.WriteAllLines(filePath, processedData)
    
    printfn "Dados salvos no arquivo: %s" filePath
    filePath

// Exemplo de uso
let sampleData = ["hello"; "world"; "fsharp"; "pipeline"; "random"; "file"; "a"; "test"]

[<EntryPoint>]
let main argv =
    printfn "Processando dados com pipeline..."
    let savedFilePath = saveDataToRandomFile sampleData
    printfn "Processamento concluído. Arquivo salvo em: %s" savedFilePath
    0