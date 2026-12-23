public with sharing class PokemonQueueable  implements Queueable, Database.AllowsCallouts {

private String endpoint;

public PokemonQueueable(String endpoint){
    this.endpoint = endpoint;
}
public void execute(QueueableContext context){

        API_Pokemon__mdt metadata = API_Pokemon__mdt.getInstance('API');
        if(metadata == null){
            System.debug('Custom Metadata nao encontrado');
        }

    String body = PokemonClient.getPokemon(endPoint);

    if(String.isBlank(body)){
        return;
    }
    WrapperClass wrapper = WrapperClass.parse(body);

    List<ChallengeUser__c> toUpdate = new List<ChallengeUser__c>();

    for(WrapperClass.Pokemon pokemon :wrapper.results){
        ChallengeUser__c record = new ChallengeUser__c();
        record.name = pokemon.name != null?  pokemon.name : null;
        record.url__c = pokemon.url != null? pokemon.url : null; 

        toUpdate.add(record);
    }
    update toUpdate;

    if(!String.isBlank(wrapper.next)){
        System.enqueueJob( new PokemonQueueable(wrapper.next));
    }

    

}

}