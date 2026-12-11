function [EFL,verstring]=ReturnEFLData;
% return Emissions From Livestock data

persistent a

if isempty(a)

    
%    a=readgenericcsv([DPD '/ext/FAOstat/EmissionsFromCrops/Emissions_crops_E_All_Data_Normalized_DownloadApril10_2025/' ...
%        'Emissions_crops_E_All_Data_Normalizednq.txt'],1,tab,1);
    a=readgenericcsv([getenv("GEOSPATIAL_DRIVE") '/SourceData/FAOStat/EmissionsFromLivestock/2026-12-09_version-2026-11-23/' ...
        'Emissions_livestock_E_All_Data_(Normalized).csv']);


    tmp=a.Area_Code_M49;

    for j=1:numel(tmp);
        tmp{j}=strrep(tmp{j},'''','');
    end
    tmpnum=str2double(tmp);

    a.AreaM49Num=tmpnum;

end

%verstring='April10_2025';
verstring='2026-11-23';

EFL=a;
