public with sharing class PokemonClient {
    
    public static String getPokemon(String endPoint){
        if(String.isBlank(endPoint)){
            return null;
        }
       
        HttpRequest req = new HttpRequest();
        req.setEndpoint(endPoint);
        req.setMethod('GET');


        HttpResponse res = new Http().send(req);
        try{
            
            if(res.getStatusCode() == 200 ){
                return res.getBody();
                
            }
            
        }CATCH(Exception e){
            System.debug('Exception : >>> ' + res.getStatusCode() + ' ' + res.getBody());
            return null;

        }
        
        
        return null;
        
        
    }
    
}