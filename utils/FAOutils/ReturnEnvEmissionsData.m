function [EED,verstring]=ReturnEnvEmissionsData;
% ReturnEnvEmissionsData - read in FAOstat environmental emissions data, keep in
% persistent

persistent a

if isempty(a)
    thissetdir= '/SourceData/FAOStat/EmissionsIntensities/2026-12-09_version2026-11-23/';
    a=readgenericcsv([ getenv("GEOSPATIAL_DRIVE") thissetdir 'Environment_Emissions_intensities_E_All_Data_(Normalized).csv']);
    a=rmfield(a,'Year_Code');
 %   a=rmfield(a,'Note');
    a=rmfield(a,'Flag');
end
verstring='2026-11-23';

EED=a;
