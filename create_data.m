data = readmatrix('data_import.xlsx');

fp = zeros(180,1);
accterm = zeros(180,1);
bucket = zeros(180,1);

k = 0;
for i = 1:6
    for j=1:30
        k = k+1;
        fp(k) = 70+j;
        if i == 1
            accterm(k) = 131;
        elseif i == 2
            accterm(k) = 134;
        elseif i == 3
            accterm(k) = 139;
        elseif i == 4
            accterm(k) = 144;
        elseif i == 5
            accterm(k) = 148;
        elseif i == 6
            accterm(k) = 151;
        end
        bucket(k) = data(i,j);
    end
end

x = fp;
y = accterm;
z = bucket;