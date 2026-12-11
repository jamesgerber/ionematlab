function [FAOStatEmissions,verstring]=ReturnFAOStatEmissions
% return ReturnFBSEmissions data

persistent a

if isempty(a)
    
    a=readgenericcsv([getenv("GEOSPATIAL_DRIVE")  '/SourceData/FAOStat/' ...
        'Emissions/2026-12-09_version2026-11-23/' ...
        '/Emissions_Totals_E_All_Data_NOFLAG.csv']);
    a=WideToLong(a);

    % let's remove future values, and anything before 1980

    ii=a.Year<=2025 & a.Year >= 1980;

    a=subsetofstructureofvectors(a,ii)
    

end

verstring='2026-11-23';

FAOStatEmissions=a;
