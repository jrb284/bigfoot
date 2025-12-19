## Copyright (C) 2025 jrb284
##
## This program is free software: you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by
## the Free Software Foundation, either version 3 of the License, or
## (at your option) any later version.
##
## This program is distributed in the hope that it will be useful,
## but WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
## GNU General Public License for more details.
##
## You should have received a copy of the GNU General Public License
## along with this program.  If not, see <https://www.gnu.org/licenses/>.

## -*- texinfo -*-
## @deftypefn {} {@var{retval} =} drawFire (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: jrb284 <jrb284@BSS313-LAB21W>
## Created: 2025-11-19

function fireHandle = drawFire (fireSize,fireWidth,fireColor,fireX,fireY,fireTheta)

fire = getFire (fireSize);

T = getTranslate(fireX,fireY);
R = getRotate(fireTheta);

fire = T * R * fire

p1 = fire(:,1);
p2 = fire(:,2);
p3 = fire(:,3);
p4 = fire(:,4);

handle1 = drawLine (p1,p2,fireColor,fireWidth);
handle2 = drawLine (p2,p4,fireColor,fireWidth);
handle3 = drawLine (p3,p4,fireColor,fireWidth);
handle4 = drawLine (p3,p1,fireColor,fireWidth);

fireHandle = [handle1,handle2,handle3,handle4];
endfunction
