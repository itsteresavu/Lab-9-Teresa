module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
);

reg [7:0] data0, data1, data2, data3;
reg store0, store1, store2, store3;
wire [7:0] mem0, mem1, mem2, mem3;
reg [7:0] memory_reg;

// data demultiplexer
always @(*) begin
    case (addr)
        2'b00: begin
            data0 <= data;
            data1 <= 8'b00000000;
            data2 <= 8'b00000000;
            data3 <= 8'b00000000;
        end
        2'b01: begin
            data0 <= 8'b00000000;
            data1 <= data;
            data2 <= 8'b00000000;
            data3 <= 8'b00000000;
        end
        2'b10: begin
            data0 <= 8'b00000000;
            data1 <= 8'b00000000;
            data2 <= data;
            data3 <= 8'b00000000;
        end
        2'b11: begin
            data0 <= 8'b00000000;
            data1 <= 8'b00000000;
            data2 <= 8'b00000000;
            data3 <= data;
        end
    endcase
end

// store demultiplexer
always @(*) begin
    case (addr)
        2'b00: begin
            store0 <= store;
            store1 <= 1'b0;
            store2 <= 1'b0;
            store3 <= 1'b0;
        end
        2'b01: begin
            store0 <= 1'b0;
            store1 <= store;
            store2 <= 1'b0;
            store3 <= 1'b0;
        end
        2'b10: begin
            store0 <= 1'b0;
            store1 <= 1'b0;
            store2 <= store;
            store3 <= 1'b0;
        end
        2'b11: begin
            store0 <= 1'b0;
            store1 <= 1'b0;
            store2 <= 1'b0;
            store3 <= store;
        end
    endcase
end

// four byte memories
byte_memory byte0(
    .data(data0),
    .store(store0),
    .memory(mem0)
);

byte_memory byte1(
    .data(data1),
    .store(store1),
    .memory(mem1)
);

byte_memory byte2(
    .data(data2),
    .store(store2),
    .memory(mem2)
);

byte_memory byte3(
    .data(data3),
    .store(store3),
    .memory(mem3)
);

// output multiplexer
always @(*) begin
    case (addr)
        2'b00: memory_reg <= mem0;
        2'b01: memory_reg <= mem1;
        2'b10: memory_reg <= mem2;
        2'b11: memory_reg <= mem3;
    endcase
end

assign memory = memory_reg;

endmodule