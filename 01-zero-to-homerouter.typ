// Get Polylux from the official package repository
// #import "@preview/polylux:0.4.0": *
#import "@preview/rectangles-polylux:0.1.0": *

#show: rectangles-theme.with(
  aspect-ratio: "16-9", // "4-3" and "16-9" are supported.
  title: [From zero to home router],
  subtitle: [Exploring high-level concept of how routers work through a hands-on lab],
  authors: [Justin Scaffidi], // You can also pass an array if you have multiple authors.
  date: datetime.today().display(),
  short-title: [From zero to home router], // The title that is displayed in the footer. Defaults to `[#title – #subtitle]`.
  short-authors: [jscaffidi], // The authors that are displayed in the footer. Defaults to authors, possibly connected with commas.
  accent-fill-color: rgb("#008ccc"), // The color of the slide decoration.
  accent-text-color: none, // The color of the text on the decoration. Defaults to black or white, depending on `accent-fill-color`.
)
#show link: underline

// #set text(size: 18pt, font: "Noto Sans")

#slide[
  #align(center)[
    *Before we start, please connect to this wifi network*

    _On your laptop please BTW_
  ]
  - SSID: `uocslub-wifi`
  - Password: `screw OSI`

  Also please make sure you have *putty* installed

  The slide sources are available at github.com/uocsclub/zero-to-homerouter

  This PDF is available at https://talks.uocsclub.net
]

#title-slide()

#outline-slide()

#slide(title: "DISCLAIMER")[
  #align(center)[
    #strong[

      Networking is very finicky and things can easily break

      Futhermore we are using a very finicky piece of software for running the lab. 

      Things may only work for me, that's expected

      Things may break, you may get stuck, that's expected. 

      It is important that you let me know so I can get you unstuck

    ]

    #linebreak()
    Let's get started!
  ]
]

#slide(title: "The dreaded OSI model", new-section: "Theory")[
  #block(width: 100%)[
  #table(
    columns: (1fr, auto),
    stroke: none,
    text[There are many criticisms of the OSI model, however understanding the first 3 layers is going to be crucial for this presentation],
    align(right)[#image("OSI.jpg", height: 130%)]
  )
  ]
]

#slide(title: "The Physical layer")[
  #block(width: 100%)[
  #table(
    columns: (1fr, auto),
    stroke: none,
    [
      The cable/fiber/Wireless signal you're using for communicating
    ],
    align(right)[#image("OSI.jpg", height: 130%)]
  )
  ]
]

#slide(title: "The Data link layer")[
  #block(width: 100%)[
  #table(
    columns: (1fr, auto),
    stroke: none,
    [
      *Yes, ethernet is not just the cable*

      Ethernet dataframes operate on source and destination MAC addresses

      Mac: Physical address of your network card, typically unchangable and manufacturer defined. 

      Format: `DE:AD:BE:EF:19:19`

      Dataframe: 

      #image("ethernet-frame.png", width: 100%)
    ],
    align(right)[#image("OSI.jpg", height: 130%)]
  )
  ]
]

#slide(title: "The Network layer")[
  #block(width: 100%)[
  #table(
    columns: (1fr, auto),
    stroke: none,
    [
      *This is where your IP resides*

      This is where you get into different networks and being able to talk between those networks.

      Layer 2 only deals with local transit, layer 3 allows you to talk to others

      #image("packet-layers.png", width: 100%)
    ],
    align(right)[#image("OSI.jpg", height: 130%)]
  )
  ]
]

#slide(title: "Understanding IPs",new-section: "What even is an IP?")[
  An ip is a representation of a 32bit integer, split into its 4 individual bytes:

  #table(
    columns: (1.7fr, 1fr),
    stroke: none,
    align: center,
    align(top, table(
      columns: (1.5fr, 1fr, 1fr, 1fr, 1fr),
      align: center,
      stroke: none,
      row-gutter: 10%,
      align(left + horizon)[32bit], table.cell(colspan: 4,)[11000000101010000000000000000001],
      align(left + horizon)[4x8bit], [11000000],[10101000],[00000000],[00000001],
      align(left + horizon)[IP],text(fill: orange, size: 32pt)[192],text(fill: orange, size: 32pt)[168],text(fill: orange, size: 32pt)[0],text(fill: orange, size: 32pt)[1],
    )),
    image("binary.png", width: 100%)
  )
]

