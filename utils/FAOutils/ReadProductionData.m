function a=ReadProductionData
% 
% firsttime=0
% if firsttime==1
%     wd=pwd
%     cd March18_2021_RevE/Production_Crops_Livestock_E_All_Data_Normalized
% 
%     csv2tabdelimited Production_Crops_Livestock_E_All_Data_Normalized.csv
%     !LC_CTYPE=C sed  's/"//g' Production_Crops_Livestock_E_All_Data_Normalized.txt > Production_Crops_Livestock_E_All_Data_Normalizednq.txt
% cd(wd)
% end

%cd March18_2021_RevE/Production_Crops_Livestock_E_All_Data_Normalized


a=readgenericcsv([getenv("GEOSPATIAL_DRIVE") '/SourceData/FAOStat/Production/2026-12-09_version2025-12-31/Production_Crops_Livestock_E_All_Data_(Normalized).csv']);
