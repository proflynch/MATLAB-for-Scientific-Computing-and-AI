% ch9_sol_1.m. XOR Cipher.
plaintext='XOR Cryptography';
key='MATLAB';
plainASCII=uint8(plaintext);
keyASCII=uint8(key);
% Repeat key to match plaintext length.
keyRep=repmat(keyASCII,1,ceil(length(plainASCII)/length(keyASCII)));
keyRep=keyRep(1:length(plainASCII));
% Encrypt.
ciphertext = bitxor(plainASCII,keyRep);
fprintf('Char  ASCII  Key  Cipher(bin)\n');
fprintf('-----------------------------\n');
for k = 1:length(plainASCII)
    fprintf('%c     %3d    %c    %s\n', ...
        plaintext(k), ...
        plainASCII(k), ...
        char(keyRep(k)), ...
        dec2bin(ciphertext(k),8));
end
% Decrypt.
decryptedASCII=bitxor(ciphertext,keyRep);
decryptedText=char(decryptedASCII);
fprintf('\nDecrypted text: %s\n',decryptedText);