function save_plot(h,out,name)
set(h,'paperpositionmode','auto');
print(h,fullfile(out,[name '.png']),'-dpng','-r140');
close(h);
end
