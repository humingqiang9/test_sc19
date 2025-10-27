import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class CalculatorAddTest {
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals(5, result);
        
        // Additional test cases
        assertEquals(0, calculator.add(0, 0));
        assertEquals(-1, calculator.add(-5, 4));
        assertEquals(10, calculator.add(7, 3));
    }
}
