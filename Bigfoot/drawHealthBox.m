## Copyright (C) 2025 thego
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
## @deftypefn {} {@var{retval} =} drawHealthBox (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: thego <thego@HZN-10793-S3>
## Created: 2025-12-19

function boxHandle = drawHealthBox (healthBoxX, healthBoxY,healthBoxWidth,healthBoxHeight,bigFootHealth)

  hold on;

  greenBoxX = [healthBoxX, healthBoxX+healthBoxWidth, healthBoxX+healthBoxWidth, healthBoxX];
  greenBoxY = [healthBoxY, healthBoxY, healthBoxY+healthBoxHeight, healthBoxY+healthBoxHeight];
  greenBoxHandle = fill(greenBoxX,greenBoxY,[0 1 0]);

  redBoxX = [healthBoxX, healthBoxX+healthBoxWidth*(100-bigFootHealth)/100,...
              healthBoxX+healthBoxWidth*(100-bigFootHealth)/100,healthBoxX];
  redBoxY = [healthBoxY, healthBoxY, healthBoxY+healthBoxHeight, healthBoxY+healthBoxHeight];
  redBoxHandle = fill(redBoxX,redBoxY,[1 0 0]);

  boxHandle = [greenBoxHandle,redBoxHandle];

  hold off;



endfunction
