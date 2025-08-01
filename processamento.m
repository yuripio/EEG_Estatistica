savdir = 'C:\Users\Bio Lab\Documents\A\DADOS';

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

for i = 3 : size(data_files, 1)
    folder = strcat('C:\Users\Bio Lab\Documents\A\DADOS\', data_files(i).name);
    
    %Abrir os arquivos para cada frequência
    
    data10_1{i- 2} = load([folder,'\','10_segData_1.mat']);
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

electromagneticSource(data125_1, "ChargeDensity", rho);

%% MÉDIA DE TODOS AS ÉPOCAS DE TODOS OS VOLUNTÁRIOS PARA DETERMINADO ELETRODO
% med10_d = med(data10_1);
% med10_e = med(data10_2);
% 
% med25_d = med(data25_1);
% med25_e = med(data25_2);
% 
% med50_d = med(data50_1);
% med50_e = med(data50_2);
% 
% med100_d = med(data100_1);
% med100_e = med(data100_2);
%     
% med125_d = med(data125_1);
% med125_e = med(data125_2);
% 
% eletsel = 57;
% 
% med10_d = med10_d(eletsel,:,:);
% med10_e = med10_e(eletsel,:,:);
% 
% med25_d = med25_d(eletsel,:,:);
% med25_e = med25_e(eletsel,:,:);
% 
% med50_d = med50_d(eletsel,:,:);
% med50_e = med50_e(eletsel,:,:);
% 
% med100_d = med100_d(eletsel,:,:);
% med100_e = med100_e(eletsel,:,:);
%     
% med125_d = med125_d(eletsel,:,:);
% med125_e = med125_e(eletsel,:,:);








% AMPLITUDE E LATENCIA DOS DADOS DO ELETRODO CZ NO P300
% lp = 200;
% fsample = 1024;
%  
% minW = 200 + 200;
% maxW = 400 + 200;
% minW = round(minW/1000*fsample);
% maxW = round(maxW/1000*fsample);
% wind = (minW:maxW);
% t = linspace(-lp, (length(med125_d) - 205 -1)/fsample*1000, length(med125_d));
%  
% [amp10_d, lat10_d] = findPositiveERP(med10_d, wind, lp, fsample);
% [amp10_e, lat10_e] = findPositiveERP(med10_e, wind, lp, fsample);
%  
% [amp25_d, lat25_d] = findPositiveERP(med25_d, wind, lp, fsample);
% [amp25_e, lat25_e] = findPositiveERP(med25_e, wind, lp, fsample);
%  
% [amp50_d, lat50_d] = findPositiveERP(med50_d, wind, lp, fsample);
% [amp50_e, lat50_e] = findPositiveERP(med50_e, wind, lp, fsample);
%  
% [amp100_d, lat100_d] = findPositiveERP(med100_d, wind, lp, fsample);
% [amp100_e, lat100_e] = findPositiveERP(med100_e, wind, lp, fsample);
% 
% [amp125_d, lat125_d] = findPositiveERP(med125_d, wind, lp, fsample);
% [amp125_e, lat125_e] = findPositiveERP(med125_e, wind, lp, fsample);








% TESTE ANOVA APLICADO PARA A AMPLITUDE E LATENCIA NO INTERVALO P300
% vetAmp = [amp10_d, amp10_e, amp25_d, amp25_e, amp50_d, amp50_e, amp100_d, amp100_e, amp125_d, amp125_e]; 
% vetLat = [lat10_d, lat10_e, lat25_d, lat25_e, lat50_d, lat50_e, lat100_d, lat100_e, lat125_d, lat125_e]; 
% 
% groups1 = [repmat({'10'}, 20,1); repmat({'25'}, 20,1); repmat({'50'}, 20,1); repmat({'100'}, 20,1); repmat({'125'}, 20,1)];
% groups2 = [repmat({'1'}, 10,1); repmat({'2'}, 10,1); repmat({'1'}, 10,1); repmat({'2'}, 10,1); repmat({'1'}, 10,1); repmat({'2'}, 10,1); ...
%             repmat({'1'}, 10,1); repmat({'2'}, 10,1); repmat({'1'}, 10,1); repmat({'2'}, 10,1) ];


%AMPLITUDE
%[p,tbl,stats] = anovan(vetAmp,{groups1' groups2'},'model',2,'varnames',{'frequência','lado'});


%LATENCIA
%[p,tbl,stats] = anovan(vetLat,{groups1' groups2'},'model',2,'varnames',{'frequência','lado'});










%TESTE DE COEFICIENTE DE VARIÂNCIA

% med10_d_mean = mean(med10_d, 3);
% med10_e_mean = mean(med10_e, 3);
% 
% med25_d_mean = mean(med25_d, 3);
% med25_e_mean = mean(med25_e, 3);
% 
% med50_d_mean = mean(med50_d, 3);
% med50_e_mean = mean(med50_e, 3);
% 
% med100_d_mean = mean(med100_d, 3);
% med100_e_mean = mean(med100_e, 3);
%     
% med125_d_mean = mean(med125_d, 3);
% med125_e_mean = mean(med125_e, 3);
% 
% 
% med10_d_sd = std(med10_d,0,3);
% med10_e_sd = std(med10_e,0,3);
% 
% med25_d_sd = std(med25_d,0,3);
% med25_e_sd = std(med25_e,0,3);
% 
% med50_d_sd = std(med50_d,0,3);
% med50_e_sd = std(med50_e,0,3);
% 
% med100_d_sd = std(med100_d,0,3);
% med100_e_sd = std(med100_e,0,3);
%     
% med125_d_sd = std(med125_d,0,3);
% med125_e_sd = std(med125_e,0,3);

% x = med125_d(:,500,:);
% 
% for i = 1:1230
%     med125_d_cv(i) = (mrdivide(med125_d_sd(:,i), med125_d_mean(:,i)))*100;
% end










%VETOR DE AMPLITUDES E LATENCIAS 
% m_amp_d = [amp10_d; amp25_d; amp50_d; amp100_d; amp125_d];
% m_amp_e = [amp10_e; amp25_e; amp50_e; amp100_e; amp125_e];
% 
% m_lat_d = [lat10_d; lat25_d; lat50_d; lat100_d; lat125_d];
% m_lat_e = [lat10_e; lat25_e; lat50_e; lat100_e; lat125_e];
% 
% 
% amp = [amp10_d; amp10_e; amp25_d; amp25_e; amp50_d; amp50_e; amp100_d; amp100_e; amp125_d; amp125_e];
% 
% lat = [lat10_d; lat10_e; lat25_d; lat25_e; lat50_d; lat50_e; lat100_d; lat100_e; lat125_d; lat125_e];








%IMPRESSÃO DOS GRÁFICOS
% figure(1)
% plot_boxplot(amp', {'10', '25', '50', '100', '125'}, 'Variação da amplitude do P300', 'Amplitude');
% 
% figure(2)
% plot_boxplot(lat', {'10', '25', '50', '100', '125'}, 'Variação da latência do P300', 'Latência');
%%
% figure(1)
% plot(t, elet10d, 'Color', [98, 9, 212]/255, 'LineWidth', 2)
% hold on
% plot(t, elet25d,'Color', [8, 198, 205]/255, 'LineWidth', 2)
% plot(t, elet50d, 'Color', [254, 205, 112]/255, 'LineWidth', 2)
% plot(t, elet100d, 'Color', [225, 54, 167]/255, 'LineWidth', 2)
% plot(t, elet125d, 'Color', [255, 159, 111]/255, 'LineWidth', 2)
% hold off
% legend('10Hz','25Hz', '50Hz', '100Hz', '125Hz')
% xlabel('tempo (ms)')
% ylabel('amplitude (uV)')
% title('Média de todos os voluntários para o eletrodo CZ do lado direito')
% %Configurações do gráfico
% set(gca, ...
%   'Box'         , 'off'     , ...
%   'TickDir'     , 'out'     , ...
%   'TickLength'  , [.02 .02] , ...
%   'XMinorTick'  , 'on'      , ...
%   'YMinorTick'  , 'on'      , ...
%   'YGrid'       , 'off'      , ...
%   'XColor'      , [.25 .25 .25], ...
%   'YColor'      , [.25 .25 .25], ...
%   'LineWidth'   , 1         );
% 
% set(gcf,'color','w');
% set( gca, 'FontName'   , 'Helvetica', 'FontSize', 14);
% 
% 
% med10_e = mean(med10_e, 3);
% elet10e = med10_e(eletsel,:);
% 
% med25_e = mean(med25_e, 3);
% elet25e = med25_e(eletsel,:);
% 
% med50_e = mean(med50_e, 3);
% elet50e = med50_e(eletsel,:);
% 
% med100_e = mean(med100_e, 3);
% elet100e = med100_e(eletsel,:);
% 
% med125_e = mean(med125_e, 3);
% elet125e = med125_e(eletsel,:);
% 
% figure(2)
% plot(t, elet10e, 'Color', [98, 9, 212]/255, 'LineWidth', 2)
% hold on
% plot(t, elet25e,'Color', [8, 198, 205]/255, 'LineWidth', 2)
% plot(t, elet50e, 'Color', [254, 205, 112]/255, 'LineWidth', 2)
% plot(t, elet100e, 'Color', [225, 54, 167]/255, 'LineWidth', 2)
% plot(t, elet125e, 'Color', [255, 159, 111]/255, 'LineWidth', 2)
% hold off
% legend('10Hz','25Hz', '50Hz', '100Hz', '125Hz')
% xlabel('tempo (ms)')
% ylabel('amplitude (uV)')
% title('Média de todos os voluntários para o eletrodo CZ do lado esquerdo')
% %Configurações do gráfico
% set(gca, ...
%   'Box'         , 'off'     , ...
%   'TickDir'     , 'out'     , ...
%   'TickLength'  , [.02 .02] , ...
%   'XMinorTick'  , 'on'      , ...
%   'YMinorTick'  , 'on'      , ...
%   'YGrid'       , 'off'      , ...
%   'XColor'      , [.25 .25 .25], ...
%   'YColor'      , [.25 .25 .25], ...
%   'LineWidth'   , 1         );
% 
% set(gcf,'color','w');
% set( gca, 'FontName'   , 'Helvetica', 'FontSize', 14);
% %% TOPOPLOT - ENERGIA
% 
% chanlocs = load('C:\Users\maria\OneDrive - Universidade Federal de Uberlândia\UFU\ARTIGOS\ARTIGO NEURODAY_2023\eloc60.mat');
%     chanlocs = chanlocs.eloc60;
%     
% %Cálculo da energia do sinal - janela 250 a 350 
% minW = 250 + 200;
% maxW = 350 + 200;
% minW = round(minW/1000*fsample);
% maxW = round(maxW/1000*fsample);
% 
% ERP10d_energia = sum(abs(med10_d(:,minW:maxW)).^2,2); % Cálculo da energia do sinal, em cada eletrodo
% ERP25d_energia = sum(abs(med25_d(:,minW:maxW)).^2,2);
% ERP50d_energia = sum(abs(med50_d(:,minW:maxW)).^2,2);
% ERP100d_energia = sum(abs(med100_d(:,minW:maxW)).^2,2);
% ERP125d_energia = sum(abs(med125_d(:,minW:maxW)).^2,2);
% 
% ERP10e_energia = sum(abs(med10_e(:,minW:maxW)).^2,2); % Cálculo da energia do sinal, em cada eletrodo
% ERP25e_energia = sum(abs(med25_e(:,minW:maxW)).^2,2);
% ERP50e_energia = sum(abs(med50_e(:,minW:maxW)).^2,2);
% ERP100e_energia = sum(abs(med100_e(:,minW:maxW)).^2,2);
% ERP125e_energia = sum(abs(med125_e(:,minW:maxW)).^2,2);
% 
% mat_ern = [ERP10d_energia, ERP25d_energia, ERP50d_energia, ERP100d_energia, ERP125d_energia, ERP10e_energia, ERP25e_energia, ERP50e_energia, ERP100e_energia, ERP125e_energia];
% ern_max = max(mat_ern(:));
% 
% figure(3)
% plotar(ERP10d_energia, 0, ern_max, 10, 1)
% 
% figure(4)
% plotar(ERP25d_energia, 0, ern_max, 25, 1)
% 
% figure(5)
% plotar(ERP50d_energia, 0, ern_max, 50, 1)
% 
% figure(6)
% plotar(ERP100d_energia, 0, ern_max, 100, 1)
% 
% figure(7)
% plotar(ERP125d_energia, 0, ern_max, 125, 1)
% 
% figure(8)
% plotar(ERP10e_energia, 0, ern_max, 10, 2)
% 
% figure(9)
% plotar(ERP25e_energia, 0, ern_max, 25, 2)
% 
% figure(10)
% plotar(ERP50e_energia, 0, ern_max, 50, 2)
% 
% figure(11)
% plotar(ERP100e_energia, 0, ern_max, 100, 2)
% 
% figure(12)
% plotar(ERP125e_energia, 0, ern_max, 125, 2)
% 
% %% TOPOPLOT - MEDIA
% ERP10d_med = mean(med10_d(:,minW:maxW), 2);
% ERP25d_med = mean(med25_d(:,minW:maxW), 2);
% ERP50d_med = mean(med50_d(:,minW:maxW), 2);
% ERP100d_med = mean(med100_d(:,minW:maxW), 2);
% ERP125d_med = mean(med125_d(:,minW:maxW), 2);
% 
% ERP10e_med = mean(med10_e(:,minW:maxW), 2);
% ERP25e_med = mean(med25_e(:,minW:maxW), 2);
% ERP50e_med = mean(med50_e(:,minW:maxW), 2);
% ERP100e_med = mean(med100_e(:,minW:maxW), 2);
% ERP125e_med = mean(med125_e(:,minW:maxW), 2);
% 
% mat_med = [ERP10d_med, ERP25d_med, ERP50d_med, ERP100d_med, ERP125d_med, ERP10e_med, ERP25e_med, ERP50e_med, ERP100e_med, ERP125e_med];
% med_max = max(mat_med(:));
% med_min = min(mat_med(:));
% 
% figure(13)
% plotar(ERP10d_med, med_min, med_max, 10, 1)
% 
% figure(14)
% plotar(ERP25d_med, med_min, med_max, 25, 1)
% 
% figure(15)
% plotar(ERP50d_med, med_min, med_max, 50, 1)
% 
% figure(16)
% plotar(ERP100d_med, med_min, med_max, 100, 1)
% 
% figure(17)
% plotar(ERP125d_med, med_min, med_max, 125, 1)
% 
% figure(18)
% plotar(ERP10e_med, med_min, med_max, 10, 2)
% 
% figure(19)
% plotar(ERP25e_med, med_min, med_max, 25, 2)
% 
% figure(20)
% plotar(ERP50e_med, med_min, med_max, 50, 2)
% 
% figure(21)
% plotar(ERP100e_med, med_min, med_max, 100, 2)
% 
% figure(22)
% plotar(ERP125e_med, med_min, med_max, 125, 2)



% findPositiveERP9( )