% ch9_sol_2.m. Elliptic Curve Diffie-Helman Key Exchange.
clear;clc;
% Curve parameters: y^2 = x^3 + ax + b (mod p).
p=17;a=2;b=2;
% Base point.
G=[5 1];
% Private keys.
nA=5;    % Alice.
nB=7;    % Bob.
% Public keys.
PA=scalar_mult(nA,G,a,p);
PB=scalar_mult(nB,G,a,p);
fprintf('Alice public key PA = (%d,%d)\n',PA(1),PA(2));
fprintf('Bob   public key PB = (%d,%d)\n',PB(1),PB(2));
% Shared secrets.
SA=scalar_mult(nA,PB,a,p);
SB=scalar_mult(nB,PA,a,p);
fprintf('\nShared secret computed by Alice = (%d,%d)\n',SA(1),SA(2));
fprintf('Shared secret computed by Bob   = (%d,%d)\n',SB(1),SB(2));
if isequal(SA,SB)
    fprintf('\nECDH key exchange successful!\n');
else
    fprintf('\nError: shared secrets do not match.\n');
end

function R=scalar_mult(k,P,a,p)
% Repeated point addition: kP.
R=[Inf Inf];      % Point at infinity
for i=1:k
    R=point_add(R,P,a,p);
end
end
function R = point_add(P,Q,a,p)
% Point at infinity cases.
if isinf(P(1))
    R=Q;
    return;
end

if isinf(Q(1))
    R=P;
    return;
end

% P+(-P)=O.
if P(1)==Q(1) && mod(P(2)+Q(2),p)==0
    R=[Inf Inf];
    return;
end

% Point doubling.
if isequal(P,Q)
    lambda=mod((3*P(1)^2 + a) * ...
        modInverse(2*P(2),p),p);
else
    lambda=mod((Q(2)-P(2)) * ...
        modInverse(Q(1)-P(1),p),p);
end
xr=mod(lambda^2 - P(1) - Q(1),p);
yr=mod(lambda*(P(1)-xr) - P(2),p);
R=[xr yr];
end

function inv=modInverse(x,p)
% Modular inverse x^(-1) mod p.
x=mod(x,p);
for inv=1:p-1
    if mod(x*inv,p)==1
        return;
    end
end
error('Inverse does not exist');
end