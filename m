Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669D3606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jxYR27Q2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gdk1pTd0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 405E96072F;
	Mon,  7 Dec 2026 17:10:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eYGOwKXi-FrB; Mon,  7 Dec 2026 17:10:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 433286070F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663436;
	b=oeHzYJRtLzYXjQfTI3h+TFKWrroqybEoRvZze5HU8Eit/A7BdDts/OA000QmVOYd62sa
	 z3H4pGBsS3YC8UdjBnYCDTClZdiIuFQ4GLmcH1BDGWQmJgFeORT1xnBN2WgNRxuA9El76
	 +3Hf7I9/cqlMLBZU3vvoPBpbrSga6CPs8Pza1Jhvqwq6vaCDNgU/mDYL0S6f/jjAGX7iG
	 tGJUVlwZ/fUtOGA/HZUU6PkSavTMiKenm7vE9o71rIdEu8/3oyLk+Lhwc9tHidKT6b/j0
	 6XCT/qU/wRLAM4ngPCnvON+klaLxm/oOObYC2swJGTEvvnEWGmi8NEBY4PA+20oaWkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663436;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=d0IQupabMRj5kyKy4v9LSD7xrUVlMklveIQI8X8ZPz4=;
	b=TxGBkybI0A6NhR41CsrjTap0zTw9Aziw3cQldhCtViM+4OA++Y2WXrYUuFhuB9nuVIog
	 1McZHB6dxZwynFB11CTdv404tFwneXChHSpzpb1lrnNlyo3mdhI9LpXuYDgSPkekABeq8
	 3cJYoWlNUig5eUZPG+AmACXt12BkR+yHozVGtb5jxkzEFT4HRxmshNeK3vdo0bxK2XX5Q
	 UcboDo5Ub76qkE6PVwSwhEMWdgnwPJFNxrgtXDYinU2HyA2fy+5cydnnKv9kYfaRVFpp0
	 56EmL56iSAh2TIgqpJT0VWkuEqXKOSpUoYtSR8IkGCwISYlT9pQrfbG/fW7LJBS+2zQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663436;
	bh=d0IQupabMRj5kyKy4v9LSD7xrUVlMklveIQI8X8ZPz4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jxYR27Q2FL7V6KbffqDsePWnk/E34OL69Z0w0MdLZG3kQkQyooNynrMW/yaHa0sfs
	 NlIwZ5ijt7P/65TWs4hpEuZsXN5PlLB/bQuc0hkUzQaB8v/gqJduZ8w7YxIdCry6WL
	 6SFeBEVap8lZnl5VA5+ABwUO32/n79I5n4STUwwzD8v6IzOgurOPRP5LiKSOnewOAt
	 659s84PXSXXp9dthhp+kzbN+mp0B6nVdkwogLi8h+BeiqtEFrlR1hNvozqyWm58hyY
	 v0jPVf5wgRc9IryVenVIHKOGnj8Iz8EI+0YZqVUs2TDz9+SORo8aAOmGmrSn1XG5hJ
	 hGha7bHgSov7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 433286070F;
	Mon,  7 Dec 2026 17:10:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C08E25C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4DFC740733
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oEV7aASJYjeE for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1EFDD406F6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Gdk1pTd0
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1EFDD406F6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:33 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so22153635e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663432; x=1797268232;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=d0IQupabMRj5kyKy4v9LSD7xrUVlMklveIQI8X8ZPz4=;
 b=Gdk1pTd0hLg1/ODE0fxtJ+lPZhsiF4VXCvWyImK0WPE5wAr/bKS5r2dXlq88kkKIe3
 WeoqRgqpqnzguDgHB/zlfF18aQuFg5up6jS6YLqyI/8e1L6dzyiaxeTRvkHhRYFQvr00
 m8+V2pfIrrWn6yUwTU6eENR7gGI2ixgh+CP5FnQqeEAIhAG1nEwcdNW629cW9EUcCgTN
 Mf1qLMlTrv4Q994NCYf2nBTQwF99GWPQnGYJKfA38AxwsiRw0jqca+ymS6w/PXBMA9Ei
 42KyauNlOi9kLv4rZDt3S8P91NPjP3DLdv8eWENKR8x8KMcK4XJCpAUouSpPnIcYvg7J
 FuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663432; x=1797268232;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d0IQupabMRj5kyKy4v9LSD7xrUVlMklveIQI8X8ZPz4=;
 b=i3k3HAZuJuB/CrJ3Go1sq1m4xy8Mwx1oi1o4eeQnvk8awfSrMOw5lLDu9V/Tj9RTxK
 Awnfd5iNrzHWIENYLXGJcqqk98ozdDwUdsVDnMLEUPaiCHwc7du6VYpIEpe9Kv3+rP6u
 ESZ85LPzEUrJy4QoCoyVhWpprPDkCRrTgbT9AdBq1TW+A/MGLPAp/Lu+KvKw77uvAx8A
 apNfw6/H3HPZRd3lcRbTPip/BcVALiWKxyW6XJi3LE8ihPRdiVWAOurUbTyaiFx/a2vK
 5E3EcvI2q7ngQoAcFkpyo1KHBGADX4u77+6N3uKvQP/RZDtllTDiu04awstMU4SSQSzF
 jw0A==
