function v = psnr_value(a, b)
    mse = mean((a(:) - b(:)).^2);
    if mse == 0
        v = Inf;
    else
        v = 10*log10(255^2/mse);
    end
end
