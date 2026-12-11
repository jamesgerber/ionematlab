function [SUA,verstring]=ReturnSupplyUtilizationAccountsData;
% return FoodBalanceSheet data

persistent a

if isempty(a)
    
    a=readgenericcsv([getenv("GEOSPATIAL_DRIVE") '/SourceData/FAOStat/SupplyUtilization/2026-12-09_version2026-11-23/SUA_Crops_Livestock_E_All_Data_(Normalized).csv']);
end

verstring='2026-11-23';

SUA=a;
