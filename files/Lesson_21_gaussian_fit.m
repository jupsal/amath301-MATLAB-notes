close all; clear; clc;

data = readtable('Spectroscopy.csv');

wavelength = data.Wavelength;
intensity = data.Intensity;

%% Task 1 - plot
fig = figure();
plot(wavelength, intensity, 'marker', 'o', 'linestyle', 'None', 'linewidth', 4)
xlabel("Wavelength (nm)")
ylabel("Intensity (normalized)")
title("H-alpha Spectral Line")
hold on 

%% Task 2 - discuss


%% Task 3 - create candidate function


%% Task 3 - find best fit model



%% Task 5 - create a function
