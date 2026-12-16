function [FD,verstring]=ReturnForestryData;
% ReturnForestryData - read in FAOstat forestry data, keep in
% persistent
persistent a

if isempty(a)
    a=readgenericcsv('~/shareddrives/GeospatialDrive/ProcessedData/FAOStat/Forestry/Forestry_Download02Dec2026_LastUpdateJan9/Forestry_E_All_Data_Normalizednq.txt',1,tab,1);
    a=rmfield(a,'Year_Code');
    a=rmfield(a,'Note');
    a=rmfield(a,'Flag');
end
verstring='Dec2026';

FD=a;
