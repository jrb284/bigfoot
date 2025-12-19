
function bats

global cmd;
cmd = 'null';
fps = 2;
dt = 1/fps;
frame = 0;
g = 9.8;
conversionFactor = 50;

maxX = 1550;
maxY = 1024;

bigFootLevel = 'f';

bigFootSize = 50;
bigFootColor = [1 0.3 0.1];
bigFootWidth = 5;
bigFootX = 500;
bigFootY = 900;
bigFootTheta = pi;
bigFootJump = 225;
bigFootMove = 50;
bigFootOnGround = 1;
bigFootFalling = 0;
bigFootFallingVelocity = 0;
bigFootCanClimb = 0;
bigFootCanLeap = 0;
bigFootLeap = 300;
bigFootHealth = 100;

batSize = 100;
batColor = [1,0,1];
batWidth = 5;

batX = 500;
batY = 350;
batTheta = pi/6;
batSpeed = 50;
batAngularSpeed = pi/2;

climbingHeightMinY = 0;
climbingRouteRadius = 30;
climbingRoutes = 3;
climbingRoute(1) = 140;
climbingRoute(2) = 467;
climbingRoute(3) = 1286;

dragonX = 750;
dragonY = 300;
dragonDistance = 0;

fireBoxX = 760;
fireBoxY = 600;
fireBoxWidth = 1000;
fireBoxHeight = 200;
fireDamage = 15;

fireX = dragonX;
fireY = dragonY;
fireTheta = pi/2;
fireInCave = 0;
fireWidth = 5;
fireColor = [1 0 0];
fireSize = 100;
fireSpeed = 100;
fireMove = fireSpeed*dt;

healthBoxX = 100;
healthBoxY = 150;
healthBoxWidth = 100;
healthBoxHeight = 25;

marginX = 230;
marginY = 200;

groundLevel = 0.8 * maxY;

[imageWidth,imageHeight] = drawBackground ("spookyForest.png");

[forestSignal, forestSampleRate] = audioread("spooky_forest_bat.wav");
forestSound = audioplayer(forestSignal,forestSampleRate);

[winSignal, winSampleRate] = audioread("medieval_fanfare.wav");
winSound = audioplayer(winSignal,winSampleRate);

[dragonSignal, dragonSampleRate] = audioread("dragon_roar.wav");
dragonSound = audioplayer(dragonSignal,dragonSampleRate);

[caveSignal, caveSampleRate] = audioread("dripping_water.wav");
caveSound = audioplayer(caveSignal,caveSampleRate);

