/*
The Ruined Horror Gazebo at 410,-554
crate
The Loathsome Blood Quarry at 557,-540
The Yawning Evil Ziggurat at 288,-335

http://127.0.0.1:60080/crimbo26.php?action=adventure&pos=128, 39
http://127.0.0.1:60080/crimbo26.php?action=adventure&pos=568, 538
http://127.0.0.1:60080/crimbo26.php?action=adventure&pos=16,-124

Grasper, Headstack, Old Soul, Roaster
GHO
GRO
GRH
HOR

Balor (Liquid Soul, Quisling Souls)
Yodeler, Evisceratee, Zippergut
*/

void preAdv(){
    //Abort checks
    //Aborts if Beaten Up
    if(have_effect($effect[Beaten Up]).to_boolean()){
        abort("We lost the last combat. Aborting.");
    }

    //Aborts if out of adventures
    if (my_adventures() == 0){
        abort("Out of adventures. Aborting.");
    }

    //Checks to see if you want to adventure while overdrunk; aborts if not.
    if (my_inebriety() > inebriety_limit() || (my_inebriety() >= inebriety_limit() && my_familiar() == $familiar[stooper])){
        if (!user_confirm("It seems like you might be overdrunk. Adventure anyway?")){
            abort();
        }
    }

    //Sweats out booze when using designer sweatpants. Basically should only apply in Town Square.
    if((get_property("sweat").to_int() == 100) && (get_property("_sweatOutSomeBoozeUsed").to_int() == 3)){
        print("Sweating out some sweat!", "green");
        use_skill($skill[Make Sweat-ade]);
    }

    //Familiar logic
    if(get_property("_knuckleboneDrops").to_int() < 100) {
        if(my_familiar() != $familiar[Skeleton of Crimbo Past]){
            use_familiar($familiar[Skeleton of Crimbo Past]);
            if(available_amount($item[small peppermint-flavored sugar walking crook]).to_boolean()){
                cli_execute("equip small peppermint-flavored sugar walking crook");
            }
        }
    } else {
        use_familiar($familiar[Cookbookbat]);
        if(available_amount($item[amulet coin]).to_boolean()){
            cli_execute("equip amulet coin");
        }
        else if(available_amount($item[amulet coin]).to_boolean()){
            cli_execute("equip astral pet sweater");
        }
    }
}

string[string] coordMap = {
    "": "crimbo26.php?action=adventure&pos=410,-554",
    "S": "adventure.php?snarfblat=240",
    "SA": "crimbo26.php?action=adventure&pos=557,-540",
    "SAL": "crimbo26.php?action=adventure&pos=288,-335"
};

void main(int turns){
    //Modify this as necessary.
    if(get_auto_attack().to_string() != "99213082"){
        print("Setting auto-attack to 99213082 (coupo)");
        set_auto_attack("coupo");
    }

   int startingAdvs = total_turns_played();
    int endingAdvs = total_turns_played() + turns;

    while (total_turns_played() < endingAdvs){
        foreach heartstoneString, url in coordMap{
            string heartstoneLetters = get_property("heartstoneLetters");

            if(length(heartstoneLetters) == 4){
                set_property("heartstoneLetters", "");
                heartstoneLetters = "";
				print("Clearing heartstone letters", "blue");
            }

            if (!have_equipped($item[Heartstone])){
                abort("Heartstone is not equipped.");
            }

            if(total_turns_played() < endingAdvs && coordMap contains heartstoneLetters){
                preAdv();
                visit_url(coordMap[heartstoneLetters], false);
            } else if (total_turns_played() >= endingAdvs){
                abort("Ran " + turns.to_string() + " adventures");
            }
            else{
                abort("Heartstone string is off!");
            }
        }
    }
}
