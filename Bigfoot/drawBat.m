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
## @deftypefn {} {@var{retval} =} drawBat (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: jrb284 <jrb284@BSS313-LAB21W>
## Created: 2025-09-03

function batHandle = drawBat(batSize,batPose,batColor,batWidth, ...
                             batDeltaX,batDeltaY,batTheta)

bat = getBat (batSize,batPose,batColor,batWidth, ...
              batDeltaX,batDeltaY,batTheta);

R = getRotate(batTheta);
T = getTranslate(batDeltaX,batDeltaY);

bat = R*bat;
bat = T*bat;

batColor = [1,0,1];
batWidth = 5;

pt1 = bat(:,1);
pt2 = bat(:,2);
pt3 = bat(:,3);
pt4 = bat(:,4);
pt5 = bat(:,5);
pt6 = bat(:,6);
pt7 = bat(:,7);
pt8 = bat(:,8);
pt9 = bat(:,9);
pt10 = bat(:,10);

handle1 = drawLine (pt2,pt3,batColor,batWidth);
handle2 = drawLine (pt3,pt4,batColor,batWidth);
handle3 = drawLine (pt4,pt2,batColor,batWidth);
handle4 = drawLine (pt1,pt5,batColor,batWidth);
handle5 = drawLine (pt5,pt6,batColor,batWidth);
handle6 = drawLine (pt6,pt7,batColor,batWidth);
handle7 = drawLine (pt7,pt1,batColor,batWidth);
handle8 = drawLine (pt1,pt8,batColor,batWidth);
handle9 = drawLine (pt8,pt9,batColor,batWidth);
handle10 = drawLine (pt9,pt10,batColor,batWidth);
handle11 = drawLine (pt10,pt1,batColor,batWidth);
batHandle = [handle1,handle2,handle3,handle4,handle5,handle6,handle7,handle8,handle9,handle10,handle11];
endfunction

