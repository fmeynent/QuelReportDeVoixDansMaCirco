#Preparer jointure bureau de vote / circo 
xan select codeCirconscription,codeBureauVote ./bureaux-de-vote-circonscriptions.csv -o join_bv_circ.csv #commande lancée depuis le dossier data

#Préparer européennes 2024 
xan rename Code_commune,Code_BV -s "Code commune","Code BV" ./euro24.ssv | xan map 'if(len(Code_commune) == 4, fmt("0{}", Code_commune), Code_commune) as fullcc, if(len(Code_BV) < 4, lpad(Code_BV,4,0), Code_BV) as fullbv' |xan map 'fmt("{}_{}", fullcc,fullbv) as id_bv'| xan join --left id_bv - codeBureauVote ./join_bv_circ.csv | xan select codeCirconscription,id_bv,Code\ département,%\ Abstentions,'Libellé abrégé*','% Voix/inscrits*' | xan to json -o euro24_json.json