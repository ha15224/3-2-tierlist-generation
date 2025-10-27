% % % Example data
% % x = rand(100, 1);   % Generate random x data
% % y = rand(100, 1);   % Generate random y data
% % z = sin(pi * x) .* cos(pi * y);  % Generate some dependent variable z
% 
% % Degree of the polynomial (cubic regression)
% degree = 3;
% 
% % Create the design matrix for cubic regression
% % Poly terms up to degree 3: 1, x, y, x^2, xy, y^2, x^3, x^2y, xy^2, y^3
% X = [ones(size(x)), x, y, x.^2, x.*y, y.^2, x.^3, (x.^2).*y, x.*(y.^2), y.^3]; 
% 
% % Fit the model using least squares regression
% coefficients = X \ z;
% 
% % Generate new data for plotting the fitted surface
% [xGrid, yGrid] = meshgrid(linspace(70, 100, 100), linspace(130, 152, 100));
% XGrid = [ones(numel(xGrid), 1), xGrid(:), yGrid(:), xGrid(:).^2, xGrid(:).*yGrid(:), yGrid(:).^2, ...
%          xGrid(:).^3, (xGrid(:).^2).*yGrid(:), xGrid(:).*(yGrid(:).^2), yGrid(:).^3];
% 
% % Predict values of z using the fitted cubic polynomial model
% zGrid = XGrid * coefficients;
% 
% % Reshape the results back into a grid for plotting
% zGrid = reshape(zGrid, size(xGrid));
% 
% % Plot the original data and the fitted surface
% figure;
% scatter3(x, y, z, 'filled');  % Original data points
% hold on;
% mesh(xGrid, yGrid, zGrid);    % Fitted surface
% title('Cubic Polynomial Regression Fit');
% xlabel('fp');
% ylabel('accterm');
% zlabel('bucket/run');
% hold off;

% Example data
% x = rand(100, 1);   % Generate random x data
% y = rand(100, 1);   % Generate random y data
% z = sin(pi * x) .* cos(pi * y)+1;  % Generate some dependent variable z

% Degree of the polynomial (cubic regression)
degree = 3;

% Create the design matrix for cubic regression
% Poly terms up to degree 3: 1, x, y, x^2, xy, y^2, x^3, x^2y, xy^2, y^3
X = [ones(size(x)), x, y, x.^2, x.*y, y.^2, x.^3, (x.^2).*y, x.*(y.^2), y.^3]; 

% Fit the model using least squares regression
coefficients = X \ z;

% Generate new data for plotting the fitted surface (grid)
[xGrid, yGrid] = meshgrid(linspace(70, 100, 100), linspace(130, 152, 100));
XGrid = [ones(numel(xGrid), 1), xGrid(:), yGrid(:), xGrid(:).^2, xGrid(:).*yGrid(:), yGrid(:).^2, ...
         xGrid(:).^3, (xGrid(:).^2).*yGrid(:), xGrid(:).*(yGrid(:).^2), yGrid(:).^3];

% Predict values of z using the fitted cubic polynomial model
zGrid = XGrid * coefficients;

% Reshape the results back into a grid for plotting
zGrid = reshape(zGrid, size(xGrid));

% % Plot the height map using imagesc
% figure;
% imagesc(linspace(0, 1, 100), linspace(0, 1, 100), zGrid);
% colorbar;  % Show colorbar to represent height values
% title('Height Map of the Cubic Polynomial Regression');
% xlabel('x');
% ylabel('y');
% axis xy;  % Correct orientation of axis

% Plot the height map using contourf for a contour plot
figure;
contourf(linspace(70, 100, 100), linspace(130, 152, 100), zGrid, 20);  % 20 levels of contours
colorbar;  % Show colorbar to represent height values
title('Contour Plot of the Cubic Polynomial Regression');
xlabel('fp');
ylabel('accterm');

