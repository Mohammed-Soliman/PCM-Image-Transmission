function [mq, idx, bits] = decoder(x, encType, A, Ns, L, qType, mp, mu)
    n = round(log2(L));
    nb = numel(x)/Ns;
    blocks = reshape(x, Ns, nb);
    switch lower(encType)
        case 'unipolar'
            bits = mean(blocks, 1) > A/2;
        case 'polar'
            bits = mean(blocks, 1) > 0;
        case 'manchester'
            h = Ns/2;
            bits = mean(blocks(1:h, :), 1) > mean(blocks(h+1:end, :), 1);
        otherwise
            error('Unknown signaling type.');
    end
    bits = double(bits);
    B = reshape(bits, n, []);
    idx = (2.^(n-1:-1:0))*B;
    delta = 2*mp/L;
    yq = -mp + delta/2 + idx*delta;
    if strcmpi(qType, 'mulaw') && mu > 0
        mq = (mp/mu)*sign(yq).*((1 + mu).^(abs(yq)/mp) - 1);
    else
        mq = yq;
    end
end
