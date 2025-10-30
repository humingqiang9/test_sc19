import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Forçando uma exceção de divisão por zero
            int result = 10 / 0;
        } catch (ArithmeticException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            Random random = new Random();
            String fileName = "excecao_" + random.nextInt(10000) + ".txt";
            
            try {
                // Salvando a exceção em um arquivo
                FileWriter writer = new FileWriter(fileName);
                writer.write("Exceção capturada: " + e.getClass().getName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                // Escrevendo o stack trace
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