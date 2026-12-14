Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97709606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 23:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l8FgrDQS;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=eAnBwa5z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6993160A96;
	Mon, 14 Dec 2026 23:18:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZPZmJ0oJ-gET; Mon, 14 Dec 2026 23:18:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 52D1B608BE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797290337;
	b=NQhzXpQ8HoTc6Zd8C8kL//VbL6FJOTZefQvJssHybPTw7Z9dwB6WuwPcaDgs5AW0dt+D
	 k/JOg1B80Cq5isV6qTPNT5Ljp5Q0+0vluSNK9liYk4ZXjBuJaQmbIxJ9BVL0lRJM0VjHD
	 AJwmfK3AL2MEpopNxmjWPhdgUqd3rWQrPRkhjQsyrlURaffDyiNlFCr0z5H1TIFQqvdwU
	 3/xwOLfsN7as75fSplBHHzY0xEZdt83w8iEcFOMyLa0WZBCoEInGFoQ/2d2d1lCF7b6uW
	 zoNrSFVVRdU/P85WxdIwt+AL86qQWRMrtRg4yuk5D3ZpoqXx58RgqakGbliK/S/QTcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797290337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Y4DXOKj1ucddmhB+uUYstjvHjY0L6olJeeAkTqWwtxg=;
	b=RmC/LPMuXMOl0ZgSb49kBDeG23jQohnPxtm7huRFFOSHOQgXH5OrQ9vwPqEUFZk2axa7
	 7yvb98C6fHecGKyChb4QXGyCnAMSVDkPOoAARX4JX1tSHP4ljdnz5+7d7fH6weR4M2LWP
	 VTIvF3R6OZBED4PBFfePNx3FCqirjDUqAycnZENY4bupJqWObQHvjhQo/WIbZF/1HX78i
	 czgYN8PbAMACI9jVma7EWkBWP6WJ4PWYgwkxqz5Qz6G2rdrExavANN7AXJQRTrzsrBuoV
	 OSmHbnCkQnSeABZEDhMtpzQqQZQMZNLBwDOKc7fdEh+0ktQFVsZdP27RpQTMv/ExyRw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797290337;
	bh=Y4DXOKj1ucddmhB+uUYstjvHjY0L6olJeeAkTqWwtxg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=l8FgrDQSzfRyreD2DQ2wL6GirAnw9Y9RVnTXCKMxIES9roJmm8DzXIf2c/b4TYyiy
	 YHd165GlLjIB2UnbTRiUtkzrXldX2o+iObsUi4rd2npdwACFueNK1wDfEHvO42+Ps8
	 TZ494QoQpSj9xgz6kRUkJdNyGtUE/hmJd75t91wMJCYc006D8/4HZJdRVlfbWfNRw4
	 X4hsKZZl1IXt7+rsTtNkVA+fmKLBZcynI8Ac8K1maJKqIt0qTtyx6p2MIpJahxwetz
	 a2V7dn8aRfvmkDNYSyU6CffHtKP+gPTAwCjeHCTGbJ44bj68gvSScL5TmrPGn5IXQ+
	 9OTjhFw4R9cBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52D1B608BE;
	Mon, 14 Dec 2026 23:18:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7959213C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:18:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6ADE1403FF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:18:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KfqMyinEoL4p for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 23:18:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73D5B40386
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::10"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256
 header.s=smtp-20201208 header.b=eAnBwa5z
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 73D5B40386
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:18:52 +0000 (UTC)
Received: from localhost.localdomain (unknown [91.160.0.144])
 (Authenticated sender: vjardin@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 4E3EFB00572;
 Tue, 15 Dec 2026 00:18:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797290328;
 bh=Q8UFD4rcgB5cERTz86KUEhXltEMC9gbk1clW5xkkP8Q=;
 h=From:To:Cc:Subject:Date:From;
 b=eAnBwa5z2VH+SDlqi3YHm5sPIP0WyVcTkJoWQDbqLB0wo5SMtZiLRLCUosVMWKoqS
 00hwCD//fWU1gg1jSfXG/0qo+3dAPyZHXiyp9BQr4lsoy0SKx8y4YpU502Oe5ARreu
 eWPkqDkHMFiBjWPaAh4etu5/6ETwR/h2H5megXePLVblICqCjRk74wQFN+6ZfwpxET
 HEIRLl+VKcPlX5kIsYUnSpljWI2+STzZPjQaKydCBC2eRWp6OA6RJtFQOIzCMkhMAm
 dPIYT0osIDJqaPZ28ZNn2SYZTa6Z/Zy/WqjzhSOZ0rYIe5EMhB+NEPnSP0MwW9ihbt
 OrgvJZS3I2LDQ==
From: Vincent Jardin <vjardin@free.fr>
To: u-boot@lists.u-boot-project.org
Cc: "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Fabio Estevam <festevam@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 David Lechner <dlechner@baylibre.com>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
Subject: [PATCH v2 0/2] pinctrl: add the Layerscape RCW pad-mux driver
Date: Tue, 15 Dec 2026 00:18:16 +0100
Message-ID: <20261214231819.4099429-1-vjardin@free.fr>
X-Mailer: git-send-email 2.43.0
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LX2160A muxes its IIC, XSPI, SDHC, UART, IRQ, EVT, EC and USB pads
from fields of the RCW, which DCFG lets software override at runtime.
Linux has a driver for them, queued for v7.5 [1]: this series adds the
same driver, with the same binding and tables, to U-Boot.

Patch 1 makes room for its group names, which pinmux status cut at 9
characters. The patch 2 adds the driver.

No in-tree LX2160A or LX2162A board can bind it yet: none uses
OF_UPSTREAM, and arch/arm/dts/fsl-lx2160a.dtsi has no dcfg node. The
two Linux DTS patches that add the node to fsl-lx216x.dtsi are pending
as v9 [2]; moving these boards to OF_UPSTREAM once they are merged
gives them the node.

Until then, a test on these boards needs the dcfg node and a default pin
state on the I2C controllers in fsl-lx2160a.dtsi, as in the test patch of
the v1 thread [3] and its fix [4], with CONFIG_PINCTRL=y.

Tested on sandbox and on a lx2160 board:
 - sandbox: ut dm cmd_pinmux_status_pinname and ut dm pinmux pass, and
   the expected lines of test_pinmux.py match the new output

 - all LX2160A and LX2162A defconfigs give the same .config with
   and without this series. With the test patches of [3] and [4] and
   CONFIG_PINCTRL=y alone, lx2160ardb_tfa and lx2162aqds_tfa build ok.

 - Nodebox v3 (LX2160A), with the Linux DTS patches of [2] applied to
   dts/upstream: the driver binds to pinctrl@12c, and pinmux status
   lists all the groups by their full names, which can be queried
   one by one:

     => pinmux status xspi1-data74
     xspi1-data74        : gpio

     => pinmux status xspi1-data30
     xspi1-data30        : flexspi

v1: https://lore.kernel.org/all/20261211095706.3622640-1-vjardin@free.fr/

[1] https://lore.kernel.org/all/CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com/
[2] https://lore.kernel.org/all/20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr/
[3] https://lore.kernel.org/all/axxlEIMYuW6Hj40H@lxl00025.wbi.nxp.com/
[4] https://lore.kernel.org/all/axyHo_GgUrrCXPG4@L30177.local/

Changes in v2:
- New patch: the pad-mux names are cut for pinmux status (Vladimir)
- Drop pad-mux field masks and the check of the override: it is
  only called from this driver (Vladimir)
- Build by default on LX2160A and LX2162A (Vladimir)

Vincent Jardin (2):
  pinctrl: Increase length of pin name buffer
  pinctrl: nxp: add the Layerscape RCW pad-mux driver

 MAINTAINERS                                  |   5 +
 doc/usage/cmd/pinmux.rst                     |  58 +--
 drivers/pinctrl/nxp/Kconfig                  |  11 +
 drivers/pinctrl/nxp/Makefile                 |   1 +
 drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c | 424 +++++++++++++++++++
 include/dm/pinctrl.h                         |   2 +-
 test/cmd/pinmux.c                            |   4 +-
 test/py/tests/test_pinmux.py                 |  40 +-
 8 files changed, 493 insertions(+), 52 deletions(-)
 create mode 100644 drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c

---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
branch: for-upstream/layerscape-rcw-pinmux-v2

-- 
2.43.0

