entity somador_4_bits is
  port(
    A, B: in bit_vector(3 downto 0);
    resultado: out bit_vector(4 downto 0)
  );
end somador_4_bits;
architecture arc_somador_4_bits of somador_4_bits is
  function meio_somador(X, Y: bit) return bit_vector is
    variable S, C: bit;
  begin
    S := X xor Y;
    C := X and Y;
    return S & C;
  end function;
  function somador_completo(X, Y, Cin: bit) return bit_vector is
    variable S, Cout: bit;
  begin
    S := (X xor Y) xor Cin;
    Cout := (X and Y) or (X and Cin) or (Y and Cin);
    return S & Cout;
  end function;
begin
  process(A, B)
    variable soma_e_carry: bit_vector(0 to 1);
  begin
    for i in 0 to 3 loop
      if i = 0 then
        soma_e_carry := meio_somador(A(i), B(i));
      else
        soma_e_carry := somador_completo(A(i), B(i), soma_e_carry(1));
      end if;  
      resultado(i) <= soma_e_carry(0);
    end loop;
      if soma_e_carry(1) = '1' then
        resultado(4) <= '1';
      else
        resultado(4) <= '0';
      end if;
  end process;
end arc_somador_4_bits;
