
load("NucData.dat")


%1st column is #of generators,2-7th columns is generation
%in GWH for 2018-2023 respectivly.8-13th columns are the capacity factors

%rows:1 is browns ferry alabama, 2 is callaway missouri,
%3 is Donald C Cook chicago,4 is Labadie, Missouri
%5 is W A Parish Texas, 6 is John Twitty Missouri, 
%7 is west county FL, 8 is muskogee

%Variables for plant names, year matrix, and 1st menu option
PlantName=["(N)Browns Ferry" "(N)Callaway" "(N)Donald C Cook","(C)Labadie",...
    "(C)WA Parish","(C)John Twitty","(G)West County,FL","(G)Muskogee"];
Years=(2018:1:2023);

BigChoice=menu("Would you like to compare 2 plants, or view just 1?", ...
    "Compare","View One");

%Switch case for the 1st choice
switch BigChoice
    case 1 %for comparing 2 plants, 2 menus to determine plants


Plant1=menu("Choose 1st Plant to Compare",PlantName);

Plant2=menu("Choose 2nd Plant to Compare",PlantName);
Choice=menu("What to Compare?","Generation per Generator(GWh)", ...
    "Capacity Factor");



switch Choice %switch case for comparing Generation
    case 1
        Ratio1=NucData(Plant1,2:7)./NucData(Plant1,1);
        Ratio2=NucData(Plant2,2:7)./NucData(Plant2,1);
        
        %graphing stuff
        plot(Years,Ratio1)
        title("Generation per Generator vs Year")
        xlabel("Year")
        ylabel("Generation per Generator(GWh)")
        hold on

        plot(Years,Ratio2)
        legend([PlantName(Plant1),PlantName(Plant2)])
        hold off

    case 2 %case for comparing capcity factor 
        CF1 = NucData(Plant1, 8:13);
        CF2 = NucData(Plant2, 8:13);
        
        %graphing stuff
        plot(Years, CF1)
        title("Capacity Factor vs Year")
        xlabel("Year")
        ylabel("Capacity Factor")
        hold on
        
        plot(Years, CF2)
        legend([PlantName(Plant1), PlantName(Plant2)])
        hold off
end

    case 2 %case for viewing 1 reactor
        Plant1=menu("Choose Plant",PlantName);
        Choice=menu("What to View?","Generation per Generator(GWh)", ...
    "Capacity Factor");
        switch Choice
            case 1 %generation
                Ratio1 = NucData(Plant1, 2:7) ./ NucData    (Plant1, 1);
                plot(Years, Ratio1)
                title(["Generation per Generator vs Year for",PlantName(Plant1)])
                xlabel("Year")
                ylabel("Generation per Generator (GWh)")
                
            case 2 %capcity factor 
                CF1 = NucData(Plant1, 8:13);
                plot(Years, CF1)
                title(["Capacity Factor vs Year for",PlantName(Plant1)])
                xlabel("Year")
                ylabel("Capacity Factor")
        end
end
                
            