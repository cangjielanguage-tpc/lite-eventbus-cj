package eventbus

@Test
public class Mytest{
    @TestCase
    func mytest (): Unit {
        var map = LinkedHashMap()
        map.put(2,2)
        map.put(4,4)
        map.put(3,3)
        map.put(5,5)
        map.put(6,6)
        map.remove(2)
        @Assert(map.get(3).getOrThrow(), 3)
    }
}