[loseSignal, loseSampleRate] = audioread("bacon_sizzle.wav");
loseSound = audioplayer(loseSignal,loseSampleRate);

  while (cmd != 'k')

    boxHandle = drawHealthBox (healthBoxX, healthBoxY,healthBoxWidth,healthBoxHeight,bigFootHealth);

    if (!isplaying(forestSound) && bigFootLevel == 'f')
      stop(forestSound);
      play(forestSound);
    endif

    if (!isplaying(caveSound) && bigFootLevel == 'c')
      stop(caveSound);
      play(caveSound);
    endif

    frame = frame + 1;

    d = getDistance(batX,batY,bigFootX,bigFootY);



    if (bigFootLevel == 'c')
      if (fireInCave == 0 & abs(bigFootX - fireBoxX) < fireBoxWidth/2 && abs(bigFootY - fireBoxY) > fireBoxHeight)
        fireInCave = 1;
        fireX = dragonX;
        fireY = dragonY;
        dragonDistance = getDistance(bigFootX,bigFootY,dragonX,dragonY);
        fireTheta = acos((bigFootX - dragonX) / dragonDistance);
        play(dragonSound);
      endif

      if (fireInCave)
        fireX = fireX + cos(fireTheta)*fireMove;
        fireY = fireY + sin(fireTheta)*fireMove;
        fireHandle = drawFire (fireSize,fireWidth,fireColor,fireX,fireY,fireTheta);
        if (!isplaying(dragonSound))
          play(dragonSound);
        endif
      endif

      if (fireInCave && (fireY > maxY - 1.5*fireSize || fireX < 1.5*fireSize || fireX > maxX - 1.5*fireSize))
        fireInCave = 0;
        stop(dragonSound);
        delete(fireHandle);
      endif
    endif

    dFire = getDistance(bigFootX,bigFootY,fireX,fireY);

    if (dFire <= bigFootSize*1.5)
      bigFootHealth = bigFootHealth - fireDamage;
    endif

    if (bigFootHealth <= 0)
       stop(caveSound);
      play(loseSound);
      text(maxX/2,maxY/2,"Game Over",'FontSize',50,'color',[1 0 0]);
      pause(6);
      cmd = 'k';
    endif

    if (d <= batSize*2 && bigFootLevel == 'f')
      [imageWidth,imageHeight] = drawBackground ("cave.png");
      bigFootLevel = 'c';
      bigFootX = 500;
      bigFootY = 900;
      bigFootTheta = pi;
      bigFootFalling = 0;
      bigFootFallingVelocity = 0;
      batX = 950;
      batY = 300;
      batTheta = pi/6;
      d = getDistance(batX,batY,bigFootX,bigFootY);
      stop(forestSound);
      climbingHeightMinY = maxY/2;
      climbingROuteRadius = 30;
      climbingRoutes = 2;
      climbingRoute(1) = 241;
      climbingRoute(2) = 1386;
    endif


    if (bigFootY > groundLevel)
      bigFootOnGround = 1;
    else
      bigFootOnGround = 0;
    endif

    if (bigFootOnGround)
      bigFootFalling = 0;
      bigFootFallingVelocity = 0;
      bigFootCanClimb = 0;
    endif

    if (bigFootCanClimb && !bigFootOnGround)
      bigFootCanLeap = 1;
    endif

    if (bigFootFalling)
      bigFootY = 0.5 * g * dt^2 * conversionFactor + ...
                  bigFootFallingVelocity * dt * conversionFactor + ...
                  bigFootY;
      bigFootFallingVelocity = g * dt + bigFootFallingVelocity;
    endif

    for route = 1:climbingRoutes
      if (abs (climbingRoute(route) - bigFootX) < climbingRouteRadius)
        bigFootCanClimb = 1
        break;
      endif
    endfor


    if (cmd == 'a' || cmd == 'd' || cmd == 'q' || cmd == 'w' || cmd == 's')

      if (cmd == 'd' && bigFootOnGround)
        bigFootX = bigFootX + bigFootMove;
      elseif (cmd == 'a' && bigFootOnGround)
        bigFootX = bigFootX - bigFootMove;
      elseif (cmd == 'q' && bigFootOnGround)
        bigFootFalling = 1;
        bigFootY = bigFootY - bigFootJump;
      elseif (cmd == 'w' && bigFootCanClimb && bigFootY > climbingHeightMinY)
        bigFootOnGround = 0;
        bigFootY = bigFootY - bigFootMove;
      elseif (cmd == 's' && bigFootCanLeap && bigFootCanClimb)
        bigFootFalling = 1;
        if (batX < bigFootX)
          bigFootX = bigFootX - bigFootLeap;
        else
          bigFootX = bigFootX + bigFootLeap;
        endif
      endif

      cmd = 'null';

    endif

    if (d <= batSize*2 && bigFootLevel == 'c')
      stop(caveSound);
      play(winSound);
      text(maxX/2,maxY/2,"You Won!!!",'FontSize',50,'color',[1 0 0]);
      pause(6);
      cmd = 'k';
    endif

    [bigFootX,bigFootY] = checkBounds (bigFootX,bigFootY,marginX,marginY,maxX,maxY);
    bigFootHandle = drawBigFoot(bigFootX,bigFootY,bigFootTheta, ...
                                bigFootSize,bigFootColor,bigFootWidth);

    batMove = batSpeed*dt;
    batTheta = batTheta + rand*batAngularSpeed*dt;
    batX = batX + batMove*cos(batTheta);
    batY = batY + batMove*sin(batTheta);
    batPose = mod(frame,2);
    [batX,batY] = checkBounds (batX,batY,marginX,marginY,maxX,maxY);

    batHandle = drawBat(batSize,batPose,batColor,batWidth, ...
                batX,batY,batTheta);

    pause(dt);
    delete(batHandle);
    delete(bigFootHandle);
    if (fireInCave)
      delete(fireHandle);
    endif
  endwhile

  close all

endfunction
