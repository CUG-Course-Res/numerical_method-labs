function out = output_dir()
src = fileparts(fileparts(mfilename('fullpath')));
root = fileparts(src);
out = fullfile(root,'output');
if ~exist(out,'dir'), mkdir(out); end
end
