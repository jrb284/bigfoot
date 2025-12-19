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
## @deftypefn {} {@var{retval} =} drawPoly (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: jrb284 <jrb284@BSS313-LAB21W>
## Created: 2025-09-24

function handle = drawPoly (xCenter,yCenter,radius,lineWidth,lineColor,lineNum)

  dTheta = 360/lineNum;
  theta=[0:dTheta:360]*pi/180;

  x = xCenter + radius*cos(theta);
  y = yCenter + radius*sin(theta);

  handle = line(x,y);
  set(handle,"LineWidth",lineWidth);
  set(handle,"Color",lineColor);

endfunction
