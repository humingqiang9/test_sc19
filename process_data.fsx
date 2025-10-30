open System
open System.IO

// Função de exemplo que demonstra o uso de pipeline para processar dados
let processDataWithPipeline (data: string list) =
    data
    |> List.map (fun s -> s.Trim()) // Remove espaços em branco
    |> List.filter (fun s -> not (String.IsNullOrEmpty(s))) // Remove strings vazias
    |> List.map (fun s -> s.ToUpper()) // Converte para maiúsculas
    |> List.sort // Ordena alfabeticamente
    |> List.distinct // Remove duplicados

// Gera um nome de arquivo aleatório
let generateRandomFileName extension =
    let chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    let random = Random()
    let randomString = 
        [1..12] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "/workspace/output_%s%s" randomString extension

// Função principal que processa dados e salva em arquivo com nome aleatório
let processAndSaveData (data: string list) =
    let processedData = processDataWithPipeline data
    let fileName = generateRandomFileName ".txt"
    
    // Converte a lista em string, com cada item em uma linha
    let content = String.Join("\n", processedData)
    
    // Salva o conteúdo no arquivo
    File.WriteAllText(fileName, content)
    
    printfn "Dados processados salvos em: %s" fileName
    printfn "Conteúdo salvo:"
    processedData |> List.iter (printfn "%s")
    
    fileName

// Exemplo de uso
let sampleData = ["hello"; "world"; "fsharp"; "pipeline"; "hello"; "data"; "processing"; ""]

let resultFile = processAndSaveData sampleData

printfn "\nProcesso concluído. Arquivo gerado: %s" resultFile