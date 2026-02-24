clearvars
close all
clc

% =========================================================================
% Optimal control & Continuation procedure 
% S. Delprat - LAMIH UMR CNRS 8201
%
% Accademic example with singular arc
%
% Please cite
%    Arun Kumar Kantheti, Denis Berdjag, Sebastien Delprat, Aamir Kamran.
%    Eco-Driving of Metro Trains Considering Variable Efficiency of Propulsion System. 
%    IEEE Transactions on Control Systems Technology, 6, pp.25-30. 
%    ⟨10.1109/TCST.2025.3549274⟩. ⟨hal-04978646⟩
%
% =========================================================================

% Parameters
T=30;
D=500; FwMin=-6000;FwMax=6000;M=1300;
a=130;b=0;c=1.2;vinit=0;vfinal=0;
c0=(FwMax+FwMin)/2;c1=(FwMax-FwMin)/2;

% Initial guess
t=linspace(0,T,1000);
solInit.x=t;
solInit.y=[t*0+D/M;
    interp1([0 T],[0 D],t);
    t*0-10;
    t*0-10];


fixedParams=createStructureFromVariable(T,D,M,a,b,c,c0,c1,FwMin,FwMax,vinit,vfinal);
paramStart.epsilon=1e6;paramEnd.epsilon=1e-6;

% Scheduler
scheduler=logScheduler(paramStart,paramEnd,fixedParams=fixedParams, ...
     initialDelta=0.9,beta=1.01,deltaMin=1e-7,lambdaMin=1e-15);

% Make the solver tolerence continuation parameter
bvpOpt=bvpset('RelTol',1e-6,'AbsTol',1e-8,"Nmax",60000);
problem=bvp4or5c("bvp5c",@generateFodeFcn,@generateBCFcn, bvpOptions=bvpOpt);

% Continuation procedure 
cont=continuationProcedure(problem,scheduler,solInit,"plotFigFcn",@plotFigFcn,...
    "modifySolutionFcn",@modifySolutionFcn,"preIterPrintFcn",@preIterPrintFcn);
cont.run;
sol=cont.sol;

%================================================
% Functions
%================================================
% Optimal control
function [Fw,ur,Hreg]=optimalControl(t,Y,M,a,b,c,c0,c1,epsilon)
v=Y(1,:);d=Y(2,:);p1=Y(3,:);p2=Y(4,:);

% Unconstrained control
ur=-(p1/M+v);
Fw=c1*2/pi*atan(ur/epsilon)+c0;

% Hamiltonian
if nargout>2
    Hreg=
end
end

% System dynamics
function dYdt=dynamics(t,Y,M,a,b,c,c0,c1,epsilon)
v=Y(1,:);d=Y(2,:);p1=Y(3,:);p2=Y(4,:);

% Optimal control
Fw=

% System dynamics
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
    [sol.Fw,sol.ur,sol.H]=optimalControl(sol.x,sol.y,M,a,b,c,c0,c1,epsilon);
end
end

function dataPlot=plotFigFcn(dataPlot,status,id,sol,continuationParams,fixedParams,str)
% Display sol
retrieveContinuationParameters({continuationParams,fixedParams});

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
id.plot([0 T],[vinit vfinal],'*')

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
id.plot(sol.x,sol.Fw)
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

id.nexttile;
id.plot(sol.x,sol.ur)
id.hold('on')
id.grid('on')
id.title('u_{reg}')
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
fprintf('   epsilon : %.2e\n',epsilon);
end
