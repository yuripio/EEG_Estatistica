savdir = 'C:\Users\Bio Lab\Documents\A';

% Abrindo todos os arquivos desejados (.mat na pasta)
data_files = dir(savdir);
data10_1 = cell(1, size(data_files, 1) - 2);
data10_2 = cell(1, size(data_files, 1) - 2);
data25_1 = cell(1, size(data_files, 1) - 2);
data25_2 = cell(1, size(data_files, 1) - 2);
data50_1 = cell(1, size(data_files, 1) - 2);
data50_2 = cell(1, size(data_files, 1) - 2);
data100_1 = cell(1, size(data_files, 1) - 2);
data100_2 = cell(1, size(data_files, 1) - 2);
data125_1 = cell(1, size(data_files, 1) - 2);
data125_2 = cell(1, size(data_files, 1) - 2);

for i = 0 : size(data_files, 1)
    folder = strcat('C:\Users\Bio Lab\Documents\A', data_files(i).name);
    
    %Abrir os arquivos para cada frequência
    
    data10_1{i} = load([folder,'\','10_segData_1.mat']);
    data10_1{i - 2} = data10_1{i -2}.segData;
    
    data10_2{i- 2} = load([folder,'\','10_segData_2.mat']);
    data10_2{i - 2} = data10_2{i -2}.segData;
    
    data25_1{i- 2} = load([folder,'\','25_segData_1.mat']);
    data25_1{i - 2} = data25_1{i -2}.segData;
    
    data25_2{i- 2} = load([folder,'\','25_segData_2.mat']);
    data25_2{i - 2} = data25_2{i -2}.segData;
    
    data50_1{i- 2} = load([folder,'\','50_segData_1.mat']);
    data50_1{i - 2} = data50_1{i -2}.segData;
    
    data50_2{i- 2} = load([folder,'\','50_segData_2.mat']);
    data50_2{i - 2} = data50_2{i -2}.segData; 
    
    data100_1{i- 2} = load([folder,'\','100_segData_1.mat']);
    data100_1{i - 2} = data100_1{i -2}.segData;
    
    data100_2{i- 2} = load([folder,'\','100_segData_2.mat']);
    data100_2{i - 2} = data100_2{i -2}.segData;
    
    data125_1{i- 2} = load([folder,'\','125_segData_1.mat']);
    data125_1{i - 2} = data125_1{i -2}.segData;
    
    data125_2{i- 2} = load([folder,'\','125_segData_2.mat']);
    data125_2{i - 2} = data125_2{i -2}.segData;

end
%% MÉDIA DE TODOS AS ÉPOCAS DE TODOS OS VOLUNTÁRIOS PARA DETERMINADO ELETRODO

med10_d = med(data10_1);
med10_e = med(data10_2);

med25_d = med(data25_1);
med25_e = med(data25_2);

med50_d = med(data50_1);
med50_e = med(data50_2);

med100_d = med(data100_1);
med100_e = med(data100_2);
    
med125_d = med(data125_1);
med125_e = med(data125_2);


eletsel = 57;

med10_d = mean(med10_d, 3);
elet10d = med10_d(eletsel,:);

med25_d = mean(med25_d, 3);
elet25d = med25_d(eletsel,:);

med50_d = mean(med50_d, 3);
elet50d = med50_d(eletsel,:);

med100_d = mean(med100_d, 3);
elet100d = med100_d(eletsel,:);

med125_d = mean(med125_d, 3);
elet125d = med125_d(eletsel,:);

lp = 200;
fsample = 1024;

%%
findPositive(med_10d,)