clearvars
close all
clc

% =========================================================================
% Optimal control & Continuation procedure 
% S. Delprat - LAMIH UMR CNRS 8201
%
% State constrained accademic example
%
% Please cite
%    Arun Kumar Kantheti, Denis Berdjag, Sebastien Delprat, Aamir Kamran.
%    Eco-Driving of Metro Trains Considering Variable Efficiency of Propulsion System. 
%    IEEE Transactions on Control Systems Technology, 6, pp.25-30. 
%    ⟨10.1109/TCST.2025.3549274⟩. ⟨hal-04978646⟩

% =========================================================================

% Parameters
T=30;
D=1000; FwMin=-30000;FwMax=30000;M=600;vmax=40;
a=75;b=0.1;c=0.01;vinit=0;vfinal=0;

% Initial guess
t=linspace(0,T,1000);
solInit.x=t;
solInit.y=[t*0+D/M;
    interp1([0 T],[0 D],t);
    t*0-10;
    t*0-10];


% Considered parameters
fixedParams= xxxxxx
paramStart   xxxxx
paramEnd     xxxxx

% Scheduler
scheduler=logScheduler(paramStart,paramEnd,fixedParams=fixedParams);

% Problem
bvpOpt=bvpset('RelTol',1e-6,'AbsTol',1e-8,"Nmax",30000);
problem=bvp4or5c('bvp5c',@generateFodeFcn,@generateBCFcn,bvpOptions=bvpOpt);

% Continuation procedure 
cont=continuationProcedure(problem,scheduler,solInit,"plotFigFcn",@plotFigFcn,...
    "modifySolutionFcn",@modifySolutionFcn,"preIterPrintFcn",@preIterPrintFcn);
cont.run;
sol=cont.sol;

%================================================
% Functions
%================================================
% Optimal control
function [u,H]=optimalControl(t,Y,M,a,b,c,FwMin,FwMax,vmax,rho)

u=


% Hamiltonian
if nargout>1
    theta=v>vmax;
    H=
end
end

% System dynamics
function dYdt=dynamics(t,Y,M,a,b,c,FwMin,FwMax,vmax,rho)
v=Y(1,:);d=Y(2,:);p1=Y(3,:);p2=Y(4,:);

% Optimal control
u=optimalControl(t,Y,M,a,b,c,FwMin,FwMax,vmax,rho);

% System dynamics
constraintActive=v>vmax;
dvdt=
dddt=
dp1dt=
dp2dt=

dYdt=[dvdt;dddt;dp1dt;dp2dt];
end

% Boundary condition
function residual=BC(Yi,Yf,D,vinit,vfinal)
vi=Yi(1);di=Yi(2);p1i=Yi(3);p2i=Yi(4);        % Initial values
vf=Yf(1);df=Yf(2);p1f=Yf(3);p2f=Yf(4);      % Final values

% Algebraic equations
residual=
end

% ========================================================
% Continuation procedure
% ========================================================

function fode=generateFodeFcn(continuationParams,fixedParams)
% retrieve a handle to the ode function with the current parameters
% values
retrieveContinuationParameters({continuationParams,fixedParams});
fode=
end

function bcond=generateBCFcn(continuationParams,fixedParams)
% retrieve a handle to the boundary condition function with the
% current parameters values
retrieveContinuationParameters({continuationParams,fixedParams});
bcond=
end

function sol=modifySolutionFcn(sol,iterSuccess,continuationParams,fixedParams)
if iterSuccess
    retrieveContinuationParameters({continuationParams,fixedParams});
    % Add the control signal u to the solution
    [sol.u,sol.H]=optimalControl(sol.x,sol.y,M,a,b,c,FwMin,FwMax,vmax,rho);
end
end

function dataPlot=plotFigFcn(dataPlot,status,id,sol,continuationParams,fixedParams,str)
% Display sol
retrieveContinuationParameters({continuationParams,fixedParams});
 
% Densify mesh solution
if any(diff(sol.x)<0.1)
    x=0:0.1:T;
    y=deval(sol,x);
    sol.x=x;sol.y=y;
    [sol.u,sol.H]=optimalControl(sol.x,sol.y,M,a,b,c,FwMin,FwMax,vmax,rho);
end

hFig=id.figure;
id.setOnce(hFig,'visible','on'); % Undock the figure
 
% Pepare a tiledlayout
h=id.tiledlayout('flow');
 
 
% Add a title with lambda value & iteration
h.Title.String=str;
 
% Display solution as a function of time

id.nexttile(1);
id.plot(sol.x,sol.y(1,:))
id.hold('on');
id.plot([0 T],[0 0],'*')
id.plot([0 T],[0 0]+vmax,'r')

id.grid('on')
id.title('v(t)')
id.xlabel('Time(s)');

id.nexttile;
id.plot(sol.x,sol.y(2,:))
id.hold('on')
id.plot([0 T],[0 D],'*')
id.grid('on')
id.title('d(t)')
id.xlabel('Time(s)');

id.nexttile;
id.plot(sol.x,sol.y(3,:))
id.hold('on')
id.grid('on')
id.title('p_1(t)')
id.xlabel('Time(s)');

id.nexttile;
id.plot(sol.x,sol.y(4,:));
id.hold('on');
id.grid('on')
id.title('p_2(t)');
id.xlabel('Time(s)');

id.nexttile;
id.plot(sol.x,sol.u)
id.hold('on')
id.plot([0 T],[0 0]+FwMax,'r:')
id.plot([0 T],[0 0]+FwMin,'r:')
id.grid('on')
id.title('u(t)')
id.xlabel('Time(s)');

id.nexttile;
id.plot(sol.x,sol.H)
id.hold('on')
id.grid('on')
id.title('H(t)')
id.xlabel('Time(s)');

id.nexttile([1 2]);
plotHistory(dataPlot,id,"log");
id.grid('on');

drawnow;
end
function preIterPrintFcn(algorithmState, continuationParams, fixedParams)
% This function is called before any iteration
retrieveContinuationParameters({continuationParams,fixedParams});
fprintf('%s - %s\n',algorithmState.strIter,algorithmState.schedulerStateStr);
fprintf('    rho : %.2e - vmax : %.2e\n',rho,vmax);
end