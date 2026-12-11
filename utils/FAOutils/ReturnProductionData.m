function [CPD,verstring]=ReturnProductionData;
% ReturnProductionData - read in FAOstat production data, keep in
% persistent

persistent a

if isempty(a)
    thissetdir= '/SourceData/FAOStat/Production/2026-12-09_version2025-12-31/';
    a=readgenericcsv([ getenv("GEOSPATIAL_DRIVE") thissetdir 'Production_Crops_Livestock_E_All_Data_(Normalized).csv']);


    a=rmfield(a,'Year_Code');
    a=rmfield(a,'Flag');
end
verstring='2025-12-31';

CPD=a;
