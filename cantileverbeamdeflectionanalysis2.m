L=3
I=8e-6
P=100:100:1200
DesignLimit=0.005
E_steel = 200e9;
E_aluminum = 69e9;
E_titanium = 114e9
SteelDeflection=(P*L^3)/(3*E_steel*I);
AluminumDeflection=(P*L^3)/(3*E_aluminum*I);
TitaniumDeflection = (P*L^3)/(3*E_titanium*I);
plot(P,SteelDeflection,"r-")
xlabel("Load")
ylabel("Deflection")
hold on 
plot(P,AluminumDeflection,"b-")
plot(P,TitaniumDeflection,"k-")
yline(DesignLimit,'r--','Design Limit')
legend('Steel', 'Aluminum', 'Titanium', 'Design Limit', 'Location', 'northwest');
hold off;
maxSteel = max(SteelDeflection);
maxAluminum=max(AluminumDeflection);
maxTitanium=max(TitaniumDeflection);
fprintf("Maximum steel deflection: %.5f m\n", maxSteel);
fprintf("Maximum aluminum deflection is %.5f m\n",maxAluminum);
fprintf("Maximum titanium deflection is %.5f m\n",maxTitanium);
if maxSteel > DesignLimit
    fprintf("Steel exceeds the design limit.\n");
else
    fprintf("Steel meets the design requirement.\n");
end
if maxAluminum>DesignLimit
        fprintf("Aluminum exceeds the design limit.\n");
else
    fprintf("Aluminum meets the design requirement.\n");
end
if maxTitanium>DesignLimit
    fprintf("Titanium exceeds the design limit.\n");
else
    fprintf("Titanium meets the design requirement.\n");
end