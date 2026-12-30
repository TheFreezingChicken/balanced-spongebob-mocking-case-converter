% SPDX-FileCopyrightText: 2026 The Freezing Chicken
% SPDX-License-Identifier: AGPL-3.0-only

% Use the shared MATLAB/Octave converter from its own directory.
addpath(fileparts(mfilename('fullpath')));
args = argv();
if isempty(args)
    args = {'-'};
end

% fgetl returns a number only at EOF, preserving empty lines as strings.
switch args{1}
    case {'-h', '--help'}
        disp('Usage: mock.m [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]');
    case {'-', '-i', '--stdin'}
        while true
            line = fgetl(stdin);
            if ~ischar(line), break; end
            fprintf('%s\n', mock_case(line));
            fflush(stdout);
        end
    otherwise
        if strcmp(args{1}, '--'), args = args(2:end); end
        fprintf('%s\n', mock_case(strjoin(args, ' ')));
end
