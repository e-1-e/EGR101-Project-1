% xin [1 W_Ecoefficient, 2 rho_CRUISE, 3 V_CRUISE, 4 A, 5 SFC, 6 R, 7 C_LMAX, 8 V_STALL, 9 N, 10 fuselage_diameter]
function f = representationOfError(xin)
    rhoSLS = 2.3769 * 10^(-3);
    cruisingTime = xin(6)/(xin(3)/1.467) + 45/60

    myFuelWeightCoefficient = 0.15 + 3.33 * 10^-5 * (xin(6) - 1000)
    grossWeight = (170 * xin(9) + 2000)/(1 - xin(1) - myFuelWeightCoefficient)
    wingPlanformArea = (2 * grossWeight)/(xin(7) * rhoSLS * xin(8)^2)
    cruisingLiftCoeff = grossWeight/(0.5 * xin(2) * xin(3)^2 * wingPlanformArea)
    dragCoefficient = .012 + .000667 * xin(10) + (cruisingLiftCoeff)^2/(pi * xin(4))
    cruisingThrust = 0.5 * xin(2) * dragCoefficient * xin(3)^2 * wingPlanformArea


    equation3 = myFuelWeightCoefficient * grossWeight
    equation18 = xin(5) * cruisingThrust * cruisingTime

    f = abs(equation18 - equation3)/equation3 * 100;
