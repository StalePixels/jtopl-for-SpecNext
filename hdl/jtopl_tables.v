// SMS for SpecNext
//
// The two tables of the YM2413's operator, from JTOPL, hdl/jtopl_logsin.v and
// hdl/jtopl_exprom.v at 526eacdf83defe722bf6b03f9cce67455bbd0a56, together in
// one memory. It has 1024 words, half of them empty, because a smaller one
// goes into a 9 Kbit block RAM of the Spartan-6, and those can start with wrong
// contents (Xilinx Answer Record 39999).
//
// The original header, with its licence, follows.

/* This file is part of JTOPL.

    JTOPL program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    JTOPL program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with JTOPL.  If not, see <http://www.gnu.org/licenses/>.

    Based on Sauraen VHDL version of OPN/OPN2, which is based on die shots.

    Author: Jose Tejada Gomez. Twitter: @topapate
    Version: 1.0
    Date: 13-6-2020

*/

module jtopl_tables(
    input             clk,
    input             cen,
    input      [ 7:0] logsin_addr,
    output reg [11:0] logsin,
    input      [ 7:0] exp_addr,
    output reg [ 9:0] exp
);

(* rom_style = "block" *) reg [11:0] table_mem[0:1023];
integer i;

initial begin
    for( i=0; i<1024; i=i+1 ) table_mem[i] = 12'd0;
    table_mem[   0] = 12'h000; table_mem[   1] = 12'h000; table_mem[   2] = 12'h000; table_mem[   3] = 12'h000;
    table_mem[   4] = 12'h000; table_mem[   5] = 12'h000; table_mem[   6] = 12'h000; table_mem[   7] = 12'h000;
    table_mem[   8] = 12'h001; table_mem[   9] = 12'h001; table_mem[  10] = 12'h001; table_mem[  11] = 12'h001;
    table_mem[  12] = 12'h001; table_mem[  13] = 12'h001; table_mem[  14] = 12'h001; table_mem[  15] = 12'h002;
    table_mem[  16] = 12'h002; table_mem[  17] = 12'h002; table_mem[  18] = 12'h002; table_mem[  19] = 12'h003;
    table_mem[  20] = 12'h003; table_mem[  21] = 12'h003; table_mem[  22] = 12'h004; table_mem[  23] = 12'h004;
    table_mem[  24] = 12'h004; table_mem[  25] = 12'h005; table_mem[  26] = 12'h005; table_mem[  27] = 12'h005;
    table_mem[  28] = 12'h006; table_mem[  29] = 12'h006; table_mem[  30] = 12'h007; table_mem[  31] = 12'h007;
    table_mem[  32] = 12'h007; table_mem[  33] = 12'h008; table_mem[  34] = 12'h008; table_mem[  35] = 12'h009;
    table_mem[  36] = 12'h009; table_mem[  37] = 12'h00a; table_mem[  38] = 12'h00a; table_mem[  39] = 12'h00b;
    table_mem[  40] = 12'h00c; table_mem[  41] = 12'h00c; table_mem[  42] = 12'h00d; table_mem[  43] = 12'h00d;
    table_mem[  44] = 12'h00e; table_mem[  45] = 12'h00f; table_mem[  46] = 12'h00f; table_mem[  47] = 12'h010;
    table_mem[  48] = 12'h011; table_mem[  49] = 12'h011; table_mem[  50] = 12'h012; table_mem[  51] = 12'h013;
    table_mem[  52] = 12'h014; table_mem[  53] = 12'h014; table_mem[  54] = 12'h015; table_mem[  55] = 12'h016;
    table_mem[  56] = 12'h017; table_mem[  57] = 12'h017; table_mem[  58] = 12'h018; table_mem[  59] = 12'h019;
    table_mem[  60] = 12'h01a; table_mem[  61] = 12'h01b; table_mem[  62] = 12'h01c; table_mem[  63] = 12'h01d;
    table_mem[  64] = 12'h01e; table_mem[  65] = 12'h01f; table_mem[  66] = 12'h020; table_mem[  67] = 12'h021;
    table_mem[  68] = 12'h022; table_mem[  69] = 12'h023; table_mem[  70] = 12'h024; table_mem[  71] = 12'h025;
    table_mem[  72] = 12'h026; table_mem[  73] = 12'h027; table_mem[  74] = 12'h028; table_mem[  75] = 12'h029;
    table_mem[  76] = 12'h02a; table_mem[  77] = 12'h02b; table_mem[  78] = 12'h02d; table_mem[  79] = 12'h02e;
    table_mem[  80] = 12'h02f; table_mem[  81] = 12'h030; table_mem[  82] = 12'h031; table_mem[  83] = 12'h033;
    table_mem[  84] = 12'h034; table_mem[  85] = 12'h035; table_mem[  86] = 12'h037; table_mem[  87] = 12'h038;
    table_mem[  88] = 12'h039; table_mem[  89] = 12'h03b; table_mem[  90] = 12'h03c; table_mem[  91] = 12'h03e;
    table_mem[  92] = 12'h03f; table_mem[  93] = 12'h040; table_mem[  94] = 12'h042; table_mem[  95] = 12'h043;
    table_mem[  96] = 12'h045; table_mem[  97] = 12'h046; table_mem[  98] = 12'h048; table_mem[  99] = 12'h04a;
    table_mem[ 100] = 12'h04b; table_mem[ 101] = 12'h04d; table_mem[ 102] = 12'h04e; table_mem[ 103] = 12'h050;
    table_mem[ 104] = 12'h052; table_mem[ 105] = 12'h053; table_mem[ 106] = 12'h055; table_mem[ 107] = 12'h057;
    table_mem[ 108] = 12'h059; table_mem[ 109] = 12'h05b; table_mem[ 110] = 12'h05c; table_mem[ 111] = 12'h05e;
    table_mem[ 112] = 12'h060; table_mem[ 113] = 12'h062; table_mem[ 114] = 12'h064; table_mem[ 115] = 12'h066;
    table_mem[ 116] = 12'h068; table_mem[ 117] = 12'h06a; table_mem[ 118] = 12'h06c; table_mem[ 119] = 12'h06e;
    table_mem[ 120] = 12'h070; table_mem[ 121] = 12'h072; table_mem[ 122] = 12'h074; table_mem[ 123] = 12'h076;
    table_mem[ 124] = 12'h078; table_mem[ 125] = 12'h07a; table_mem[ 126] = 12'h07d; table_mem[ 127] = 12'h07f;
    table_mem[ 128] = 12'h081; table_mem[ 129] = 12'h083; table_mem[ 130] = 12'h086; table_mem[ 131] = 12'h088;
    table_mem[ 132] = 12'h08a; table_mem[ 133] = 12'h08d; table_mem[ 134] = 12'h08f; table_mem[ 135] = 12'h092;
    table_mem[ 136] = 12'h094; table_mem[ 137] = 12'h097; table_mem[ 138] = 12'h099; table_mem[ 139] = 12'h09c;
    table_mem[ 140] = 12'h09f; table_mem[ 141] = 12'h0a1; table_mem[ 142] = 12'h0a4; table_mem[ 143] = 12'h0a7;
    table_mem[ 144] = 12'h0a9; table_mem[ 145] = 12'h0ac; table_mem[ 146] = 12'h0af; table_mem[ 147] = 12'h0b2;
    table_mem[ 148] = 12'h0b5; table_mem[ 149] = 12'h0b8; table_mem[ 150] = 12'h0bb; table_mem[ 151] = 12'h0be;
    table_mem[ 152] = 12'h0c1; table_mem[ 153] = 12'h0c4; table_mem[ 154] = 12'h0c7; table_mem[ 155] = 12'h0ca;
    table_mem[ 156] = 12'h0cd; table_mem[ 157] = 12'h0d1; table_mem[ 158] = 12'h0d4; table_mem[ 159] = 12'h0d7;
    table_mem[ 160] = 12'h0db; table_mem[ 161] = 12'h0de; table_mem[ 162] = 12'h0e2; table_mem[ 163] = 12'h0e5;
    table_mem[ 164] = 12'h0e9; table_mem[ 165] = 12'h0ec; table_mem[ 166] = 12'h0f0; table_mem[ 167] = 12'h0f4;
    table_mem[ 168] = 12'h0f8; table_mem[ 169] = 12'h0fb; table_mem[ 170] = 12'h0ff; table_mem[ 171] = 12'h103;
    table_mem[ 172] = 12'h107; table_mem[ 173] = 12'h10b; table_mem[ 174] = 12'h10f; table_mem[ 175] = 12'h114;
    table_mem[ 176] = 12'h118; table_mem[ 177] = 12'h11c; table_mem[ 178] = 12'h121; table_mem[ 179] = 12'h125;
    table_mem[ 180] = 12'h129; table_mem[ 181] = 12'h12e; table_mem[ 182] = 12'h133; table_mem[ 183] = 12'h137;
    table_mem[ 184] = 12'h13c; table_mem[ 185] = 12'h141; table_mem[ 186] = 12'h146; table_mem[ 187] = 12'h14b;
    table_mem[ 188] = 12'h150; table_mem[ 189] = 12'h155; table_mem[ 190] = 12'h15b; table_mem[ 191] = 12'h160;
    table_mem[ 192] = 12'h166; table_mem[ 193] = 12'h16b; table_mem[ 194] = 12'h171; table_mem[ 195] = 12'h177;
    table_mem[ 196] = 12'h17c; table_mem[ 197] = 12'h182; table_mem[ 198] = 12'h188; table_mem[ 199] = 12'h18f;
    table_mem[ 200] = 12'h195; table_mem[ 201] = 12'h19b; table_mem[ 202] = 12'h1a2; table_mem[ 203] = 12'h1a9;
    table_mem[ 204] = 12'h1b0; table_mem[ 205] = 12'h1b7; table_mem[ 206] = 12'h1be; table_mem[ 207] = 12'h1c5;
    table_mem[ 208] = 12'h1cd; table_mem[ 209] = 12'h1d4; table_mem[ 210] = 12'h1dc; table_mem[ 211] = 12'h1e4;
    table_mem[ 212] = 12'h1ec; table_mem[ 213] = 12'h1f5; table_mem[ 214] = 12'h1fd; table_mem[ 215] = 12'h206;
    table_mem[ 216] = 12'h20f; table_mem[ 217] = 12'h218; table_mem[ 218] = 12'h222; table_mem[ 219] = 12'h22c;
    table_mem[ 220] = 12'h236; table_mem[ 221] = 12'h240; table_mem[ 222] = 12'h24b; table_mem[ 223] = 12'h256;
    table_mem[ 224] = 12'h261; table_mem[ 225] = 12'h26d; table_mem[ 226] = 12'h279; table_mem[ 227] = 12'h286;
    table_mem[ 228] = 12'h293; table_mem[ 229] = 12'h2a0; table_mem[ 230] = 12'h2af; table_mem[ 231] = 12'h2bd;
    table_mem[ 232] = 12'h2cd; table_mem[ 233] = 12'h2dc; table_mem[ 234] = 12'h2ed; table_mem[ 235] = 12'h2ff;
    table_mem[ 236] = 12'h311; table_mem[ 237] = 12'h324; table_mem[ 238] = 12'h339; table_mem[ 239] = 12'h34e;
    table_mem[ 240] = 12'h365; table_mem[ 241] = 12'h37e; table_mem[ 242] = 12'h398; table_mem[ 243] = 12'h3b5;
    table_mem[ 244] = 12'h3d3; table_mem[ 245] = 12'h3f5; table_mem[ 246] = 12'h41a; table_mem[ 247] = 12'h443;
    table_mem[ 248] = 12'h471; table_mem[ 249] = 12'h4a6; table_mem[ 250] = 12'h4e4; table_mem[ 251] = 12'h52e;
    table_mem[ 252] = 12'h58b; table_mem[ 253] = 12'h607; table_mem[ 254] = 12'h6c3; table_mem[ 255] = 12'h859;
    table_mem[ 256] = 12'd1018; table_mem[ 257] = 12'd1013; table_mem[ 258] = 12'd1007; table_mem[ 259] = 12'd1002;
    table_mem[ 260] = 12'd0996; table_mem[ 261] = 12'd0991; table_mem[ 262] = 12'd0986; table_mem[ 263] = 12'd0980;
    table_mem[ 264] = 12'd0975; table_mem[ 265] = 12'd0969; table_mem[ 266] = 12'd0964; table_mem[ 267] = 12'd0959;
    table_mem[ 268] = 12'd0953; table_mem[ 269] = 12'd0948; table_mem[ 270] = 12'd0942; table_mem[ 271] = 12'd0937;
    table_mem[ 272] = 12'd0932; table_mem[ 273] = 12'd0927; table_mem[ 274] = 12'd0921; table_mem[ 275] = 12'd0916;
    table_mem[ 276] = 12'd0911; table_mem[ 277] = 12'd0906; table_mem[ 278] = 12'd0900; table_mem[ 279] = 12'd0895;
    table_mem[ 280] = 12'd0890; table_mem[ 281] = 12'd0885; table_mem[ 282] = 12'd0880; table_mem[ 283] = 12'd0874;
    table_mem[ 284] = 12'd0869; table_mem[ 285] = 12'd0864; table_mem[ 286] = 12'd0859; table_mem[ 287] = 12'd0854;
    table_mem[ 288] = 12'd0849; table_mem[ 289] = 12'd0844; table_mem[ 290] = 12'd0839; table_mem[ 291] = 12'd0834;
    table_mem[ 292] = 12'd0829; table_mem[ 293] = 12'd0824; table_mem[ 294] = 12'd0819; table_mem[ 295] = 12'd0814;
    table_mem[ 296] = 12'd0809; table_mem[ 297] = 12'd0804; table_mem[ 298] = 12'd0799; table_mem[ 299] = 12'd0794;
    table_mem[ 300] = 12'd0789; table_mem[ 301] = 12'd0784; table_mem[ 302] = 12'd0779; table_mem[ 303] = 12'd0774;
    table_mem[ 304] = 12'd0770; table_mem[ 305] = 12'd0765; table_mem[ 306] = 12'd0760; table_mem[ 307] = 12'd0755;
    table_mem[ 308] = 12'd0750; table_mem[ 309] = 12'd0745; table_mem[ 310] = 12'd0741; table_mem[ 311] = 12'd0736;
    table_mem[ 312] = 12'd0731; table_mem[ 313] = 12'd0726; table_mem[ 314] = 12'd0722; table_mem[ 315] = 12'd0717;
    table_mem[ 316] = 12'd0712; table_mem[ 317] = 12'd0708; table_mem[ 318] = 12'd0703; table_mem[ 319] = 12'd0698;
    table_mem[ 320] = 12'd0693; table_mem[ 321] = 12'd0689; table_mem[ 322] = 12'd0684; table_mem[ 323] = 12'd0680;
    table_mem[ 324] = 12'd0675; table_mem[ 325] = 12'd0670; table_mem[ 326] = 12'd0666; table_mem[ 327] = 12'd0661;
    table_mem[ 328] = 12'd0657; table_mem[ 329] = 12'd0652; table_mem[ 330] = 12'd0648; table_mem[ 331] = 12'd0643;
    table_mem[ 332] = 12'd0639; table_mem[ 333] = 12'd0634; table_mem[ 334] = 12'd0630; table_mem[ 335] = 12'd0625;
    table_mem[ 336] = 12'd0621; table_mem[ 337] = 12'd0616; table_mem[ 338] = 12'd0612; table_mem[ 339] = 12'd0607;
    table_mem[ 340] = 12'd0603; table_mem[ 341] = 12'd0599; table_mem[ 342] = 12'd0594; table_mem[ 343] = 12'd0590;
    table_mem[ 344] = 12'd0585; table_mem[ 345] = 12'd0581; table_mem[ 346] = 12'd0577; table_mem[ 347] = 12'd0572;
    table_mem[ 348] = 12'd0568; table_mem[ 349] = 12'd0564; table_mem[ 350] = 12'd0560; table_mem[ 351] = 12'd0555;
    table_mem[ 352] = 12'd0551; table_mem[ 353] = 12'd0547; table_mem[ 354] = 12'd0542; table_mem[ 355] = 12'd0538;
    table_mem[ 356] = 12'd0534; table_mem[ 357] = 12'd0530; table_mem[ 358] = 12'd0526; table_mem[ 359] = 12'd0521;
    table_mem[ 360] = 12'd0517; table_mem[ 361] = 12'd0513; table_mem[ 362] = 12'd0509; table_mem[ 363] = 12'd0505;
    table_mem[ 364] = 12'd0501; table_mem[ 365] = 12'd0496; table_mem[ 366] = 12'd0492; table_mem[ 367] = 12'd0488;
    table_mem[ 368] = 12'd0484; table_mem[ 369] = 12'd0480; table_mem[ 370] = 12'd0476; table_mem[ 371] = 12'd0472;
    table_mem[ 372] = 12'd0468; table_mem[ 373] = 12'd0464; table_mem[ 374] = 12'd0460; table_mem[ 375] = 12'd0456;
    table_mem[ 376] = 12'd0452; table_mem[ 377] = 12'd0448; table_mem[ 378] = 12'd0444; table_mem[ 379] = 12'd0440;
    table_mem[ 380] = 12'd0436; table_mem[ 381] = 12'd0432; table_mem[ 382] = 12'd0428; table_mem[ 383] = 12'd0424;
    table_mem[ 384] = 12'd0420; table_mem[ 385] = 12'd0416; table_mem[ 386] = 12'd0412; table_mem[ 387] = 12'd0409;
    table_mem[ 388] = 12'd0405; table_mem[ 389] = 12'd0401; table_mem[ 390] = 12'd0397; table_mem[ 391] = 12'd0393;
    table_mem[ 392] = 12'd0389; table_mem[ 393] = 12'd0385; table_mem[ 394] = 12'd0382; table_mem[ 395] = 12'd0378;
    table_mem[ 396] = 12'd0374; table_mem[ 397] = 12'd0370; table_mem[ 398] = 12'd0367; table_mem[ 399] = 12'd0363;
    table_mem[ 400] = 12'd0359; table_mem[ 401] = 12'd0355; table_mem[ 402] = 12'd0352; table_mem[ 403] = 12'd0348;
    table_mem[ 404] = 12'd0344; table_mem[ 405] = 12'd0340; table_mem[ 406] = 12'd0337; table_mem[ 407] = 12'd0333;
    table_mem[ 408] = 12'd0329; table_mem[ 409] = 12'd0326; table_mem[ 410] = 12'd0322; table_mem[ 411] = 12'd0318;
    table_mem[ 412] = 12'd0315; table_mem[ 413] = 12'd0311; table_mem[ 414] = 12'd0308; table_mem[ 415] = 12'd0304;
    table_mem[ 416] = 12'd0300; table_mem[ 417] = 12'd0297; table_mem[ 418] = 12'd0293; table_mem[ 419] = 12'd0290;
    table_mem[ 420] = 12'd0286; table_mem[ 421] = 12'd0283; table_mem[ 422] = 12'd0279; table_mem[ 423] = 12'd0276;
    table_mem[ 424] = 12'd0272; table_mem[ 425] = 12'd0268; table_mem[ 426] = 12'd0265; table_mem[ 427] = 12'd0262;
    table_mem[ 428] = 12'd0258; table_mem[ 429] = 12'd0255; table_mem[ 430] = 12'd0251; table_mem[ 431] = 12'd0248;
    table_mem[ 432] = 12'd0244; table_mem[ 433] = 12'd0241; table_mem[ 434] = 12'd0237; table_mem[ 435] = 12'd0234;
    table_mem[ 436] = 12'd0231; table_mem[ 437] = 12'd0227; table_mem[ 438] = 12'd0224; table_mem[ 439] = 12'd0220;
    table_mem[ 440] = 12'd0217; table_mem[ 441] = 12'd0214; table_mem[ 442] = 12'd0210; table_mem[ 443] = 12'd0207;
    table_mem[ 444] = 12'd0204; table_mem[ 445] = 12'd0200; table_mem[ 446] = 12'd0197; table_mem[ 447] = 12'd0194;
    table_mem[ 448] = 12'd0190; table_mem[ 449] = 12'd0187; table_mem[ 450] = 12'd0184; table_mem[ 451] = 12'd0181;
    table_mem[ 452] = 12'd0177; table_mem[ 453] = 12'd0174; table_mem[ 454] = 12'd0171; table_mem[ 455] = 12'd0168;
    table_mem[ 456] = 12'd0164; table_mem[ 457] = 12'd0161; table_mem[ 458] = 12'd0158; table_mem[ 459] = 12'd0155;
    table_mem[ 460] = 12'd0152; table_mem[ 461] = 12'd0148; table_mem[ 462] = 12'd0145; table_mem[ 463] = 12'd0142;
    table_mem[ 464] = 12'd0139; table_mem[ 465] = 12'd0136; table_mem[ 466] = 12'd0133; table_mem[ 467] = 12'd0130;
    table_mem[ 468] = 12'd0126; table_mem[ 469] = 12'd0123; table_mem[ 470] = 12'd0120; table_mem[ 471] = 12'd0117;
    table_mem[ 472] = 12'd0114; table_mem[ 473] = 12'd0111; table_mem[ 474] = 12'd0108; table_mem[ 475] = 12'd0105;
    table_mem[ 476] = 12'd0102; table_mem[ 477] = 12'd0099; table_mem[ 478] = 12'd0096; table_mem[ 479] = 12'd0093;
    table_mem[ 480] = 12'd0090; table_mem[ 481] = 12'd0087; table_mem[ 482] = 12'd0084; table_mem[ 483] = 12'd0081;
    table_mem[ 484] = 12'd0078; table_mem[ 485] = 12'd0075; table_mem[ 486] = 12'd0072; table_mem[ 487] = 12'd0069;
    table_mem[ 488] = 12'd0066; table_mem[ 489] = 12'd0063; table_mem[ 490] = 12'd0060; table_mem[ 491] = 12'd0057;
    table_mem[ 492] = 12'd0054; table_mem[ 493] = 12'd0051; table_mem[ 494] = 12'd0048; table_mem[ 495] = 12'd0045;
    table_mem[ 496] = 12'd0042; table_mem[ 497] = 12'd0040; table_mem[ 498] = 12'd0037; table_mem[ 499] = 12'd0034;
    table_mem[ 500] = 12'd0031; table_mem[ 501] = 12'd0028; table_mem[ 502] = 12'd0025; table_mem[ 503] = 12'd0022;
    table_mem[ 504] = 12'd0020; table_mem[ 505] = 12'd0017; table_mem[ 506] = 12'd0014; table_mem[ 507] = 12'd0011;
    table_mem[ 508] = 12'd0008; table_mem[ 509] = 12'd0006; table_mem[ 510] = 12'd0003; table_mem[ 511] = 12'd0000;
end

always @(posedge clk) if( cen ) begin
    logsin <= table_mem[{ 2'b00, logsin_addr }];
    exp    <= table_mem[{ 2'b01, exp_addr }][9:0];
end

endmodule
