module gray_count(input clk, rst, en, output reg [10 : 0]bin_count, output [10:0] gray_count);
    always @(posedge clk or posedge rst) begin
        if (rst)
            bin_count <= 11'd0;
        else if(en)
            bin_count <= bin_count + 1'b1;
        end
    
    assign gray_count = (bin_count >> 1) ^ bin_count;
endmodule

module synchronizer(input clk, rst, input [10:0] ptr, output reg [10:0]sync1, sync2);
    always @(posedge clk or posedge rst) begin
        if (rst)
            begin
                sync1 <= 0;
                sync2 <= 0;
            end
        else
            begin
                sync1 <= ptr;
                sync2 <= sync1;
            end
    end
    
endmodule

module asynch_fifo #(parameter DATA_WIDTH = 8,
                     parameter FIFO_DEPTH = 1024,
                     parameter ADDR_WIDTH = 11)
                    (output reg [DATA_WIDTH - 1 : 0] data_out,
                     output reg empty,
                     input wire [DATA_WIDTH - 1 : 0] data_in,
                     output reg full,
                     input wire wr_en, wclk, rst, rd_en, rclk
                     
                     );

    wire [ADDR_WIDTH - 1 : 0] wr_ptr;
    wire [ADDR_WIDTH - 1 : 0] rd_ptr;
    wire [ADDR_WIDTH - 1 : 0] bin_count_w;
    wire [ADDR_WIDTH - 1 : 0] bin_count_r;
    wire [DATA_WIDTH - 1 : 0] bram_out;
    
    gray_count gray_w(.clk(wclk), .rst(rst), .en(wr_en), .gray_count(wr_ptr), .bin_count(bin_count_w));
    gray_count gray_r(.clk(rclk), .rst(rst), .en(rd_en), .gray_count(rd_ptr), .bin_count(bin_count_r));
    
    BRAM_FIFO inst (
    .clka(wclk),
    .ena(wr_en && !full),
    .wea(wr_en),
    .addra(bin_count_w[9:0]),
    .dina(data_in),
    .clkb(rclk),
    .enb(rd_en && !empty),
    .addrb(bin_count_r[9:0]),
    .doutb(bram_out)
  );
    
    
    wire [ADDR_WIDTH - 1 : 0]w_sync1, w_sync2, r_sync1, r_sync2;
    synchronizer rsynch (.clk(wclk), .rst(rst), .ptr(rd_ptr), .sync1(r_sync1), .sync2(r_sync2));
    synchronizer wsynch (.clk(rclk), .rst(rst), .ptr(wr_ptr), .sync1(w_sync1), .sync2(w_sync2));
    
    always @(posedge rclk) begin
        if (rst)
            begin
                data_out <= 0;
            end
        else if(rd_en && !empty)
            begin
                data_out <= bram_out;
                
            end
    end

//    always @(posedge wclk) begin
//        if (rst)
//            begin
                
//            end
//        else if(wr_en && !full)
//            begin
//                mem[bin_count_w[9:0]] <= data_in;
                
//            end
//    end
    
    always @(*) begin 
        empty = 1'b0;
        full  = 1'b0;   
          
        if (w_sync2 == rd_ptr)
            empty = 1'b1;
        else if ((wr_ptr[10] != r_sync2[10]) && (wr_ptr[9:0] == r_sync2[9:0]))
            full = 1'b1;     
    end
    
endmodule