entity spi_adc is
	port( clk, rst			: in bit;
			start, miso		: in bit;
			cs, sck, eoc	: out bit;
			data				: out bit_vector(11 downto 0));
end spi_adc;

architecture sequential of spi_adc is
	signal busy	: bit;
	signal data_reg : bit_vector(15 downto 0);
begin
	process(clk, rst)
		variable bit_count : integer range 0 to 15;
begin
	if rst='0' then
		bit_count := 0;
		busy <= '0';
		cs <= '1';
		eoc <= '1';
		data_reg <= "0000000000000000";
		data <= "000000000000";
	elsif(clk'event and clk='1') then
		if(start='1' and busy='0') then
			busy <= '1';
			cs <= '0';
			eoc <= '0';
			bit_count := 0;

		end if;
		
		if (busy='1') then
			data_reg <= data_reg(14 downto 0) & miso; 
			
			if(bit_count=15) then
				data <= data_reg(11 downto 0);
				busy <= '0';
				cs <= '1';
				eoc <= '1';
				
			end if;
			bit_count := bit_count + 1;
		end if;
	end if;
	end process;
	sck <= clk;
end sequential;
	