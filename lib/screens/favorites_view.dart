
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/l10n/app_localizations.dart';
import 'package:travel_app/providers/travel_provider.dart';
import 'package:travel_app/screens/travel_detail_view.dart';

class FavoritesView extends StatefulWidget {
  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.favorites , 
        style: Theme.of(context).textTheme.headlineLarge)
        ),
        body: Consumer<TravelProvider>(
          builder: (BuildContext context, travelProvider, _) { 
            return ListView.builder(
              itemCount: travelProvider.favoriteTravels.length ,
              itemBuilder: (context, index) {
                final travel = travelProvider.favoriteTravels[index];
                
                return Card(
                  margin: EdgeInsets.all(10),
                  elevation: 3,
                  child:ListTile(
                    title: Text(travel.title , 
                      style: Theme.of(context).textTheme.titleLarge
                      ),
                    subtitle: Text("${travel.country}, ${travel.region}" , 
                      style: Theme.of(context).textTheme.titleMedium
                      ),
                    onTap: (){
                       Navigator.push(
                  context , 
                  MaterialPageRoute(builder: (context) => TravelDetailView(travel: travel)));
                    },
                    trailing: Icon(Icons.chevron_right),
                    iconColor:Color.fromRGBO(255, 240, 255, 0.7),
                  )
                );
              }
              
            );
         }
         )

        
    );
      
  }
}