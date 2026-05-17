% Signal Generator and Modifier

disp('Welcome to Signal Generator System!')

% Input: Sampling frequency and time range
samplingFreq = input('Enter the sampling frequency (Hz): '); % Sampling frequency
startTime = input('Enter the start time (s): '); % Start time
endTime = input('Enter the end time (s): '); % End time

% Generate the time vector
timeVector = linspace(startTime, endTime, (endTime - startTime) * samplingFreq);

% Input: Number of break points
numBreakPoints = input('Enter the number of break points: ');

% Collect break points
breakPoints = [startTime, zeros(1, numBreakPoints), endTime]; % Initialize break points
for i = 1:numBreakPoints
    breakPoints(i + 1) = input(sprintf('Enter break point number %d: ', i));
end

% Initialize the signal
signal = [];
signalLength = 0; % Variable to track the total length of the signal

% Generate each segment based on user input
for i = 1:(numBreakPoints + 1) 
    % Select signal type with validation
    signalType = input(sprintf(['\n1-DC Signal\n2-Ramp Signal\n3-General Order Polynomial\n4-Exponential Signal\n5-Sinusoidal Signal\nEnter choice: ']));
    
    % Validate the signal type
    if ~ismember(signalType, 1:5)
        disp('Invalid signal type. Please enter a valid choice.');
        continue;
    end
    
    % Create the segment time vector
    segmentTime = linspace(breakPoints(i), breakPoints(i + 1), samplingFreq * (breakPoints(i + 1) - breakPoints(i)));
    
    % Generate the selected signal type
    switch signalType
        case 1 % DC Signal
            amplitude = input('Enter the required amplitude: ');
            segmentSignal = amplitude .* ones(1, length(segmentTime));
        case 2 % Ramp Signal
            slope = input('Enter the required slope: ');
            intercept = input('Enter the required intercept: ');
            segmentSignal = slope * (segmentTime - breakPoints(i)) + intercept;
        case 3 % General Order Polynomial
            maxPower = input('Enter the highest power of the polynomial: ');
            while maxPower < 0
                disp('Invalid input. Power must be non-negative.');
                maxPower = input('Enter the highest power of the polynomial: ');
            end
            coefficients = zeros(1, maxPower + 1); 
            for j = maxPower:-1:0
                coefficients(maxPower - j + 1) = input(sprintf('Enter the coefficient of x^%d: ', j));
            end
            segmentSignal = polyval(coefficients, (segmentTime - breakPoints(i)));
        case 4 % Exponential Signal
            amplitude = input('Enter the amplitude: ');
            exponent = input('Enter the exponent: ');
            segmentSignal = amplitude .* exp(exponent .* (segmentTime - breakPoints(i)));
        case 5 % Sinusoidal Signal
            amplitude = input('Enter the amplitude: ');
            frequency = input('Enter the frequency (Hz): ');
            phaseDegrees = input('Enter the phase (degrees): ');
            phaseRadians = deg2rad(phaseDegrees); % Convert degrees to radians
            segmentSignal = amplitude .* sin(2 * pi * frequency .* (segmentTime - breakPoints(i)) + phaseRadians);
        otherwise
            disp('Invalid signal type. Skipping segment.');
            segmentSignal = zeros(1, length(segmentTime));
    end

    % Concatenate the segment signal
    signal = [signal, segmentSignal];
    signalLength = signalLength + length(segmentSignal); % Update signal length
end

% Check if the lengths match
if length(timeVector) ~= signalLength
    error('Time vector length does not match the signal length. Please check the break points and signal segments.');
end

% Plot the generated signal
figure;
plot(timeVector, signal);
title('Generated Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

% Ask if user wants to perform operations on the signal
modifyChoice = input('\nWould you like to perform any operations on the signal?\n1-Yes\n2-No\nEnter your choice: ');

if modifyChoice == 1
    % Select operation
    operation = input(sprintf(['1-Amplitude Scaling\n2-Time Reversal\n3-Time Shift\n4-Expand the Signal\n5-Compress the Signal\n6-None\nEnter choice: ']));
    
    % Perform the selected operation
    figure;
    switch operation
        case 1 % Amplitude Scaling
            scaleFactor = input('Enter the amplitude scaling factor: ');
            plot(timeVector, scaleFactor * signal);
            title('Modified Signal (Amplitude Scaled)');
        case 2 % Time Reversal
            plot(-timeVector, signal);
            title('Modified Signal (Time Reversed)');
        case 3 % Time Shift
            timeShift = input('Enter the time shift (s): ');
            plot(timeVector + timeShift, signal);
            title('Modified Signal (Time Shifted)');
        case 4 % Expand the Signal
            expandFactor = input('Enter the expansion factor (>1 to stretch): ');
            plot(expandFactor * timeVector, signal);
            title('Modified Signal (Expanded)');
        case 5 % Compress the Signal
            compressFactor = input('Enter the compression factor (>1 to compress): ');
            plot(timeVector / compressFactor, signal);
            title('Modified Signal (Compressed)');
        case 6 % No Operation
            plot(timeVector, signal);
            title('Generated Signal');
        otherwise
            disp('Invalid operation. Displaying the original signal.');
            plot(timeVector, signal);
            title('Generated Signal');
    end
    xlabel('Time (s)');
    ylabel('Amplitude');
    grid on;
end
