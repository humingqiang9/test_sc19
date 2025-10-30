import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Lançando uma exceção de exemplo
            throw new IllegalArgumentException("Esta é uma exceção de exemplo");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            Random random = new Random();
            String fileName = "arquivo_" + random.nextInt(10000) + ".txt";
            
            try {
                // Salvando a informação da exceção em um arquivo
                FileWriter writer = new FileWriter(fileName);
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                writer.close();
                
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao salvar o arquivo: " + ioException.getMessage());
            }
        }
    }
}