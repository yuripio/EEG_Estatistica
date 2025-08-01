function [ERP_S] = plot_ERP(ERP, ern_min, ern_max,freq, stimSide)
chanlocs = load('C:\Users\maria\OneDrive - Universidade Federal de Uberlândia\UFU\ARTIGOS\ARTIGO NEURODAY_2023\eloc60.mat');
    chanlocs = chanlocs.eloc60;
clf
topoplot(ERP, chanlocs, 'maplimits',[ern_min, ern_max]); % plotar o mapa topográfico da energia do sinal na janela desejada
colorb = colorbar('FontSize',14);

    if stimSide == 1
        titlePlot = strcat('Estímulo: ', {' '}, num2str(freq), {'Hz e lado direito'});
    else
        titlePlot = strcat('Estímulo: ', {' '}, num2str(freq), {'Hz e lado esquerdo'});
    end
    
title(titlePlot, 'FontSize',16);  

if ern_min == 0
        name = char(strcat(num2str(freq), 'Hz_', num2str(stimSide), '_TopoplotEnergy'));
        saveas(gca, strcat(name, '.png'));
else
        name = char(strcat(num2str(freq), 'Hz_', num2str(stimSide), '_TopoplotMean'));
        saveas(gca, strcat(name, '.png'));    
end


% name = char(strcat('energia10Hz_dir_TopoplotEnergy'));
% saveas(gca, strcat(name, '.png'));

end

