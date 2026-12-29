Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5483A606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NO6kDQjI;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MDPHxkUg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00AA2405AE;
	Tue, 29 Dec 2026 22:39:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yN7QZk_Geo5I; Tue, 29 Dec 2026 22:39:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A280D40598
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583978;
	b=d0mvEoNWZiOtW7h/XAOrHNjwnjQXQxbyszPMKKf5RKIJ2dyYtWRymclKnHbb47aZIT1P
	 VX9hQXHpiBzS5a/tN/ProNiai90EceATC5j85fM6dElXz2jLX9nXaUQItARJ0O6hrdTR2
	 VCyR7ok2RdgNvwrH2bUZSjJWIEI4NmlXqkFPrbE6/IA3RMOKjAwwUzxgZre4lVPyLfA4D
	 5m4oUvCmEseaXViUwnz6NnRv1x42NR7xYZchJI01EJDwcxoAwB3+HXkNShVX5OphizXEQ
	 TNLRyk9OrCoU+iud204hWs0uwK/l+eaECn8zN/DTV1Re2GpI5R8yUtu/317ib6rNTgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=4T5s8b4Y8YiPb1PTZbDliCXRUk71Tog57N9eDpdrg28=;
	b=G6HvhgvfuR0XGKy/CQn7CAAnCjWKddbx4W+pkFNkECBVXif/9GnBV8ElUAMMxd+spIze
	 nkjItJQdrzTalHSjU2A8g+Q9MiuzYi8wEnsB16q+qbwpBHlB/CtrzOPel71bBkpwUNQLs
	 fhNqgBs4qISQHFtjnzCFdSrG0A6spaR9HFoML4Nl6a86OoRo5idr90mDwCwYpUYvYkgoD
	 tsUbv0s2mgMv49EMchx1z2fsggAsO8dV+tKD0Z5EDWGaeh646tF42+ZW5y0pfOrZ6a71S
	 HT4sDPhA6E/WWdJeO5V114qPDsIWOLU69MllHV99kKutxqWIFpiU/nIDfibKEK2A22g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583978;
	bh=4T5s8b4Y8YiPb1PTZbDliCXRUk71Tog57N9eDpdrg28=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NO6kDQjIm+DjeSEBE1wTIMx5TQS5dK0taToa9OFLSKJ9IN3lmW/U0Gap5b97cyDcW
	 /fFHYxyuCvL8FPc3LCJwWbYPMDXVmBDT3oVW64VqtI4gQSKHGxmKrDukyBrUOHq6R7
	 NMEvY3GId8J+ZBK9YG0cxVr/QITIjQmmeF8Ur2cPX6ioKSuH3u0DkZ1viuAnOk4rXq
	 4Xr7hv6G0OULAMLSyeZ6dbpCu1X6VWxCRp2Tm2dCmYXQUARKMlDoXzBjaTsaOXi+Zr
	 aPPg4HqGPNoGB2WnaEz1IMd3KLG8uIzZXWBITH+mDY8woSrGZlt4cSHmF+y1EkGY2p
	 kvhXvK0I3TOgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A280D40598;
	Tue, 29 Dec 2026 22:39:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DD8E9760
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C3A1F40127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PAF0-Mo58iM9 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 86CF040087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=MDPHxkUg
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com
 [IPv6:2607:f8b0:4864:20::102d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 86CF040087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:34 +0000 (UTC)
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3bc3322c126so1572665a91.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583974; x=1799188774;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4T5s8b4Y8YiPb1PTZbDliCXRUk71Tog57N9eDpdrg28=;
 b=MDPHxkUgUhBPY7sf17RvBDmA9xJyDI5RBAr4JDbOMQbOBDSvH32g2PLbxsr58PdDg1
 u94BEUfg+gbt7gEOeNEdZ5cS7FWSJL98rIXH65/EFfXkYaLaegj1LAXhfXqRzck9LmJv
 Ghl0vx+NvoLur4K1k6VFQcmsxuogcaKbGcUdUKfFUpoiTzWbLm8bBR7D4VZ6kpURwN1j
 xfr4PHuHXMPDlrw0fZ9mBpe0LDsiAU/ANjaqwLiyy8n2rXUWj6fDlxh7DrV6p8hgK30Y
 QxpnlfgrCyYRZX6aI7dwFZSNy7PI+K7zA3BXR24c4tssyhKk2DpAsMQCU843I2WYUV/l
 wAqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583974; x=1799188774;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4T5s8b4Y8YiPb1PTZbDliCXRUk71Tog57N9eDpdrg28=;
 b=k1Ce1ftyy3VXQJ1Y+fdGIaVfqkhK9cYxPvajVj7a7eYHv+4Svmg2JCWREVhh6nLRFD
 KA7T9UhGBkoNWHok0fuLaorKljd7llC4mvGIxV8qX7JiFVOE7xXvuoWUpbS+uHVVj3gM
 gkLYneHYAV4oIKSR4VzlLIYoPvUxVUplTu4wiV+SoVPsKOvG0nQqWRZv0n/uo3Lddpqn
 E2f4jHwShTHD5wFLlZOUL1ifad6EO4i+6S0+9O4HjfEbdr0clrSHzcZ6U4YA9E6a/5U2
 9kADSu3KcyhSCjRezWDEQU8TwpTKMXxzMgdrJ3zLRYSi5Ein/CHjL2wbzIQpN1LllHoM
 hb6A==
X-Gm-Message-State: AB4q+uHX52zh+8e2J9cDgdmGvypJ0cPoDCCQKFUBejiFq2NFA/rOYLdh
 Eq9DlRE2aHmORk2CBwksAkw3tsg4mpC7yeUjmmb5d2q2jQl0L/hSjFTSh62zoF9AAok=
X-Gm-Gg: AZFdTZeVv1lxtUO4elOdjT6PJYIF2uTinrP7J4NyxoWT3uj7+mA37KPiovdx5cle3GW
 y2SDvH7Sszvmd3XnK3qDT9GSt3c3NzGdrPzaKzh6gbWDT1kqbc72CUNW0pvX9HRZWpft0Fiugbn
 8UXI86fAiWsR7a4lBxXYE+St1gYHZzDf4IFygcZMbw8zqBxJRGB6XQUvNfk0f7+tR555sTLiOA2
 JqUFWgbvtYtGL4BXYdecL9/U+s1W6D1oCStA/vTxA4+3nqlUPuSLIEEN7+mfQrqPva/tEKnwtU2
 yV9Am4DtydzOSzmbF7RPOmGHRHYjKbtUGI9eg4oVP0kH8fLeLooHOl6IeyF5CxSHtyEEzs1lIIz
 Z/hxOvl+mqOIiYnYDO2rfbkJhEF+z4EFb97edcqIbzsRB907yLwzNc0bph+T8BUGTX484ILt22q
 cCaeSJGunjgmxqykwCY6FFsG4a7eS/5ivmCec4kn6tukYtr4CpTGZQrEjTLrej1d0iCHcqZT2yo
 ziGH01UBAjqCOM4+w/9NGQvjCKWcQHBJdb32HrJijF+AqK6Jve+ubtdm3zgKzXTvr/hCgYC7e5/
 7MwwDB9ND3h4t156JiC8M0F1uv4Ypkjfl9JhBnyxY75k508bsnVBPIv0p4TDP5WZ2Ts9RC/YsgO
 2rEJ9H+oelEzWHS9IGGZ/y+caUaLWOb0=
X-Received: by 2002:a17:90a:d890:b0:3b9:7f98:ba1f with SMTP id
 98e67ed59e1d1-3bbbb8dd4f5mr19484639a91.52.1798583974227; 
 Tue, 29 Dec 2026 14:39:34 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Subject: [PATCH RFC next 00/10] bootstd: network boot using several
 Ethernet ports at once
Date: Tue, 29 Dec 2026 14:39:30 -0800
Message-Id: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKM2NGsC/x2MQQqAIBAAvxJ7TlAJo65BD+gaHVK32ouGSgTS3
 7OOMzCTIWIgjNBXGQJeFMm7AqKuwByr25GRLQySSyWkaJj2PsVkmT3MqVjXWc55i0pLhNKcATe
 6/98M0zh8zuGdYHmeF7bQqTlsAAAA
X-Change-ID: 20261214-bootstd-dhcp6-99d0007e6b2e
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>, 
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>, 
 Yuxiao Zhang <yuxiaozhang@google.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Peng Fan <peng.fan@nxp.com>, 
 Vincent Jardin <vjardin@free.fr>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Denis Mukhin <dmukhin@ford.com>, Alexander Koch <akoch@initse.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We would like to move a multi-port server board from a custom boot
command to standard boot. I'm looking for some consensus on an
upstreamable approach to our desired functionality:

1. Interfaces must link up in parallel; some of the PHYs take a few
   seconds to link up and this slows down our boot process otherwise.
   Multiplexing the link up is sufficient.
2. We must be able to multiplex DHCP requests and responses such that
   all of the interfaces have outstanding requests at the same time. We
   need to allow sufficient time for responses, but we don't want to
   iterate over 3-4 interfaces serially.

To make our original intent and trade-offs concrete, patch 4 is our
existing downstream "netboot" command (using the per-device halt and
re-entrancy helpers in patches 1 to 3). Patch 5 is a standalone bootstd
bugfix that can be taken independently. Patches 6 to 10 then show how
we reproduced parallel multi-port IPv6 network boot in standard boot. I
do not expect patch 4 to be merged, and I expect the bootstd design to
change based on feedback.

Boot requirements
-----------------

The target is a server board with multiple Ethernet interfaces. On
every power-up, U-Boot runs the DHCP netboot process first. If no
netboot image is provided, it attempts to boot from disk.

- The network is IPv6-only. The default route comes from a router
  advertisement.
- DHCPv6 provides the address and, when a network boot image is
  provided, a boot file URL (RFC 5970, option 59) pointing to an HTTP
  UEFI image.
- When no netboot image is provided, no DHCPv6 server answers or no
  boot file URL is returned.
- Any port may carry the boot network, and unconnected ports are
  common.
- Links are not up yet when autoboot finishes, and some PHYs take
  several seconds to negotiate link.
- Both outcomes are time-critical, so every wait must be bounded.

Original approach: downstream netboot command (patches 1 to 4)
--------------------------------------------------------------

Downstream we carry a 280-line "netboot" command (patch 4):

   bootcmd=netboot eth0 eth1 eth2 || run diskboot || reset

It spawns one cooperative uthread per listed port to bring links up
concurrently up to a shared timeout, using eth_halt_udev() (patch 1)
and a per-device re-entrancy guard (patch 3) so concurrent drivers do
not interfere with ethact or re-enter start()/stop(). As soon as any
port has link, netboot runs DHCPv6, HTTP download, and bootefi on it
while other ports keep polling in the background. Workers are drained
before bootefi and respawned if bootefi fails with time remaining.

Reproducing this in standard boot (patches 5 to 10)
---------------------------------------------------

Standard boot normally scans Ethernet bootdevs once in fixed order and
never waits for slow links. Waiting sequentially per port is also
unusable because one unconnected port would burn the entire timeout
before a connected port after it is tried.

The bootstd prototype is split into four pieces:

1. Standalone uclass flag bugfix (patch 5):
   - Preserve iter->method_flags when advancing across devices in one
     uclass (previously cleared to 0 after the first device).

2. Per-device pinning and DHCPv6 bootflow support (patches 6 to 8):
   - Pin the bootdev's own Ethernet device and set ethrotate=no across
     bootmeth_read_bootflow() (patch 6), preventing eth_init() and
     net_start_again() from silently rotating to another interface.
   - Add stack-neutral dhcp6_run() (patch 7).
   - Add an unambiguous "dhcpv6" label (leaving "dhcp6" meaning "dhcp"
     on Ethernet device 6) wired into bootmeth_efi (patch 8). During
     scan, bootmeth_efi acquires the lease and records the option 59
     URL without writing into kernel_addr_r (so scanning multiple ports
     never clobbers a shared buffer). On boot, distro_efi_boot() pins
     the bootflow's Ethernet port, fetches the image, and runs it via
     efi_bootflow_run().

3. Minimal iterator revisit and cleanup hooks (patch 9):
   - Let a bootdev set ucp->again to be revisited after remaining
     devices in the same uclass, and add optional per-scan priv/cleanup
     hooks invoked by bootflow_iter_uninit().

4. Barrier-free parallel link discovery (patch 10):
   - Add CONFIG_BOOTDEV_ETH_LINK_TIMEOUT (default 0 outside sandbox)
     with discovery state scoped to struct bootflow_iter so repeated
     'bootflow scan' invocations each run fresh link discovery.
   - Check a single shared scan deadline before every eth_start_udev()
     call so expired ports never trigger extra start() attempts.
   - Under CONFIG_UTHREAD, run one cooperative worker per watched port
     with no round synchronization barrier: as soon as any port is
     ready, waiting ports return -EAGAIN and the ready port is scanned
     immediately while slower ports continue bringing up links in the
     background. Workers are always drained before returning a valid
     bootflow, on Ctrl-C, or in bootflow_iter_uninit(), and respawned
     if scanning continues within the deadline. Without CONFIG_UTHREAD,
     the same state machine polls round-robin.

Feedback welcome on the overall direction before we rework this into
mergeable patches, especially on whether parallel link discovery should
live in eth-uclass instead of adding revisit hooks to the generic
bootflow iterator (patch 9), and whether extending net/lwip/ to handle
multiple active netifs in one event loop is the right way to multiplex
DHCP across ports.

Related work
------------

Time bounds for DHCPv6 and HTTP wget were sent separately:

https://lore.kernel.org/u-boot/20261213-lwip-dhcp6-timeout-v1-1-7ffd3f00d0c8@wkennington.com/
https://lore.kernel.org/u-boot/20261213-lwip-wget-timeouts-v1-0-d2703271de50@wkennington.com/

Testing
-------

- Built with 0 warnings on sandbox (legacy) and sandbox64_lwip (with
  IPV6, CMD_DHCP6, CMD_PING6, CMD_WGET, CMD_NETBOOT, and both UTHREAD=y
  and UTHREAD=n), and passed all DM eth, bootdev, and lwIP bootflow
  tests across livetree and flat tree.
- New tests verify: per-device halt and re-entrancy guards; preserving
  method_flags across a uclass; ethact/ethrotate pinning and
  restoration; "dhcpv6" vs "dhcp6" label resolution; multi-interface
  deferred DHCPv6 scan/select/boot of helloworld.efi without buffer
  clobber; silent-first-port failover to helloworld.efi; late-link
  revisit and repeated 'bootflow scan' calls; pre-start deadline
  enforcement; barrier-free fast-port scanning while a slow port is
  still blocked in start() plus early-exit worker draining; and Ctrl-C
  cancellation.
- Existing bootstd tests requiring test/py disk images were not run.
- Verified parallel link discovery, DHCPv6 lease acquisition, repeated
  'bootflow scan', and disk boot fallback on multi-port test hardware.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
William A. Kennington III (10):
      net: eth-uclass: add eth_halt_udev()
      net: sandbox: allow tests to control start()
      net: eth-uclass: guard eth_start_udev() and eth_halt_udev() against re-entrancy
      cmd: add parallel multi-interface netboot command
      bootstd: keep method_flags across devices in a uclass
      bootstd: eth: select the bootdev's own device and disable rotation
      net: add dhcp6_run()
      bootstd: add a dhcpv6 label and defer DHCPv6 EFI downloads until boot
      bootstd: let a bootdev revisit and clean up per-scan state
      bootstd: eth: asynchronous parallel link discovery across ports

 MAINTAINERS                    |   1 +
 arch/sandbox/include/asm/eth.h |  18 ++
 boot/bootdev-uclass.c          |  11 +-
 boot/bootflow.c                |  59 ++++-
 boot/bootmeth_efi.c            | 123 +++++++++-
 boot/bootmeth_pxe.c            |   3 +-
 boot/bootmeth_script.c         |   3 +-
 cmd/Kconfig                    |   9 +
 cmd/Makefile                   |   1 +
 cmd/net.c                      |   4 +-
 cmd/netboot.c                  | 280 +++++++++++++++++++++++
 doc/usage/cmd/bootflow.rst     |  12 +
 drivers/net/sandbox.c          |  17 ++
 include/bootdev.h              |   6 +
 include/bootflow.h             |  15 ++
 include/net-common.h           |  37 +++
 net/Kconfig                    |  18 ++
 net/eth-uclass.c               |  38 +++-
 net/eth_bootdev.c              | 403 ++++++++++++++++++++++++++++++++-
 net/lwip/dhcp6.c               |   2 +-
 net/net-common.c               |  33 ++-
 test/boot/bootdev.c            | 497 +++++++++++++++++++++++++++++++++++++++++
 test/dm/eth.c                  | 104 +++++++++
 test/dm/lwip_ipv6.c            | 332 ++++++++++++++++++++++++++-
 24 files changed, 1984 insertions(+), 42 deletions(-)
---
base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
change-id: 20261214-bootstd-dhcp6-99d0007e6b2e

Thanks,
-- 
William A. Kennington III <william@wkennington.com>

