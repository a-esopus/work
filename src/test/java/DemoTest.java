import org.junit.Test; 
import static org.junit.Assert.assertEquals; 
public class DemoTest { 
    @Test 
    public void testAdd() { 
        Demo d = new Demo(); 
        assertEquals(5, d.add(2, 3)); 
    } 
} 