X-Forwarded-Encrypted: i=1;
 AL+hErFcgXNRDH3wH4qxLZs5XDeAwFr9yJ7hDp6xfMdUQ4gIbiJRrSS4IOCLRzlIHMDFvIZERTJYmeg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/9ZfVUlMKy410xStSm5P3U8yYTUfIHDOJWmT1gcv0/LsVqOEEL
 gzi2SbJRRyxX6Mim69K5B48lLP0tMo8qFeoQ+dYtI93c42ao3mt1n6gy
X-Gm-Gg: AZFdTZfpwTUSSXj/vj1cq1LDhsqmbMTzQs1op4/hH0LxrhoQxE9udxlcWG26IDMRc8c
 TODIVzLpqmr0QOt94P68YALZAsoDZARDqFPSX8wwYPcxXl/ri2VRubLKSACcTysRmk4lwtj0ET3
 cD6fbi3Dc9sz9BG10sWFy3EYX9nQoSVTqZhJF1Gup7qLvjZrdexS7E//CjKA5meP7HrJCsWEyz5
 H0OTPpMUV6ot+Ed6Opqu+lRh9Rl0FWtS03PkFPxIl/1nCqpCIDYzYLIEL77EFDtAC6M8rBSFTc+
 yI0/yCeLzu5QmuF27IpdhnMtMGVah+8Z4DUNlLfT6fjFiRDy4ZOqlcR7W1zzC1iR1Ca6XnULNx3
 AQWUY37pZj+cTbcx5es0H40ikBSgaApfD3Hz0BQrC/SVK0r9kV4QObBBknSD/MAuY2wlT/bxnkE
 pqQLGJztNOadCNKy8JctvTyU83tZGuWWXyIE+qDOqKUqWq3Gj5xVGWt/FZnySqd77WL+oLXQo37
 UPpphv8KVG56SL64EgH6Y8o/a++4+xzofbXI4h3sc/gscfG2SNhWg6yH34gjLTsKR5ohEjsT0qs
 dtJV68pwqPxib0200eE6lnoTBrGdX9psNPY=
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id
 5b1f17b1804b1-4bbeb8eb938mr232972725e9.21.1796663431389; 
 Mon, 07 Dec 2026 09:10:31 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:30 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v3 0/9] vf610: add a clock driver,
 ehci-vf takes its clocks from it
Date: Mon,  7 Dec 2026 18:10:20 +0100
Message-ID: <20261207171029.3605814-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The Vybrid gets a clock driver, ported from Linux to the common clock
framework, and ehci-vf takes its clocks from it instead of setting the
PLL bits of its port by hand, as agreed in the ehci-vf review [1].

Tested on a Colibri VF50 and a VF61, booted from NAND and over serial
download: console, SD, NAND/UBI, USB host, DFU and UMS, FEC, booting
Linux, 10 power cycles and 10 resets each, 100 usb stop/start cycles
each. The clock rates and the Linux clock tree are the same as without
the series. Outside the Vybrid only patches 1 and 2 reach other boards
(PLLv3, about 280 bytes on i.MX6 and i.MX RT); buildman builds the 58
affected boards without new warnings.

v3:
- 6/9, 8/9: disable the clocks on failure and in remove (Marek), so
  no Reviewed-by on 7/9 and 8/9
- 2/9: new, wait for the USB PLL to lock (usb start after usb stop
  hung a VF50)
- 3/9: sys_bus and ddr_sel critical, const clk_ops, Freescale copyright

v2:
- 2/8: PLL count macro, 100-column calls (Peng); 5/8: comment (Marek)

[1] https://lore.kernel.org/u-boot/20261023111559.4081795-1-mehmet.fide@gmail.com/

Mehmet Fide (9):
  clk: imx: pllv3: add the PLL types of the VF610
  clk: imx: pllv3: wait for the USB PLL to lock
  clk: imx: add a clock driver for the VF610
  serial: lpuart: take the ipg clock on the VF610
  colibri_vf: use the VF610 clock driver
  usb: ehci-vf: enable the PHY clock through the clock driver
  usb: ehci-vf: drop the port number
  usb: ehci-vf: enable the controller clock
  colibri_vf: leave the USB clocks to the drivers

 .../arm/dts/vf610-colibri-eval-v3-u-boot.dtsi |  13 +
 board/toradex/colibri_vf/colibri_vf.c         |  14 -
 configs/colibri_vf_defconfig                  |   2 +
 drivers/clk/imx/Kconfig                       |   9 +
 drivers/clk/imx/Makefile                      |   1 +
 drivers/clk/imx/clk-pllv3.c                   |  60 ++-
 drivers/clk/imx/clk-vf610.c                   | 405 ++++++++++++++++++
 drivers/serial/serial_lpuart.c                |   2 +-
 drivers/usb/host/Kconfig                      |   2 +-
 drivers/usb/host/ehci-vf.c                    | 109 ++---
 10 files changed, 522 insertions(+), 95 deletions(-)
 create mode 100644 drivers/clk/imx/clk-vf610.c


base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
-- 
2.56.0

