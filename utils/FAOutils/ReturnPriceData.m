function [PD,verstring]=ReturnPriceData;
% ReturnPriceData - read in FAOstat price data, keep persistent

persistent a

if isempty(a)
    thissetdir= '/SourceData/FAOStat/Prices/2026-12-09_version2026-11-23/';
    a=readgenericcsv([ getenv("GEOSPATIAL_DRIVE") thissetdir 'Prices_E_All_Data_(Normalized).csv']);


    a=rmfield(a,'Year_Code');
    a=rmfield(a,'Flag');
end
verstring='2026-11-23';

PD=a;
