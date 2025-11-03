`include "structs.svh"

module top(
    input  network_headers_ipv4_t inp_net_header,
    output network_headers_ipv4_t out_net_header
);

typedef logic [15:0] ip4_check_sum_t;
typedef logic [19:0] ip4_check_partial_sum_t;

ipv4_header_t inp_ipv4_header;
ipv4_header_t out_ipv4_header;

ip4_check_partial_sum_t psum;
ip4_check_sum_t csum;

assign inp_ipv4_header = inp_net_header.ip_v4_header;
assign out_net_header.ip_v4_header = out_ipv4_header;
assign out_net_header.ether_header = inp_net_header.ether_header;

assign out_net_header.udp_header.checksum = '0;
assign out_net_header.udp_header.src_port = inp_net_header.udp_header.src_port;
assign out_net_header.udp_header.dst_port = inp_net_header.udp_header.dst_port;
assign out_net_header.udp_header.length   = inp_net_header.udp_header.length;

assign psum = '0;
assign csum = '0;

assign out_ipv4_header.version_ihl    = inp_ipv4_header.version_ihl;
assign out_ipv4_header.dscp_ecn       = inp_ipv4_header.dscp_ecn;
assign out_ipv4_header.total_length   = inp_ipv4_header.total_length;
assign out_ipv4_header.identification = inp_ipv4_header.identification;
assign out_ipv4_header.flags_frag_off = inp_ipv4_header.flags_frag_off;
assign out_ipv4_header.ttl            = inp_ipv4_header.ttl;
assign out_ipv4_header.protocol       = inp_ipv4_header.protocol;
assign out_ipv4_header.header_chk_sum = csum == 16'hFFFF ? csum : ~csum;
assign out_ipv4_header.src_addr       = inp_ipv4_header.src_addr;
assign out_ipv4_header.dst_addr       = inp_ipv4_header.dst_addr;

endmodule : top
