function plot_boxplot(values, labels, titleT, ylabelT)

%Preparando os dados
nNaN = size(values,2)/2;
newValues = [];
j = 1;
for i = 1:nNaN
    newValues = [newValues, values(:,j:j+1), NaN(size(values,1), 1)];
    j = j+2;
end
newValues = newValues(:,1:end-1);

hAx = axes;           % create axes object and handle
bp = boxplot(newValues);

%Alterando o gráfico para deixar mais bonito
a = get(get(gca,'children'),'children');   % Get the handles of all the objects
t = get(a,'tag');   % List the names of all the objects 

set(a(strcmp(t, 'Box')), 'Color', 'k');   % Alterações nos blocos
set(a(strcmp(t, 'Median')), 'Color', 'k');   % Alterações na linha média

set(a,'linewidth', 2); %Alterar a grossura da linha

set(gca,'xtick',1.5:3:size(newValues,2)+1.5); %Labels centralizadas
set(gca,'xticklabel',labels); %Adicionar as labels desejadas

%ylim([200 max(newValues(:))*1.1]); %Limites do gráfico - para latência
xl = ylim;
ylim([xl(1) max(newValues(:))*1.2]);

%Mudar a cor que preenche os blocos
%color = [([0.7608    0.6392    0.6392]); ([0.9255    0.8314    0.8235]); ([1    1    1]) ]; 
%color = [([117, 165, 174]/255); ([93, 150, 127]/255); ([1    1    1]) ]; 

color = [([	255, 44, 223]/255); ([	39, 238, 241]/255); ([1    1    1]) ]; 

k = 1;
h = findobj(gca,'Tag','Box'); 
for j=length(h):-1:1 
    patch(get(h(j),'XData'),get(h(j),'YData'),color(k,:),'FaceAlpha',.70);
    k = k+1;
    if k == 4 
        k = 1; 
    end
end 

%Adicionar título, nome dos eixos e legenda
if ~isempty(titleT)
    hTitle  = title (titleT);
    set( hTitle,'FontSize'   , 18,'FontWeight' , 'bold', 'FontName'   , 'AvantGarde');
end
hXLabel = xlabel('Frequências (Hz)');
hYLabel = ylabel(ylabelT);
%hYLabel = ylabel('Amplitude (uv)');
hLegend = legend('Direita' , 'Esquerda', 'Orientation','horizontal');

%Configuração dos textos do gráfico
set( gca, 'FontName'   , 'Futura' );
set([hXLabel, hYLabel],'FontName'   , 'AvantGarde');
set([hLegend, gca], 'FontSize', 15);
set([hXLabel, hYLabel]  , 'FontSize'   , 16);

%Configurações do gráfico
set(gca, ...
  'Box'         , 'off'     , ...
  'TickDir'     , 'out'     , ...
  'TickLength'  , [.02 .02] , ...
  'YGrid'       , 'on'      , ...
  'XColor'      , [.3 .3 .3], ...
  'YColor'      , [.3 .3 .3], ...
  'GridLineStyle', '-.', ...
  'LineWidth'   , 1         );

end

