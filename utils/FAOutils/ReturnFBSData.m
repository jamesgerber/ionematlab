function [FBS,verstring]=ReturnFBSData;
% return FoodBalanceSheet data

persistent a

if isempty(a)

    
    a=readgenericcsv([getenv("GEOSPATIAL_DRIVE") '/SourceData/FAOStat/FoodBalances/2026-09-12_version2026-09-21/FoodBalanceSheets_E_All_Data_(Normalized).csv']);
end

verstring='2026-09-21';

FBS=a;
