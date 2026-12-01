   
function [X_rec,D,E,F,C] = myHOSVD(X,rank) 
[Ua,~,~]= svd(Unfold(X,size(X),1),'econ');
D = Ua(:,1:rank(1));
[Ub,~,~]= svd(Unfold(X,size(X),2),'econ');
E = Ub(:,1:rank(2));
[Uc,~,~]= svd(Unfold(X,size(X),3),'econ');
F = Uc(:,1:rank(3));
C = modeproduct(X,D',E',F');
X_rec=modeproduct(C,D ,E,F);
end