#slide(title: "How IPs relate to eachother")[
  You often see an ip written as the following `192.168.0.1/24`.

  What is that /24?

  #table(
    columns: (1.7fr, 1fr),
    stroke: none,
    align: center,
    align(top, table(
      columns: (1.5fr, 1fr, 1fr, 1fr, 1fr),
      align: center,
      stroke: none,
      row-gutter: 2%,
      align(left + horizon)[IP],text(fill: orange, size: 32pt)[192],text(fill: orange, size: 32pt)[168],text(fill: orange, size: 32pt)[0],text(fill: orange, size: 32pt)[1],
      align(left + horizon)[4x8bit], text(fill: green)[11000000],text(fill: green)[10101000],text(fill: green)[00000000],[00000001],
      align(left + horizon)[24bit subnet], text(fill: green)[11111111],text(fill: green)[11111111],text(fill: green)[11111111],text(fill: red)[00000000],
      align(left + horizon)[Network], text(fill: green)[11000000],text(fill: green)[10101000],text(fill: green)[00000000],[00000000],
      align(left + horizon)[Network],text(fill: orange, size: 32pt)[192],text(fill: orange, size: 32pt)[168],text(fill: orange, size: 32pt)[0],text(fill: orange, size: 32pt)[0],
    )),
    image("binary.png", width: 100%)
  )

  Effective IP range of *192.168.0.1* to *192.168.0.254* (first and last are reserved)
]

#slide(title: "Exercise")[
  #align(center)[

    What is the network address for `192.168.3.19/16`?

    Can it ping `192.168.10.3/16`?

    How many useable addresses are on the network?

    What is the subnet mask in IP form?
  ]
]

#slide(title: "Answers")[
  #table(
    columns: (1.8fr, 1fr),
    stroke: none, 
    align(left)[
      What is the network address for `192.168.3.19/16`? 

      Can it ping `192.168.10.3/16`?

      How many useable addresses are on the network?

      What is the subnet mask in IP form?
    ],
    align(right)[
      #strong[
        192.168.0.0/16

        Yes it can ping

        $(256*256) - 2$ or $2^16 - 2$

        255.255.0.0
      ]
    ])
]

#slide(title: "Important ranges to memorize")[
  #table(
    columns: (1fr, 1fr),
    stroke: (_, y) => ( if y > 0 { (top: 0.6pt) }),
    align: (x, y) => (
      if x == 0 {left}
      else {right}
    ),
    table.header[#strong[IP]][#strong[USE]],
    [127.0.0.0/8], [Loopback addresses],
    [192.168.0.0/16, 10.0.0.0/8, 172.16.0.0/12], [Private ranges],
    [100.64.0.0/10], [For between ISPs and customers],
    [0.0.0.0/8], [Reserved for some local stuff],
    [255.255.255.255/32], [Reserved broadcast address],
  )

  There are more ranges, however, the first 2 rows are the most important to know
]

#slide()[
  #align(center, image("ipv6.png", height: 70%))

  Same thing concept as IPv4, but bigger and more annoying.

  We won't go over them in this talk
]

#slide(title: "Let's start labbing!", new-section: "Playing with layer 2")[
  Again, ensure you're connected to the proper wifi
  - SSID: `uocslab-wifi`
  - Password: `screw OSI`

  Then visit this ip:
  #link("http://192.168.30.15:3080") (make sure it's not https) 

  _safari might cause issues, use firefox or chrome_
]

#slide(title: "New project")[
  #table(columns: 2,
    stroke: none,
    [
    Create a new project and arrange devices in this configuration

    The specific ethernet interfaces do not matter

    You can then turn them on and we can test some stuff
  ],
    align(right)[
      #image("setup1.png", height: 70%)
    ]
  )
]

