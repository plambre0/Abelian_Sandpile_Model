clc;
clear all;
close all;

drop_x = 150;
drop_y = 150;
matrix = zeros(300, 300);

figure('Name', 'Sandpile Model', 'NumberTitle', 'off');
h = imagesc(matrix);
colormap('gray');
colorbar;
title('Abelian Sandpile');
xlabel('');
ylabel('');

caxis([0, 3]);

function matrix = cascade(matrix, cur_x, cur_y)
    matrix(cur_x, cur_y) = 0;

    if cur_x - 1 > 0
        matrix(cur_x - 1, cur_y) = matrix(cur_x - 1, cur_y) + 1;
        if matrix(cur_x - 1, cur_y) == 4
            matrix = cascade(matrix, cur_x - 1, cur_y);
        end
    end

    if cur_x + 1 <= size(matrix, 1)
        matrix(cur_x + 1, cur_y) = matrix(cur_x + 1, cur_y) + 1;
        if matrix(cur_x + 1, cur_y) == 4
            matrix = cascade(matrix, cur_x + 1, cur_y);
        end
    end

    if cur_y - 1 > 0
        matrix(cur_x, cur_y - 1) = matrix(cur_x, cur_y - 1) + 1;
        if matrix(cur_x, cur_y - 1) == 4
            matrix = cascade(matrix, cur_x, cur_y - 1);
        end
    end

    if cur_y + 1 <= size(matrix, 2)
        matrix(cur_x, cur_y + 1) = matrix(cur_x, cur_y + 1) + 1;
        if matrix(cur_x, cur_y + 1) == 4
            matrix = cascade(matrix, cur_x, cur_y + 1);
        end
    end
end

for x = 1:3000000
    matrix(drop_x, drop_y) = matrix(drop_x, drop_y) + 1;
    if matrix(drop_x, drop_y) == 4
        matrix = cascade(matrix, drop_x, drop_y);
    end
    set(h, 'CData', matrix);
    drawnow;
    pause(0.01);
end

