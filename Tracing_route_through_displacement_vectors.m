clear; clc;

% 1. Define all city coordinates in Decimal Degrees [Longitude (X), Latitude (Y)]
% West is negative (-), East is positive (+)
cities.Austin    = [ -(97 + 45/60),  (30 + 15/60) ];
cities.London    = [ -(00 + 08/60),  (51 + 30/60) ];
cities.Pisa      = [  (10 + 21/60),  (43 + 43/60) ];
cities.Valencia  = [  (00 + 23/60),  (39 + 28/60) ];
cities.Zurich    = [  (08 + 33/60),  (47 + 22/60) ];
cities.Brussels  = [  (04 + 21/60),  (50 + 51/60) ];
cities.Darmstadt = [  (08 + 39/60),  (49 + 52/60) ];
cities.Krakow    = [  (19 + 56/60),  (50 + 04/60) ];

% 2. Define the 8 legs of the trip as decimal displacement vectors [dX; dY]
% Formula: Degrees + (Minutes / 60)
legs = [
    [ (102 + 06/60);  (20 + 36/60) ],   % Leg 1
    [ (04  + 18/60); -(00 + 59/60) ],   % Leg 2
    [-(00  + 06/60); -(02 + 30/60) ],   % Leg 3
    [ (01  + 48/60); -(03 + 39/60) ],   % Leg 4
    [ (09  + 35/60);  (06 + 21/60) ],   % Leg 5
    [-(20  + 04/60);  (01 + 26/60) ],   % Leg 6
    [ (00  + 31/60); -(12 + 02/60) ],   % Leg 7
    [-(98  + 08/60); -(09 + 13/60) ]    % Leg 8
];

% 3. Trace the journey starting from Austin
current_location = cities.Austin;
city_names = fieldnames(cities);

fprintf('--- TRACING THE JOURNEY ---\n');
fprintf('Start: Austin, TX\n');

for i = 1:size(legs, 2)
    % Move to next location by adding the displacement vector
    current_location = current_location + legs(:, i)';

    % Match current decimal coordinates to the closest city name
    matched_city = 'Unknown';
    min_dist = inf;
    for c = 1:numel(city_names)
        dist = norm(current_location - cities.(city_names{c}));
        if dist < min_dist
            min_dist = dist;
            matched_city = city_names{c};
        end
    end

    fprintf('Leg %d -> Arrived at: %s\n', i, matched_city);
end

