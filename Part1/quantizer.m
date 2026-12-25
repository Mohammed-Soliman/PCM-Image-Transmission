function [mq, idx, levels] = quantizer(ms, type, L, mp, mu)
    delta = 2*mp/L;
    ms = max(min(ms, mp), -mp);
    useMu = strcmpi(type, 'mulaw') && mu > 0;
    if useMu
        y = mp*sign(ms).*log(1 + mu*abs(ms)/mp)/log(1 + mu);
    else
        y = ms;
    end
    idx = floor((y + mp)/delta);
    idx = max(min(idx, L-1), 0);
    yq = -mp + delta/2 + idx*delta;
    lv = -mp + delta/2 + (0:L-1)*delta;
    if useMu
        mq = (mp/mu)*sign(yq).*((1 + mu).^(abs(yq)/mp) - 1);
        levels = (mp/mu)*sign(lv).*((1 + mu).^(abs(lv)/mp) - 1);
    else
        mq = yq;
        levels = lv;
    end
end
