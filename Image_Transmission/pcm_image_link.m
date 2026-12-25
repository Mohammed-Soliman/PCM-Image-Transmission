function r = pcm_image_link(mVec, P)
    N = numel(mVec);
    fs = 1/P.D;
    [~, ms] = sampler(mVec, N, fs);
    [mq, idx] = quantizer(ms, P.qType, P.L, P.mp, P.mu);
    [x, bits] = encoder(idx, P.L, P.enc, P.A, P.Ns, fs);
    y = x;
    if P.noiseOn
        g = 10^(P.EbN0dB/10);
        if strcmpi(P.enc, 'unipolar')
            s2 = P.A^2*P.Ns/(4*g);
        else
            s2 = P.A^2*P.Ns/(2*g);
        end
        y = x + sqrt(s2)*randn(size(x));
    end
    [mqHat, ~, bitsHat] = decoder(y, P.enc, P.A, P.Ns, P.L, P.qType, P.mp, P.mu);
    mr = reconstruction_filter(mqHat, fs, 0:N-1);
    r.ms = ms;
    r.mq = mq;
    r.x = x;
    r.y = y;
    r.bits = bits;
    r.bitsHat = bitsHat;
    r.mr = mr;
end
