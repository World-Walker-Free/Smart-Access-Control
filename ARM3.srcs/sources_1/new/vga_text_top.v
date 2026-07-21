// VGA 640x480@60Hz - 5位字符选择
module vga_text_top(
    input           clk,
    input           rst,
    input  [31:0]   s_axi_awaddr,  input  s_axi_awvalid, output s_axi_awready,
    input  [31:0]   s_axi_wdata,   input  s_axi_wvalid,  output s_axi_wready,
    output [1:0]    s_axi_bresp,   output s_axi_bvalid,  input  s_axi_bready,
    input  [31:0]   s_axi_araddr,  input  s_axi_arvalid, output s_axi_arready,
    output [31:0]   s_axi_rdata,   output [1:0] s_axi_rresp, output s_axi_rvalid,
    input           s_axi_rready,
    output [3:0]    vga_r, output [3:0] vga_g, output [3:0] vga_b,
    output          vga_hs, output vga_vs
);

reg [1:0] mode;
reg [1:0] user_code;
assign s_axi_awready=1; assign s_axi_wready=1; assign s_axi_bresp=0;
assign s_axi_bvalid=1;  assign s_axi_arready=1; assign s_axi_rresp=0;
assign s_axi_rvalid=1;
assign s_axi_rdata=(s_axi_araddr[3:2]==0)?{30'd0,mode}:{30'd0,user_code};
always @(posedge clk) begin
    if(!rst) begin mode<=0; user_code<=0; end
    else if(s_axi_wvalid) begin
        case(s_axi_awaddr[3:2])
            2'd0: mode<=s_axi_wdata[1:0];
            2'd1: user_code<=s_axi_wdata[1:0];
        endcase
    end
end

reg pclk_d;
always @(posedge clk) pclk_d<=~pclk_d;
wire pclk=pclk_d;

reg [9:0] hc,vc;
always @(posedge pclk) begin
    if(hc==799)begin hc<=0; vc<=(vc==524)?0:vc+1; end else hc<=hc+1;
end
wire active=(hc<640)&&(vc<480);
assign vga_hs=~((hc>=656)&&(hc<752));
assign vga_vs=~((vc>=490)&&(vc<492));

// ========== 中心文字区域 ==========
localparam CX=249, CY=232;
wire in_center=(hc>=CX)&&(hc<CX+142)&&(vc>=CY)&&(vc<CY+16);
wire [7:0] clx=hc-CX;
wire [3:0] cly=vc-CY;
wire [2:0] cci=(clx<16)?0:(clx<34)?1:(clx<52)?2:(clx<70)?3:(clx<88)?4:(clx<106)?5:(clx<124)?6:7;
wire [3:0] cbx=(cci==0)?clx:(cci==1)?clx-18:(cci==2)?clx-36:(cci==3)?clx-54:
               (cci==4)?clx-72:(cci==5)?clx-90:(cci==6)?clx-108:clx-126;
wire [2:0] cfy=(cly<4)?0:(cly<6)?1:(cly<8)?2:(cly<10)?3:(cly<12)?4:(cly<14)?5:6;
wire [2:0] cfx=(cbx<5)?0:(cbx<7)?1:(cbx<9)?2:(cbx<11)?3:4;
wire c_char=(cly>=2)&&(cly<16)&&(cbx>=3)&&(cbx<13);

// ========== 用户名区域 ==========
localparam UX=260, UY=380;
wire in_user=(hc>=UX)&&(hc<UX+120)&&(vc>=UY)&&(vc<UY+16);
wire [7:0] ulx=hc-UX;
wire [3:0] uly=vc-UY;
wire [2:0] uci=(ulx<16)?0:(ulx<34)?1:(ulx<52)?2:3;
wire [3:0] ubx=(uci==0)?ulx:(uci==1)?ulx-18:(uci==2)?ulx-36:ulx-54;
wire [2:0] ufy=(uly<4)?0:(uly<6)?1:(uly<8)?2:(uly<10)?3:(uly<12)?4:(uly<14)?5:6;
wire [2:0] ufx=(ubx<5)?0:(ubx<7)?1:(ubx<9)?2:(ubx<11)?3:4;
wire u_char=(uly>=2)&&(uly<16)&&(ubx>=3)&&(ubx<13);

