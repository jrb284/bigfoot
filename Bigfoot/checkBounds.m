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
## @deftypefn {} {@var{retval} =} checkBounds (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: jrb284 <jrb284@BSS313-LAB21W>
## Created: 2025-10-22

function [x,y] = checkBounds (x,y,marginX,marginY,maxX,maxY)

if (x < marginX)
  x = marginX;
endif

if (x > maxX - marginX)
  x = maxX - marginX;
endif

if (y < marginY)
  y = marginY;
endif

if (y > maxY - marginY)
  y = maxY-marginY;
endif

endfunction
