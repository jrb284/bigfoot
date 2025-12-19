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
## @deftypefn {} {@var{retval} =} drawDragon (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: jrb284 <jrb284@BSS313-LAB21W>
## Created: 2025-10-29

function dragonHandle = drawDragon (dragonSize,dragonColor,dragonWidth)


pt1 = [dragonSize/4;dragonSize/4;1];
pt2 = [0;dragonSize;1];
pt3 = [dragonSize/10;dragonSize/5;1];

pt4 = [dragonSize/4;-dragonSize/4;1];
pt5 = [0;-dragonSize;1];
pt6 = [dragonSize/10;-dragonSize/5;1];

pt7 = [0;0;1];

handle1 = drawLine(pt7,pt1,dragonColor,dragonWidth);
handle2 = drawLine(pt1,pt2,dragonColor,dragonWidth);
handle3 = drawLine(pt2,pt3,dragonColor,dragonWidth);
handle4 = drawLine(pt3,pt7,dragonColor,dragonWidth);
handle5 = drawLine(pt7,pt4,dragonColor,dragonWidth);
handle6 = drawLine(pt4,pt5,dragonColor,dragonWidth);
handle7 = drawLine(pt5,pt6,dragonColor,dragonWidth);
handle8 = drawLine(pt6,pt7,dragonColor,dragonWidth);
endfunction
