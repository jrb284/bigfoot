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
## @deftypefn {} {@var{retval} =} getBigfoot (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: jrb284 <jrb284@BSS313-LAB21W>
## Created: 2025-10-01

function bigfoot = getBigFoot (bigFootSize)

bigfoot = zeros(3,6);

bigfoot(:,1) = [bigFootSize*2;bigFootSize;1];
bigfoot(:,2) = [bigFootSize*2;bigFootSize*2.5;1];
bigfoot(:,3) = [bigFootSize*1.8;bigFootSize*2.6;1];
bigfoot(:,4) = [bigFootSize*2.2;bigFootSize*2.6;1];
bigfoot(:,5) = [bigFootSize/2.5;bigFootSize/6.7;1];
bigfoot(:,6) = [bigFootSize*3.55;bigFootSize/6.7;1];

endfunction
