public with sharing class WrapperClass {
    
    public Integer count;
    public String next;
    public String previous;
    public List<Pokemon> results;
    
    
    public class Pokemon{
        public String name;
        public String url;
    }
    
    public static WrapperClass parse(String json) {
        return (WrapperClass) System.JSON.deserialize(json, WrapperClass.class);
    }
    
}