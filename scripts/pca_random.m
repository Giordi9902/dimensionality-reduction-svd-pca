clear all, close all, clc

% Seme fisso, per ottenere sempre la stessa nuvola
rng(1);

% Centro dei dati (media)
xC = [2; 1];
% Deviazioni standard lungo gli assi principali
sig = [2; .5];

% Rotazione della nuvola di pi/3
theta = pi/3;
% Costruzione della matrice di rotazione
R = [cos(theta) -sin(theta);
     sin(theta)  cos(theta)];

% Creazione di 10000 punti (uno per colonna)
nPoints = 10000;
X = R * diag(sig) * randn(2,nPoints) + xC * ones(1,nPoints);

% Plot della nuvola di dati
figure
subplot(1,2,1)
plot(X(1,:),X(2,:),'k.','MarkerSize',3)
hold on, box on, grid on
axis([-6 8 -6 8]), axis square
title('Nuvola di punti'), xlabel('x'), ylabel('y')

% Calcolo della media
Xavg = mean(X,2);
% Dati centrati: alla nuvola si sottrae la media
B = X - Xavg*ones(1,nPoints);
% PCA tramite SVD. Dividendo per sqrt(n-1) i valori singolari sono le
% deviazioni standard campionarie lungo le componenti principali
[U,S,V] = svd(B/sqrt(nPoints-1),'econ');

% Confronto con i parametri usati per generare la nuvola.
% Ogni colonna di U e' determinata a meno del segno
fprintf('Deviazioni standard:   vere %.3f %.3f   stimate %.3f %.3f\n', ...
    sig, diag(S));
disp('Matrice di rotazione R:'), disp(R)
disp('Matrice U:'), disp(U)

subplot(1,2,2)
% Plot dei dati per evidenziare la PCA
plot(X(1,:),X(2,:),'k.','MarkerSize',3)
hold on, box on, grid on
axis([-6 8 -6 8]), axis square
title('Componenti principali'), xlabel('x'), ylabel('y')

% Ellissi a 1, 2 e 3 deviazioni standard dal centro. Nel piano contengono
% circa il 39%, l'86% e il 99% dei punti, non il 68-95-99.7% del caso
% unidimensionale
distanza = sqrt(sum((S\(U'*B)).^2,1));
angoli = (0:.01:1)*2*pi;
Xstd = U*S*[cos(angoli); sin(angoli)];
for k = 1:3
    plot(Xavg(1)+k*Xstd(1,:),Xavg(2)+k*Xstd(2,:),'r-','LineWidth',1.5)
    fprintf('Punti entro %d deviazioni standard: %.1f%% (attesi %.1f%%)\n', ...
        k, 100*mean(distanza<=k), 100*(1-exp(-k^2/2)));
end

% Plot delle componenti principali
plot([Xavg(1) Xavg(1)+U(1,1)*S(1,1)], ...
    [Xavg(2) Xavg(2)+U(2,1)*S(1,1)],'c-','LineWidth',2.5)
plot([Xavg(1) Xavg(1)+U(1,2)*S(2,2)], ...
    [Xavg(2) Xavg(2)+U(2,2)*S(2,2)],'c-','LineWidth',2.5)

set(gcf,'Position',[100 100 3*300 3*150])
