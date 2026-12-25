function [x, bits, t] = encoder(idx, L, type, A, Ns, fs)
    n = log2(L);
    if abs(n - round(n)) > 0
        error('L must be a power of 2.');
    end
    n = round(n);
    if strcmpi(type, 'manchester') && mod(Ns, 2) ~= 0
        error('Ns must be even for Manchester signaling.');
    end
    B = zeros(numel(idx), n);
    for b = 1:n
        B(:, b) = bitget(idx(:), n - b + 1);
    end
    bits = reshape(B.', 1, []);
    switch lower(type)
        case 'unipolar'
            x = repelem(A*bits, Ns);
        case 'polar'
            x = repelem(A*(2*bits - 1), Ns);
        case 'manchester'
            h = Ns/2;
            first = A*(2*bits - 1);
            x = reshape([repmat(first, h, 1); repmat(-first, h, 1)], 1, []);
        otherwise
            error('Unknown signaling type.');
    end
    t = (0:numel(x)-1)/(fs*n*Ns);
end
