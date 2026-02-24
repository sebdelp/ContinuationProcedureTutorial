clearvars
close all
clc

% =========================================================================
% Optimal control & Continuation procedure 
% S. Delprat - LAMIH UMR CNRS 8201
%
% Accademic example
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

% Initial guess
t=linspace(0,T,100);
solInit.x=t;
solInit.y=[t*0+D/M;
    interp1([0 T],[0 D],t);
    t*0-100;
    t*0+100];

% Anonymous function
f=@(t,Y) dynamics(t,Y,M,a,b,c,FwMin,FwMax);
bc=@(Yi,Yf) BC(Yi,Yf,D,vinit,vfinal);

% Solve problem
options=bvpset("Nmax",30000,'AbsTol',1e-6,'RelTol',1e-9);
sol=bvp5c(f,bc,solInit,options);

% Extend solution
[sol.u,sol.H]=optimalControl(sol.x,sol.y,M,a,b,c,FwMin,FwMax);

% Display solution as a function of time
figure;
tiledlayout("flow");

nexttile(1);
plot(sol.x,sol.y(1,:))
hold on
plot([0 T],[0 0],'*')
grid on
title('v(t)')
xlabel('Time(s)');

nexttile;
plot(sol.x,sol.y(2,:))
hold on
plot([0 T],[0 D],'*')
grid on
title('d(t)')
xlabel('Time(s)');

nexttile;
plot(sol.x,sol.y(3,:))
hold on
grid on
title('p_1(t)')
xlabel('Time(s)');

nexttile;
plot(sol.x,sol.y(4,:))
hold on
grid on
title('p_2(t)')
xlabel('Time(s)');

nexttile;
plot(sol.x,sol.u)
hold on
plot([0 T],[0 0]+FwMax,'r:')
plot([0 T],[0 0]+FwMin,'r:')
grid on
title('u(t)')
xlabel('Time(s)');

nexttile;
plot(sol.x,sol.H)
hold on
grid on
title('H(t)')
xlabel('Time(s)');

%================================================
% Functions
%================================================

% Optimal control
function [u,H]=optimalControl(t,Y,M,a,b,c,FwMin,FwMax)
v=Y(1,:);d=Y(2,:);p1=Y(3,:);p2=Y(4,:);

u=


% Hamiltonian
if nargout==2
    H=;
end
end

% System dynamics
function dYdt=dynamics(t,Y,M,a,b,c,FwMin,FwMax)
v=Y(1,:);d=Y(2,:);p1=Y(3,:);p2=Y(4,:);

% Optimal control
u=optimalControl(t,Y,M,a,b,c,FwMin,FwMax);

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
