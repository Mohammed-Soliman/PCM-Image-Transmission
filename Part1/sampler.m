function [ts, ms] = sampler(m, T, fs)
    N = floor(T*fs + 1e-9);
    ts = (0:N-1)/fs;
    if isa(m, 'function_handle')
        ms = m(ts);
        if isscalar(ms)
            ms = ms*ones(1, N);
        end
    else
        m = m(:).';
        ms = m(min(round(ts*numel(m)/T) + 1, numel(m)));
    end
    ms = ms(:).';
end
