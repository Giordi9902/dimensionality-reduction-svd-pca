clear all, close all, clc

% obs: un campione per riga, 4000 intensita' dello spettro di massa
% grp: etichetta di ogni campione ('Cancer' oppure 'Normal')
load ovariancancer.mat;
X = double(obs);
n = size(X,1);

% La PCA lavora sui dati centrati: a ogni colonna si sottrae la sua media.
% Senza questo passaggio la prima componente punterebbe verso la media
B = X - ones(n,1)*mean(X,1);

[U,S,V] = svd(B,'econ');

% Dopo la centratura il rango e' al massimo n-1: l'ultimo valore singolare
% e' nullo, a meno degli arrotondamenti
sigma = diag(S);
sigma = sigma(1:n-1);

% La varianza lungo la componente i e' sigma(i)^2/(n-1): la quota spiegata
% si calcola quindi con i quadrati dei valori singolari
quota = cumsum(sigma.^2)/sum(sigma.^2);

fprintf('Varianza spiegata dalle prime 3 componenti: %.1f%%\n',100*quota(3));
for soglia = [.90 .95 .99]
    fprintf('Componenti per il %d%% della varianza: %d\n', ...
        round(100*soglia), find(quota>=soglia,1));
end

figure
subplot(1,2,1)
semilogy(sigma,'k-o','LineWidth',1.5)
title('Valori singolari'), xlabel('Componente'), ylabel('\sigma_i')
set(gca,'FontSize',12), axis tight, grid on
subplot(1,2,2)
plot(quota,'k-o','LineWidth',1.5)
title('Varianza spiegata cumulativa')
xlabel('Numero di componenti'), ylabel('Quota')
set(gca,'FontSize',12), axis tight, grid on
set(gcf,'Position',[100 100 3*300 3*125])

% Coordinate dei campioni rispetto alle prime tre componenti principali
Z = B*V(:,1:3);
cancer = strcmp(grp,'Cancer');

figure, hold on
plot3(Z(cancer,1),Z(cancer,2),Z(cancer,3),'rx','LineWidth',2)
plot3(Z(~cancer,1),Z(~cancer,2),Z(~cancer,3),'bo','LineWidth',2)
xlabel('PC1'), ylabel('PC2'), zlabel('PC3')
legend('Cancer','Normal')
view(85,25), grid on, set(gca,'FontSize',12)