// ========== 5位字符选择 ==========
// 0=R,1=E,2=A,3=D,4=Y,5=O,6=P,7=N,8=W,9=I,10=G,11=T,12=U,13=S,14=!,15=空格
// 16=K,17=F,18=L,19=C,20=空
reg [4:0] c_sel;
always @(*) begin
    c_sel=5'd15;
    case(mode)
        2'b00: begin case(cci) 0:c_sel=0;1:c_sel=1;2:c_sel=2;3:c_sel=3;4:c_sel=4; default:c_sel=15; endcase end
        2'b01: begin case(cci) 0:c_sel=5;1:c_sel=6;2:c_sel=1;3:c_sel=7; default:c_sel=15; endcase end
        2'b10: begin case(cci) 0:c_sel=8;1:c_sel=2;2:c_sel=0;3:c_sel=7;4:c_sel=9;5:c_sel=7;6:c_sel=10;7:c_sel=14; endcase end
        2'b11: begin case(cci) 0:c_sel=7;1:c_sel=5;2:c_sel=11;3:c_sel=15;4:c_sel=4;5:c_sel=5;6:c_sel=12;7:c_sel=14; endcase end
    endcase
end

reg [4:0] u_sel;
always @(*) begin
    u_sel=5'd15;
    case(user_code)
        2'd1: begin case(uci) 0:u_sel=2;1:u_sel=16;2:u_sel=0; default:u_sel=15; endcase end
        2'd2: begin case(uci) 0:u_sel=4;1:u_sel=17;2:u_sel=17; default:u_sel=15; endcase end
        2'd3: begin case(uci) 0:u_sel=18;1:u_sel=10;2:u_sel=11; default:u_sel=15; endcase end
        default: u_sel=5'd15;
    endcase
end

// ========== 字体ROM (5x7) ==========
reg [4:0] font_byte;
wire [4:0] f_sel=in_center?c_sel:u_sel;
wire [2:0] f_row=in_center?cfy:ufy;
wire [2:0] f_col=in_center?cfx:ufx;