#slide(title: "Configuring the VPCs")[
  #table(columns: (auto, 1fr, 1fr),
    column-gutter: 5%,
    stroke: none,
    [*VPC1*],
    [ 
      Open a web console on VPC1 and give it an ip

    ],
    [
      `ip 192.168.0.1/24`

      #image("setup1_vpc1_ip.png", width: 100%),
    ],
    [*VPC2*],
    [ 
      Open a web console on VPC2 and give it an ip

    ],
    [
      `ip 192.168.0.2/24`

    #image("setup1_vpc2_ip.png", width: 100%)
  ]
  )

  Try pinging VPC2 from VPC1

]

#slide(title: "Adding a 3rd VPC")[
  Let's add a 3rd VPC outside the IP range and see how it behaves
  #table(columns: (auto, 1fr, 1fr),
    column-gutter: 5%,
    stroke: none,
    [*VPC3*],
    [ 
      Open a web console on VPC3 and give it an ip

    ],
    [
      `ip 192.168.1.1/24`
    #image("setup1_vpc3_ip.png", width: 100%)
  ]
  )
  Try pinging VPC1 or VPC2 from VPC3
]

#slide(title: "ARP?")[
  #table(columns: (auto, 1fr, 1fr),
    column-gutter: 5%,
    stroke: none,
    [*VPC1*],
    [ 
    Take a look at the ARP table to see what's going on
    ],
    [
    `show arp`
    #image("arp_vpc1.png", width: 100%)
  ]
  )

  *Presenter*: _Clear the arp table, open wireshark and send your ping request again._
  #image("arp_pcap.png", width: 100%)

  _What does this tell you?_

  _If it was a real switch, what would be in its ARP table?_
]

#slide(title: "Moving on to layer 3", new-section: "Building the router")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [ 
      Let's get rid of this cheap switch and install a nice shiny router (Mikrotik CHR). 

      Connect the VPCs to ports 2,3,4 and connect port 1 to a new device called "cloud"

      Open up putty so we can connect to the new device
    ],
    image("router_gns3_setup.png", height: 100%)
  )
]

#slide(title: "Connecting to the router")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [ 
      Look at the right of the GNS3 web interface, you will see a telnet IP and port for the router. Enter them into putty and connect.

      - Username: admin
      - No passowrd

      You will need to accept the license, then ctrl+c the prompt to change the password
    ],

    image("telnet_connect.png", width: 100%)
  )
]

#slide(title: "Removing the one pesky config it comes with")[
  For some reason, the image comes with a DHCP client on ether1. We want that, but later, so we will remove it now so you can learn about it later.

  You can remove it with `/ip/dhcp-client/remove ether1` (tab is your best friend here)

  
  #align(bottom, image("remove_dhcp_client.png", width: 100%))
]

#slide(title: "Let's get it talking to the VPCs")[
  Try pinging from VPC1 to VPC2, see what happens. 

  _Why is that?_

  Let's add IPs on the router interface so the VPCs can talk

  #align(horizon, image("router_vpc_addresses.png", width: 100%))

  Try pinging the router from VPC1, what about from VPC2. Try pinging between VPC1 and VPC2.

  _Why is that?_

  *Presenter*: _Open wireshark and see what happens on the other line_
]

#slide(title: "Let's bring a switch back")[

  Let's remove the ip addresses on ether 2 and 3, and create a bridge.

  We will then add these interfaces to the bridge.

  #image("tik_add_bridge.png", width: 100%)

  Can VPC1 ping VPC2? 
]

#slide()[
  You might have noticed we are lacking an ip on our bridge, let's solve that now. 

  #image("bridge_ip.png", width: 100%)

  _Now can VPC1 and VPC2 ping the router?_

  _What about pinging VPC3? What do you think is missing?_

  _Is this a VPC or router issue?_
]


#slide(title: "Let's fix the VPC")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [ 
      VPCs 1 and 2 cannot talk to VPC3 since they are on different networks

      That is exactly what a router is for, "routing" from one network to another

      Let's tell our VPC1 to use it to access other networks by setting the gateway (default route)

      _Does this fix it?_
    ],

    [

    `ip 192.168.0.1/24 192.168.0.101`
    #image("vpc_gateway.png", width: 100%)
  ]
    
  )
]

#slide(title: "Getting our first inter-network communication")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [ 
      Let's add the missing gateway in VPC3 so we can finally talk between networks

      Finally now, does everything work?
    ],

    [

    `ip 192.168.1.1/24 192.168.1.101`
    #image("vpc3_gateway.png", width: 100%)
  ]
    
  )
]

