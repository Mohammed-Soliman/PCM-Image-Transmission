function im = vector_to_image(p, rows, cols)
    im = uint8(reshape(p, cols, rows).');
end
