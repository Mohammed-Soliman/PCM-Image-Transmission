function den = denoise_image(net, noisy)
    resid = double(minibatchpredict(net, single(noisy)));
    den = min(max(noisy - resid, 0), 1);
end
