import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@RestController
@SpringBootApplication
public class SampleController_67890 {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello, World!";
    }
    
    public static void main(String[] args) {
        SpringApplication.run(SampleController_67890.class, args);
    }
}