always @(*) begin
    case({f_sel, f_row})
        // R=0
        {5'd0,3'd0}: font_byte=5'b11110; {5'd0,3'd1}: font_byte=5'b10001;
        {5'd0,3'd2}: font_byte=5'b10001; {5'd0,3'd3}: font_byte=5'b11110;
        {5'd0,3'd4}: font_byte=5'b10100; {5'd0,3'd5}: font_byte=5'b10010;
        {5'd0,3'd6}: font_byte=5'b10001;
        // E=1
        {5'd1,3'd0}: font_byte=5'b11111; {5'd1,3'd1}: font_byte=5'b10000;
        {5'd1,3'd2}: font_byte=5'b10000; {5'd1,3'd3}: font_byte=5'b11110;
        {5'd1,3'd4}: font_byte=5'b10000; {5'd1,3'd5}: font_byte=5'b10000;
        {5'd1,3'd6}: font_byte=5'b11111;
        // A=2
        {5'd2,3'd0}: font_byte=5'b01110; {5'd2,3'd1}: font_byte=5'b10001;
        {5'd2,3'd2}: font_byte=5'b10001; {5'd2,3'd3}: font_byte=5'b11111;
        {5'd2,3'd4}: font_byte=5'b10001; {5'd2,3'd5}: font_byte=5'b10001;
        {5'd2,3'd6}: font_byte=5'b10001;
        // D=3
        {5'd3,3'd0}: font_byte=5'b11110; {5'd3,3'd1}: font_byte=5'b10001;
        {5'd3,3'd2}: font_byte=5'b10001; {5'd3,3'd3}: font_byte=5'b10001;
        {5'd3,3'd4}: font_byte=5'b10001; {5'd3,3'd5}: font_byte=5'b10001;
        {5'd3,3'd6}: font_byte=5'b11110;
        // Y=4
        {5'd4,3'd0}: font_byte=5'b10001; {5'd4,3'd1}: font_byte=5'b10001;
        {5'd4,3'd2}: font_byte=5'b01010; {5'd4,3'd3}: font_byte=5'b00100;
        {5'd4,3'd4}: font_byte=5'b00100; {5'd4,3'd5}: font_byte=5'b00100;
        {5'd4,3'd6}: font_byte=5'b00100;
        // O=5
        {5'd5,3'd0}: font_byte=5'b01110; {5'd5,3'd1}: font_byte=5'b10001;
        {5'd5,3'd2}: font_byte=5'b10001; {5'd5,3'd3}: font_byte=5'b10001;
        {5'd5,3'd4}: font_byte=5'b10001; {5'd5,3'd5}: font_byte=5'b10001;
        {5'd5,3'd6}: font_byte=5'b01110;
        // P=6
        {5'd6,3'd0}: font_byte=5'b11110; {5'd6,3'd1}: font_byte=5'b10001;
        {5'd6,3'd2}: font_byte=5'b10001; {5'd6,3'd3}: font_byte=5'b11110;
        {5'd6,3'd4}: font_byte=5'b10000; {5'd6,3'd5}: font_byte=5'b10000;
        {5'd6,3'd6}: font_byte=5'b10000;
        // N=7
        {5'd7,3'd0}: font_byte=5'b10001; {5'd7,3'd1}: font_byte=5'b11001;
        {5'd7,3'd2}: font_byte=5'b10101; {5'd7,3'd3}: font_byte=5'b10011;
        {5'd7,3'd4}: font_byte=5'b10001; {5'd7,3'd5}: font_byte=5'b10001;
        {5'd7,3'd6}: font_byte=5'b10001;
        // W=8
        {5'd8,3'd0}: font_byte=5'b10001; {5'd8,3'd1}: font_byte=5'b10001;
        {5'd8,3'd2}: font_byte=5'b10001; {5'd8,3'd3}: font_byte=5'b10101;
        {5'd8,3'd4}: font_byte=5'b10101; {5'd8,3'd5}: font_byte=5'b01010;
        {5'd8,3'd6}: font_byte=5'b01010;
        // I=9
        {5'd9,3'd0}: font_byte=5'b11111; {5'd9,3'd1}: font_byte=5'b00100;
        {5'd9,3'd2}: font_byte=5'b00100; {5'd9,3'd3}: font_byte=5'b00100;
        {5'd9,3'd4}: font_byte=5'b00100; {5'd9,3'd5}: font_byte=5'b00100;
        {5'd9,3'd6}: font_byte=5'b11111;
        // G=10
        {5'd10,3'd0}: font_byte=5'b01110; {5'd10,3'd1}: font_byte=5'b10001;
        {5'd10,3'd2}: font_byte=5'b10000; {5'd10,3'd3}: font_byte=5'b10111;
        {5'd10,3'd4}: font_byte=5'b10001; {5'd10,3'd5}: font_byte=5'b10001;
        {5'd10,3'd6}: font_byte=5'b01111;
        // T=11
        {5'd11,3'd0}: font_byte=5'b11111; {5'd11,3'd1}: font_byte=5'b00100;
        {5'd11,3'd2}: font_byte=5'b00100; {5'd11,3'd3}: font_byte=5'b00100;
        {5'd11,3'd4}: font_byte=5'b00100; {5'd11,3'd5}: font_byte=5'b00100;
        {5'd11,3'd6}: font_byte=5'b00100;
        // U=12
        {5'd12,3'd0}: font_byte=5'b10001; {5'd12,3'd1}: font_byte=5'b10001;
        {5'd12,3'd2}: font_byte=5'b10001; {5'd12,3'd3}: font_byte=5'b10001;
        {5'd12,3'd4}: font_byte=5'b10001; {5'd12,3'd5}: font_byte=5'b10001;
        {5'd12,3'd6}: font_byte=5'b01110;
        // S=13
        {5'd13,3'd0}: font_byte=5'b01110; {5'd13,3'd1}: font_byte=5'b10001;
        {5'd13,3'd2}: font_byte=5'b01000; {5'd13,3'd3}: font_byte=5'b00100;
        {5'd13,3'd4}: font_byte=5'b00010; {5'd13,3'd5}: font_byte=5'b10001;
        {5'd13,3'd6}: font_byte=5'b01110;
        // !=14
        {5'd14,3'd0}: font_byte=5'b00100; {5'd14,3'd1}: font_byte=5'b00100;
        {5'd14,3'd2}: font_byte=5'b00100; {5'd14,3'd3}: font_byte=5'b00100;
        {5'd14,3'd4}: font_byte=5'b00100; {5'd14,3'd5}: font_byte=5'b00000;
        {5'd14,3'd6}: font_byte=5'b00100;
        // K=16
        {5'd16,3'd0}: font_byte=5'b10001; {5'd16,3'd1}: font_byte=5'b10010;
        {5'd16,3'd2}: font_byte=5'b10100; {5'd16,3'd3}: font_byte=5'b11000;
        {5'd16,3'd4}: font_byte=5'b10100; {5'd16,3'd5}: font_byte=5'b10010;
        {5'd16,3'd6}: font_byte=5'b10001;
        // F=17
        {5'd17,3'd0}: font_byte=5'b11111; {5'd17,3'd1}: font_byte=5'b10000;
        {5'd17,3'd2}: font_byte=5'b10000; {5'd17,3'd3}: font_byte=5'b11110;
        {5'd17,3'd4}: font_byte=5'b10000; {5'd17,3'd5}: font_byte=5'b10000;
        {5'd17,3'd6}: font_byte=5'b10000;
        // L=18
        {5'd18,3'd0}: font_byte=5'b10000; {5'd18,3'd1}: font_byte=5'b10000;
        {5'd18,3'd2}: font_byte=5'b10000; {5'd18,3'd3}: font_byte=5'b10000;
        {5'd18,3'd4}: font_byte=5'b10000; {5'd18,3'd5}: font_byte=5'b10000;
        {5'd18,3'd6}: font_byte=5'b11111;
        // C=19
        {5'd19,3'd0}: font_byte=5'b01110; {5'd19,3'd1}: font_byte=5'b10001;
        {5'd19,3'd2}: font_byte=5'b10000; {5'd19,3'd3}: font_byte=5'b10000;
        {5'd19,3'd4}: font_byte=5'b10000; {5'd19,3'd5}: font_byte=5'b10001;
        {5'd19,3'd6}: font_byte=5'b01110;
        default: font_byte=5'b00000;
    endcase
end

wire c_pixel=in_center && c_char && font_byte[4-cfx];
wire u_pixel=in_user && u_char && font_byte[4-ufx];
wire pixel_on=c_pixel || u_pixel;

reg [3:0] outr,outg,outb;
always @(posedge pclk) begin
    if(!active) begin outr<=0;outg<=0;outb<=0; end
    else if(pixel_on) begin
        if(u_pixel&&!c_pixel) begin outr<=15;outg<=15;outb<=0; end
        else begin outr<=15;outg<=15;outb<=15; end
    end
    else begin
        case(mode)
            2'b00: begin outr<=0;outg<=0;outb<=10; end
            2'b01: begin outr<=0;outg<=10;outb<=0; end
            2'b10: begin outr<=10;outg<=0;outb<=0; end
            2'b11: begin outr<=10;outg<=6;outb<=0; end
        endcase
    end
end

assign vga_r=outr; assign vga_g=outg; assign vga_b=outb;
endmodule