#slide(title: "Wow that was tedious", new-section: "Automating IPs")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [ 
    That was so tedious though... 

    I don't have to do this on my computer.

    Surely there is some way to automate this

    Maybe there is some sort of 

    #strong[D]ynamic #strong[H]ost #strong[C]onfiguration #strong[P]rotocol we can use...
  ],
  [ ]
  )
]

#slide(title: "Oh wow... How convenient")[
  #align(center, image("dhcp.png", height: 100%))
]


#slide(title: "Let's setup DHCP")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [ 
      DHCP has a client/server model.
    
      There is a server provisioning IPs, and the clients run on your devices and receive them.

      Let's create a server on the router so our VPCs can get IPs

      We will leave VPC3 with a static IP
  ],
  [ 
    `/ip/dhcp-server-setup`
    #image("dhcp_server_setup.png", width: 100%)
  ]
  )
]

#slide(title: "Obtaining IPs", )[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [ 
    We can easily get dhcp provisioning on our VPCs using the `dhcp` command

    If we see DORA we are good, if it freezes halfway, we have some debugging to do

    _Let's make sure everyone still pings eachother_
  ],
  [ 
    `dhcp`
    #image("vpc1_dhcp.png", width: 100%)
    `dhcp`
    #image("vpc2_dhcp.png", width: 100%)
  ]
  )
]

#slide(title: "What about that DHCP-client we deleted?", new-section: "Connecting to the internet")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [
    You are correct, we will need to bring that back. 

    You now know what it does so we are allowed to use it.

    We can add it back and then see that we have received an IP.

    This IP comes from DHCP server on the router you're all connected to for this lab!

    This means you can ping it from your own laptop.
  ],
    [ 
      `/ip/dhcp-client/add interface=ether1`
      #image("tik_dhcp_client_add.png", width: 100%)
      `ping <ip>`
      #image("ping_from_host.png", width: 100%)
    ]
  )
]

#slide(title: "Do we have internet now?")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [
    Let's try!

    Let's see if our virtual router can ping our physical router?

    Can it ping 1.1.1.1 (cloudflare)?
  ],
    [ 
      `ping 192.168.30.1`
      #image("router_ping_router.png", width: 100%)
      `ping 1.1.1.1`
      #image("router_ping_cloudflare.png", width: 100%)
    ]
  )
]

#slide(title: "How does the router know where to route stuff")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [
    Let's take a look at the routing table and see where packets get sent
    
    We can see the entries it discovered from the ip addresses on the interfaces

    We can also see the gateway (`0.0.0.0`) that was populated from the dhcp-client
  ],
    [ 
    `/ip/route/print`

    #image("routing_table.png")
  ]
  )
]

#slide(title: "Can our clients ping that stuff?")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [
    Let's try!

    Let's see if our VPC can ping our physical router?

    Can it ping 1.1.1.1 (cloudflare)?

    _uhmm_
  ],
    [ 
      `ping 192.168.30.1`
      #image("vpc_ping_router.png", width: 100%)
      `ping 1.1.1.1`
      #image("vpc_ping_cloudflare.png", width: 100%)
    ]
  )
]

#slide(title: "Maybe things are not quite so simple")[
  #align(center)[
    _Presenter, open wireshark_

    Let's try pinging again, see what goes on the network!

    #image("no_nat_pcap.png", width: 100%)

    So there definitely are packets going out to the real router, but nothing coming back...

    _Why is that?_
  ]
]

#slide(title: "The answer is NAT")[
  #align(center)[

    The real router doesn't know where to find `192.168.0.0/24`, so it sends the packet to it's own gateway, instead of back to our virtual router

    NAT fixes this by allowing us to hide IPs behind a public facing one (among other things)

    #image("nat.png", height: 60%)
  ]
]

#slide(title: "Simple one line fix")[
  #align(center)[
    Let's type the magic line that fixes it for our router

    The action is called "IP masquerading", where our virtual router puts its
    IP as the source IP so it can send the packet on our behalf, then it will
    send it back to us by fixing the proper destination address on the reply

    `/ip/firewall/nat/add chain=srcnat action=masquerade`
    #image("add_nat.png", width: 100%)
  ]
]

