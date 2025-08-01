function [Amplitude, Latency] = findPositiveERP(erpSignal, windERP, beginEp, fsample)

Amplitude = []; Pos = []; Latency =[];
for j = 1: size(erpSignal, 3)
    for i = 1: size(erpSignal,1)
        signal = erpSignal(i,windERP, j);
        try
            %Tentar encontrar o ponto de máximo local
            [Amplitude(i,j), Pos(i,j)] = findpeaks(signal, 'Npeaks',1, 'MinPeakHeight', 0, 'SortStr','descend');
            Pos(i,j) = Pos(i,j) + windERP(1) -1;
            Latency(i,j) = Pos(i,j)/fsample*1000 - beginEp;
        catch
            try
                %Tentar encontrar o ponto de máximo local através do
                %gradiente
                ds = gradient(signal);
                [~,pkidx] = findpeaks(ds, 'Npeaks', 1, 'SortStr','descend');
                [Amplitude(i,j), Pos(i,j)] = max(signal(pkidx:pkidx+50));

                Pos(i,j) = Pos(i,j) + windERP(1) + pkidx - 1;
                Latency(i,j) = Pos(i,j)/fsample*1000 - beginEp;
            catch
                %Pegar o ponto de máximo da janela
                [Amplitude(i,j), Pos(i,j)] = max(signal);
                Pos(i,j) = Pos(i,j) + windERP(1) -1;
                Latency(i,j) = Pos(i,j)/fsample*1000 - beginEp;
            end
        end
%         cla
%         plot(erpSignal(i,:,j))
%         hold on; plot(Pos(i,j),Amplitude(i,j),'ro','linewidth',2, 'color',[0.25, 0.25, 0.25])
    end
end

end

