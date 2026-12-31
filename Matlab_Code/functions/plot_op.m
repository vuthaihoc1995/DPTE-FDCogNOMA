function plot_op(x,R,labels,withApp)
% Common plot style: R{m} is the 9-by-n output of run_case for setting m.
c = [0 0.4470 0.7410; 0.8500 0.3250 0.0980; 0.4660 0.6740 0.1880];
ls = {'-','--','-.'};  mk = {'o','s','^'};  hold on; box on; grid on;
nm = {'Primary (ana.)','Secondary (ana.)','Joint (ana.)'};
for m = 1:numel(R)
    for q = 1:3
        hs = plot(x,R{m}(3+q,:),mk{m},'Color','k','MarkerSize',6,'LineWidth',1);
        if q==1, set(hs,'DisplayName',labels{m}); else, set(hs,'HandleVisibility','off'); end
    end
end
for m = 1:numel(R)
    for q = 1:3
        ha = plot(x,R{m}(q,:),ls{q},'Color',c(q,:),'LineWidth',1.2);
        if m==1, set(ha,'DisplayName',nm{q}); else, set(ha,'HandleVisibility','off'); end
        if withApp
            hp = plot(x,R{m}(6+q,:),':m','LineWidth',1);
            if m==1 && q==1, set(hp,'DisplayName','High-SNR approximation'); else, set(hp,'HandleVisibility','off'); end
        end
    end
end
ylabel('Outage probability');  ylim([0 1]);
lg = legend('show');  set(lg,'Location','best','Interpreter','latex','Box','off');
set(gca,'FontName','Helvetica','FontSize',12);
end
