function mr = reconstruction_filter(mq, fs, t)
    N = numel(mq);
    if numel(t) == N && max(abs(fs*t(:).' - (0:N-1))) < 1e-9
        mr = mq(:).';
        return;
    end
    mr = zeros(1, numel(t));
    chunk = 500;
    for s = 1:chunk:numel(t)
        e = min(s + chunk - 1, numel(t));
        u = fs*t(s:e).' - (0:N-1);
        S = ones(size(u));
        nz = u ~= 0;
        S(nz) = sin(pi*u(nz))./(pi*u(nz));
        mr(s:e) = (S*mq(:)).';
    end
end
