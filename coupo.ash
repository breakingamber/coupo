/*GHO (Grody Horror Restaurant) 128, 39
crate
B(LF) (Boreal Leg-Freezing Quarry) 568 538
EYL (Exothermic Yule-Log Ziggurat) 16, -124

http://127.0.0.1:60080/crimbo26.php?action=adventure&pos=128, 39
http://127.0.0.1:60080/crimbo26.php?action=adventure&pos=568, 538
http://127.0.0.1:60080/crimbo26.php?action=adventure&pos=16,-124

Grasper, Headstack, Old Soul, Roaster

Balor (Liquid Soul, Quisling Souls)
Yodeler, Evisceratee, Zippergut
*/

void preAdv(){


}


void main(int turns){
    if(get_auto_attack().to_string() != "99213082"){
        print("Setting auto-attack to 99213082 (coupo)");
        set_auto_attack("coupo");
    }

    int startingAdvs = my_adventures();

    while (startingAdvs - turns + 4 <= my_adventures()){
        if(get_property("heartstoneLetters") == "" || length(get_property("heartstoneLetters")) == 4){
        visit_url("crimbo26.php?action=adventure&pos=128,39", false);
        }
        if(get_property("heartstoneLetters") == "S"){
            visit_url("adventure.php?snarfblat=240", false);
        }
        if(get_property("heartstoneLetters") == "SA"){
            visit_url("crimbo26.php?action=adventure&pos=568,538", false);
        }
        if(get_property("heartstoneLetters") == "SAL"){
            visit_url("crimbo26.php?action=adventure&pos=16,-124", false);
        }
        
    }
    
}