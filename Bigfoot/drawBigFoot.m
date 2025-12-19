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
## @deftypefn {} {@var{retval} =} drawBigFoot (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: jrb284 <jrb284@BSS313-LAB21W>
## Created: 2025-09-24

function bigFootHandle = drawBigFoot (bigFootX,bigFootY,bigFootTheta, ...
                                      bigFootSize,bigFootColor,bigFootWidth)

bigfoot = getBigFoot(bigFootSize);

T = getTranslate(bigFootX,bigFootY);
R = getRotate(bigFootTheta);

bigfoot = T * R * bigfoot;

p1 = bigfoot(:,1);
p2 = bigfoot(:,2);
p3 = bigfoot(:,3);
p4 = bigfoot(:,4);
p5 = bigfoot(:,5);
p6 = bigfoot(:,6);

handle1 = drawPoly(p1(1),p1(2),bigFootSize,bigFootWidth,bigFootColor,30);
handle2 = drawPoly(p2(1),p2(2),bigFootSize/2,bigFootWidth,bigFootColor,30);
handle3 = drawPoly(p3(1),p3(2),bigFootSize/10,bigFootWidth,bigFootColor,30);
handle4 = drawPoly(p4(1),p4(2),bigFootSize/10,bigFootWidth,bigFootColor,30);
handle5 = drawPoly(p5(1),p5(2),bigFootSize,bigFootWidth,bigFootColor,4);
handle6 = drawPoly(p6(1),p6(2),bigFootSize,bigFootWidth,bigFootColor,4);

bigFootHandle = [handle1,handle2,handle3,handle4,handle5,handle6];
endfunction