#slide(title: "Third times the charm")[
  #align(center)[
    #image("ping_with_nat.png", width: 80%)
    Nice
  ]
]

#slide(title: "Is it always necessary")[
  #align(center)[
  ]

  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [
    No, if your device knows where to go, it should just work

    _Presenter, add a static route on your laptop_

    The presenter should now be able to ping the VPCs
  ],
    [ 
    `sudo ip route add 192.168.0.0/24 via <router-ip>`
    #image("laptop_static_route.png")
    ]
  )
]

#slide(title: "What was that... a route?")[
  #align(center)[
  ]

  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [
    We saw the concept of a default route (gateway).

    There also exists a more general concept of routes where you indicate how to reach specific networks

    We can see the routing table in our main router like this

    Routes can be set manually or automatically
  ],
    [ 
    `/ip/route/print`
    #image("ip_route_tik.png")
    ]
  )
]

#slide(title: "Dynamic routing")[
  #align(center)[
  ]

  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [
    There are more advanced automatic routing protocols such as *OSPF* or *BGP*

    Those are beyond the scope of this presentation.

    Fun fact: *BGP* caused the 2021 Facebook outage

  ],
    [ 
    #image("bgp_ospf.png")
    ]
  )
]

#slide(title: "But I don't want my network to be open", new-section: "Firewall")[
  #table(columns: 2,
    column-gutter: 5%,
    stroke: none,
    [
      You don't want just anyone to be able to access the devices on your home network

      To get some form of isolation, you will need a firewall

      Let's go through the important default rules that might ship with your router
    ],
    [ 
      #image("firewall_chain.png")
    ]
  )
]

#let rule(body) = {
  align(center, box(stroke: orange, inset: (top: 8pt, bottom: 8pt), width: 100%, text(raw(body))))
}

#slide(title: "Rule 1")[
  #rule("add action=accept chain=input connection-state=established,related,untracked")

  #linebreak()

  This allows existing connections to keep talking on the open socket.

  This is important because later we will block incoming connections
]

#slide(title: "Rule 2")[
  #rule("add action=drop chain=input connection-state=invalid")

  #linebreak()

  You don't want to handle input to closed sockets, you should drop those
]



#slide(title: "Rule 3")[
  #rule("add action=accept chain=input protocol=icmp")

  #linebreak()

  Allow the router to be pinged. This is useful if you want to know if your device is up.

  Some people prefer to have this off (cough\* microsoft)

  This is necessary since again, we'll turn off input later
]

#slide(title: "Rule 4")[
  #rule("add action=drop chain=input in-interface=!bridge1")

  #linebreak()

  Block the input chain to users on the local network only

  This prevents external bad actors from trying to login and change settings

  This should disallow your laptop from accessing the routers web interface
]

#slide(title: "Rules 5 and 6")[
  #rule("add action=accept chain=forward connection-state=established,related,untracked")
  #rule("add action=drop chain=forward connection-state=invalid")

  #linebreak()

  Same as rules 1 and 2 but for forwarding. 

  This is because we're going to once again restrict traffic to local only
]

#slide(title: "Rule 7")[
  #rule("add action=drop chain=forward connection-state=new in-interface=!bridge1 connection-nat-state=!dstnat")

  #linebreak()

  This stops external devices from trying to use the router to route to local devices

  Now the static route demo should no longer work

  That final filter is to allow port-forwarding (which is a form of NAT btw)
]

#slide(title: "We made it")[
  #align(center)[

    #linebreak()
    #linebreak()
    That was a lot, but we made it!

    We now understand the fundamental inner-workings of your typical home router. 

    #linebreak()

    #image("inner_peace.jpg", height: 60%)
  ]
]

#slide(title: "Recap")[
  #align(left)[
    We started with *MAC* addresses, *IPs* how they are split into networks

    Next, we saw basic how *switches* work and *ARP* tables

    Next, we went over how *routers* bridge networks

    We also saw how *routing tables* work

    We then saw how to dynamically dispatch IPs with *DHCP*

    Then we saw how to hide ourselves behind a *public facing IP*

    Finally we setup a basic *firewall* to isolate our LAN
  ]
]
