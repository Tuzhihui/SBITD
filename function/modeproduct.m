
function [W] = modeproduct(W, D1, D2, D3)
[n1,n2,n3]=size(W);
W = Fold(D1*Unfold(W,[n1 n2 n3], 1),[size(D1,1),n2,n3],1);
W = Fold(D2*Unfold(W,[size(D1,1) n2 n3], 2),[size(D1,1),size(D2,1),n3],2);
W = Fold(D3*Unfold(W,[size(D1,1) size(D2,1) n3], 3),[size(D1,1),size(D2,1),size(D3,1)],3);
end


