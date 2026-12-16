function [CPD,verstring]=ReturnProductionData;
% ReturnProductionData - read in FAOstat production data, keep in
% persistent
% latest version Dec2025 (implemented Nov 23, 2026)
% previous version: Oct 2024
persistent a

if isempty(a)
    a=readgenericcsv('~/shareddrives/GeospatialDrive/ProcessedData/FAOStat/Production/Production_Download23Nov2026_Update31Dec2025/Production_Crops_Livestock_E_All_Data_Normalizednq.txt',1,tab,1);
    a=rmfield(a,'Year_Code');
    a=rmfield(a,'Note');
    a=rmfield(a,'Flag');
end
verstring='Dec_2025';

CPD=a;
