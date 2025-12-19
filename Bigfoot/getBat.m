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
## @deftypefn {} {@var{retval} =} getBat (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: jrb284 <jrb284@BSS313-LAB21W>
## Created: 2025-09-03

function bat = getBat (batSize,batPose,batColor,batWidth,
                       batDeltaX,batDeltaY,batTheta)

bat = zeros(3,10);

if(batPose == 0)

bat(:,1)=[0;0;1];
bat(:,2)=[batSize/4;5;1];
bat(:,3)=[batSize/4;-5;1];
bat(:,4)=[-batSize/4;0;1];

bat(:,5)=[batSize/4;batSize/4;1];
bat(:,6)=[0;batSize/2;1];
bat(:,7)=[batSize/10;batSize/5;1];

bat(:,8)=[batSize/4;-batSize/4;1];
bat(:,9)=[0;-batSize/2;1];
bat(:,10)=[batSize/10;-batSize/5;1];

endif

if(batPose == 1)

bat(:,1)=[0;0;1];
bat(:,2)=[batSize/4;5;1];
bat(:,3)=[batSize/4;-5;1];
bat(:,4)=[-batSize/4;0;1];

bat(:,5)=[-batSize/20;batSize/4;1];
bat(:,6)=[-batSize/3.3;batSize/2.5;1];
bat(:,7)=[-batSize/6.7;batSize/4;1];

bat(:,8)=[-batSize/20;-batSize/4;1];
bat(:,9)=[-batSize/3.3;-batSize/2.5;1];
bat(:,10)=[-batSize/6.7;-batSize/4;1];

endif

endfunction
