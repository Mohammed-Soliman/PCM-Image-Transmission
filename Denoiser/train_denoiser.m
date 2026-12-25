function net = train_denoiser(imgFolder, testName, P, trainEbN0, repsPerLevel, numEpochs)
    P.noiseOn = true;
    files = dir(fullfile(imgFolder, '*.png'));
    names = {files.name};
    trainNames = names(~strcmp(names, testName));
    first = imread(fullfile(imgFolder, trainNames{1}));
    [rows, cols] = size(first);
    nTrain = numel(trainNames)*numel(trainEbN0)*repsPerLevel;
    X = zeros(rows, cols, 1, nTrain, 'single');
    T = zeros(rows, cols, 1, nTrain, 'single');
    n = 0;
    for a = 1:numel(trainNames)
        img = imread(fullfile(imgFolder, trainNames{a}));
        srcPix = double(img.');
        srcPix = srcPix(:).';
        mVec = (srcPix/255*2 - 1)*P.mp;
        for dB = trainEbN0
            P.EbN0dB = dB;
            for r = 1:repsPerLevel
                S = pcm_image_link(mVec, P);
                noisy = double(vector_to_image(pixel_vector(S.mr, P), rows, cols))/255;
                n = n + 1;
                X(:, :, 1, n) = noisy;
                T(:, :, 1, n) = noisy - double(img)/255;
            end
        end
    end
    layers = [
        imageInputLayer([rows cols 1], 'Normalization', 'none')
        convolution2dLayer(3, 32, 'Padding', 'same')
        reluLayer
        convolution2dLayer(3, 32, 'Padding', 'same')
        batchNormalizationLayer
        reluLayer
        convolution2dLayer(3, 32, 'Padding', 'same')
        batchNormalizationLayer
        reluLayer
        convolution2dLayer(3, 1, 'Padding', 'same')];
    options = trainingOptions('adam', ...
        'MaxEpochs', numEpochs, ...
        'MiniBatchSize', 16, ...
        'InitialLearnRate', 1e-3, ...
        'Shuffle', 'every-epoch', ...
        'Plots', 'training-progress', ...
        'Verbose', false);
    net = trainnet(X, T, layers, 'mse', options);
end
