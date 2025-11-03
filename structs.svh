`ifndef __STRUCTS_INCLUDE_GUARD__
`define __STRUCTS_INCLUDE_GUARD__

typedef struct packed {
    logic unsigned [15:0]            dst_mac_0;
    logic unsigned [15:0]            dst_mac_1;
    logic unsigned [15:0]            dst_mac_2;
    logic unsigned [15:0]            src_mac_0;
    logic unsigned [15:0]            src_mac_1;
    logic unsigned [15:0]            src_mac_2;
    logic unsigned [15:0]            ether_type;
} ether_frame_header_t;

typedef struct packed {
    logic unsigned [7:0]             version_ihl;
    logic unsigned [7:0]             dscp_ecn;
    logic unsigned [15:0]            total_length;
    logic unsigned [15:0]            identification;
    logic unsigned [15:0]            flags_frag_off;
    logic unsigned [7:0]             ttl;
    logic unsigned [7:0]             protocol;
    logic unsigned [15:0]            header_chk_sum;
    logic unsigned [31:0]            src_addr;
    logic unsigned [31:0]            dst_addr;
} ipv4_header_t;

typedef struct packed {
    logic unsigned [15:0]            src_port;
    logic unsigned [15:0]            dst_port;
    logic unsigned [15:0]            length;
    logic unsigned [15:0]            checksum;
} udp_header_t;

typedef struct packed {
    ether_frame_header_t             ether_header;
    ipv4_header_t                    ip_v4_header;
    udp_header_t                     udp_header;
} network_headers_ipv4_t;

`endif
