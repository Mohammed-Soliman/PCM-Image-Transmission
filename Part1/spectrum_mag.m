function [f, X] = spectrum_mag(x, fsim)
    N = numel(x);
    X = abs(fftshift(fft(x)))/N;
    f = (-floor(N/2):ceil(N/2)-1)*fsim/N;
end
