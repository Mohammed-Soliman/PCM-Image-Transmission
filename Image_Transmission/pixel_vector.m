function p = pixel_vector(mr, P)
    p = round((mr + P.mp)/(2*P.mp)*255);
    p = max(min(p, 255), 0);
end
