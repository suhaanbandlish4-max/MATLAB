% Warmup Problem
%known variables
WindVelocity= linspace(0,20,21)
Area= 38013
AirDensity=1.225
PowerInput=0.5*AirDensity*Area.*WindVelocity.^3
plot(WindVelocity,PowerInput)
xlabel('WindVelocity')
ylabel('PowerInput')
legend('WindVelocity','PowerInput')
%%
readmatrix("US_Income_Inequality_Data(Income Data).csv")
readmatrix("US_Wealth_Inequality_Data(Wealth Data).csv")
data=readmatrix("US_Income_Inequality_Data(Income Data).csv")
year=data(:,1)
Group1=data(:,2)
Group2 = data(:,3)
Group3= data(:,4)
figure;
subplot(2,1,1)
plot(year,Group1,'r-'); hold on;
plot(year,Group2,'b-')