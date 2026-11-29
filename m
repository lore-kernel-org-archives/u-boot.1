Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4237D606A325
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 22:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GVqFfVW0;
	dkim=pass (2048-bit key) header.d=lex.la header.i=@lex.la header.a=rsa-sha256 header.s=google header.b=fLYHXHc6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0280A606C6;
	Sun, 29 Nov 2026 22:15:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k9xWstfgaMt5; Sun, 29 Nov 2026 22:15:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5717C606B1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795990538;
	b=iM/90vr9W/Xr3NwUjnrAfD76Iv09tO5uAoA3j5PxT/ebCvsA7WabJpNtH+0JEVSlZNVq
	 pzdXQ9h09zIxOZR+xG6f5ko89pxxIrfAXuYE4fyWBd3ArFYKRoKLDbFYB9GJJj23c9b9O
	 SLwhgJFqtqIHnw5EYEddKYt8BPghVSZnP1is7VuWRoWWhVfgFMbOVzK14EI+ZEOhp850E
	 s+OF8ARCuD1X9IZY7yuZA9N/4esCbjh/PCK2W7nOv9KfEPTlvo5XZdW6/CRKFnknoMZvU
	 4Zz43TeLVgcFoBiwMAWDzfMogIWsrEWGTMgZE/v48iiuzjsBDy5eMYk5/C52tzfxehg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795990538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DyKmUac3fdPYi9SSMmyfj8EHhYUqDXWG9dtuh4NGVdA=;
	b=URpwtToqTA/HMsh7NruTJ9xgfY5KHMlKa6eYOM9tF+LkPsQaEy8qPg0djetUchDa7AgQ
	 rIWIyU7fKimhUxcTqng1xgO3gbU9lw+wEHM6gXjOntgj9wAhaiQONap4w7t1G6cZ1RzU5
	 NAMR0ZDzoX9TiXoJvL0N7Hp/fV4NS/eFxWHyWYv5u5M3fY4Cq+8KdJKIlQnJjX9irzH69
	 brkmRJGRdN/96LnyWtJEYaU7rGHra48dlY2DnlDCWh9DbabdoeaUn6PeAiCPOKrRNq0Lh
	 Zi11UgC8OXZZkYEb5lv+ZY+a6HC/WPmLFREccLK3YzePInmCLEmt6kDIYFLf4JnU+kA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795990538;
	bh=DyKmUac3fdPYi9SSMmyfj8EHhYUqDXWG9dtuh4NGVdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GVqFfVW0LuxDojbrQlXv5nCap1mxjpDl1LJped9JcD6O1VY55YkTy554R2K5kohX3
	 FPTYyQGv6uo4wej8JsHgJ1FzmI2WIIBmtKtp2GOMvIPtLs+7GBv7CvyT3td0ZrdWdi
	 LHbyeShSp0kvneZARbovhqrDy3Y0xTOX6MIyDg5jfkBqzstp32LDGdfu9Wj3JMeQ2k
	 xM0PrwfRVOwvxBSzehym7ADFdJglIMbTEnLWb7anmp6aurgcT5MwGCn6cnkNUZB57e
	 dJUlH9ucHVdx/zueTJXE0GbNsmEA7U6mhuIjIFliZB9TgUxxZki4UsZJSxh2K9dgip
	 t2f1M9RQsQ7RQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5717C606B1;
	Sun, 29 Nov 2026 22:15:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A2872BD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7661980BB9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yx7MyJsidBWY for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 22:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1BE2B80BA6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=f@lex.la; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=lex.la
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=lex.la header.i=@lex.la header.a=rsa-sha256
 header.s=google header.b=fLYHXHc6
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1BE2B80BA6
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:29 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6b87408c797so4757329a12.1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 14:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lex.la; s=google; t=1795990528; x=1796595328; darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DyKmUac3fdPYi9SSMmyfj8EHhYUqDXWG9dtuh4NGVdA=;
 b=fLYHXHc6l/j5FDTvnphG+JrfSObF0ppbeJEDEaVHWJntCoiAdrrbLpf4rOZH78vdZ1
 E694DnTJuVpcgWdmAuaybhwhx8eNtCCuEeDUDViPRl4+cFLQMCXcmsue6KY7HIZbW2Md
 napJY3bJosPb0B7M0TFP/AOY+h0pIK1IesPxDgDnu1RxLdybTy7uIOZcoTyBY6cdSLoO
 c9xobxRFROkbWGu/MO9zGBDlnWl8ocVaEvcHMwMm2GyM8e8gScPk3dcsjuRELTGDfq97
 BNolFhfDVjqB7Fy27JVZRljpmncSXbJ6uOOgLKIE8urvNJk462ZP/HFkD01p6XxyTMzy
 YaVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795990528; x=1796595328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DyKmUac3fdPYi9SSMmyfj8EHhYUqDXWG9dtuh4NGVdA=;
 b=srVQ+MzjWzCB4VpVe/ZqtjBCI61h74vUDyxi6NfRq43U/FUTVvz7vaz5KXUu7QPX1O
 XoWrL6D6BWvHK/bNLGrnKgvFTKBPHOuUjEXZ71n02tFMCc6TDzyG18+KN2iuLaRZnPWW
 26PKEB+Jk65y1o61GYBYjhicW4w9orU2BT8RdF2Xzu6coGs0ptpZ1tavVm36RRIUMk75
 Xf+NSOTwfirWbg6SXUPV8+c+aYu/n1J0QT8OL6BpSCgHuR2UqIqmeklzksXEVrUG8l8v
 z5Jc0Sh0v8xD0feIPLmQpQWN5VAqEMv5Lp3czRtVU80VQU08zceSc3VJj17Q5KsvldZV
 YUUQ==
X-Gm-Message-State: APuU4Z8Vr7xX34cTu6cjkYgNPUMOj/4KJ8WLklu2L6oT/hOp1XanIzG8
 7MHFrQJzHJbYu6gpTzOw5rOgU5eylyjKibS13vXJ4mGke/GRPVojGq1bvJWi3BrHpd6TOooiV+k
 gOtyvAiJv5A==
X-Gm-Gg: AZFdTZfcn3KgdnGditt2tOOR27NoGdAOBRa7PfUsGq+lXbdksqM9jKhxi/Hjyll705g
 PNkRG7yLgNxE39AfhfQUdT9WclFByOl00Zlrg8gDqfL95EMmUV4itkomtldCXFgXwArgFtXDrrB
 zFsISTesYtfNuH6PsdmKybShBDzoXGL1bfqleF/4oO6DVc26fM1n40AtbrqXsGgdE0Srs5pj1gs
 rnICFkoH0anKwTdLwXPlYHhXiIhU9plQWqMpNHD5F5CeqZgUlFA4Ur2q2PpORFrRyz09fekfNUj
 j/W07xXcGs6Tk3yH91+jb6B+XGXpdIcWQnWt022C3tuFDjAdkKl51U7zMJlnQ97Zve8MzR/o0jD
 9X31rCDLhZ/TKXS4x+qHFTJ9xZ6zXSARE0eRpgiO4jfXQ3aUv4e9X/caWc4bdxRnsfLXkBD96L1
 U8BMCsaFvWZs/1RWSKEgo2NVzOPkpBewmr+p6OSlUJHkjyDVL4zXn4vvQLBxYHlG0B5IpooLdta
 mWy9BgRcMrcI5qqHw0pR8IYz2NSWDjCcD8tYQuru80JcjlJWYBwvTq7v8av0PKstZ0uWN5/0qda
 jw9yVMzr4ws8uXZD7F6RPZEEhBXtbQ==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr21613130a12.40.1795990528081; 
 Sun, 29 Nov 2026 14:15:28 -0800 (PST)
Received: from remote-01 ([84.17.55.134]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370e77d8sm13175283a12.14.2026.11.29.14.15.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 14:15:27 -0800 (PST)
From: Aleksei Sviridkin <f@lex.la>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Tommy Shih <tommy.shih@airoha.com>,
 Kevin-KW Huang <kevin-kw.huang@airoha.com>,
 Lucien Jheng <lucienzx159@gmail.com>, Daniel Golle <daniel@makrotopia.org>
Subject: [PATCH 3/3] cmd: mdio: add the probe subcommand
Date: Mon, 30 Nov 2026 01:15:19 +0300
Message-ID: <20261129221519.80487-4-f@lex.la>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129221519.80487-1-f@lex.la>
References: <20261129221519.80487-1-f@lex.la>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the MAC reaches a switch through a fixed link, U-Boot never probes
a PHY behind a switch port, so a driver that does its work in .config
never runs. The Airoha EN8811H driver loads the PHY firmware there.
Found on a Keenetic KN-1012 (MT7981, EN8811H behind an MT7531 port),
whose Linux attaches the port before the root filesystem with the
firmware is mounted, so the firmware has to come from U-Boot.

"mdio probe <busname> <addr> [<interface>]" does what
board/gdsys/a38x/ihs_phys.c does in board code: phy_find_by_mask(), set
the interface, phy_config(). A PHY already on the bus is reused,
because phy_find_by_mask() resets the bus first and a second probe
would reset the PHY the first one configured. The interface is only
set when given, so a second probe keeps it.

phydev->dev stays unset, as there is no ethernet device. Drivers that
dereference it in .config cannot be used this way, as the documentation
says. On a driver model MDIO bus the PHY gets the child node with the
matching reg.

The sandbox MDIO device gets a Clause 22 register file and a PHY ID so
that the tests can probe it.

Tested on sandbox (ut dm, ut cmd) and on the KN-1012, where it runs
from preboot and lan4 links at 1 Gbps.

Assisted-by: LLM
Signed-off-by: Aleksei Sviridkin <f@lex.la>
---
 arch/sandbox/dts/test.dts      |   4 ++
 cmd/mdio.c                     |  75 +++++++++++++++++++++++++
 doc/usage/cmd/mdio.rst         |  97 ++++++++++++++++++++++++++++++++
 drivers/net/mdio_mux_sandbox.c |   2 +-
 drivers/net/mdio_sandbox.c     |   8 ++-
 test/cmd/Makefile              |   1 +
 test/cmd/mdio.c                | 100 +++++++++++++++++++++++++++++++++
 test/dm/mdio.c                 |   2 +-
 test/dm/mdio_mux.c             |   2 +-
 9 files changed, 287 insertions(+), 4 deletions(-)
 create mode 100644 doc/usage/cmd/mdio.rst
 create mode 100644 test/cmd/mdio.c

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 903e0f28e1..4c652c8e22 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -2201,6 +2201,10 @@
 		ethphy1: ethernet-phy@1 {
 			reg = <1>;
 		};
+
+		ethernet-phy@5 {
+			reg = <5>;
+		};
 	};
 
 	pm-bus-test {
diff --git a/cmd/mdio.c b/cmd/mdio.c
index 1d73a77ece..98a5fb5a84 100644
--- a/cmd/mdio.c
+++ b/cmd/mdio.c
@@ -12,6 +12,8 @@
 #include <dm.h>
 #include <miiphy.h>
 #include <phy.h>
+#include <dm/read.h>
+#include <linux/bitops.h>
 
 static char last_op[2];
 static uint last_data;
@@ -189,6 +191,74 @@ static int extract_phy_range(char *const argv[], int argc, struct mii_dev **bus,
 	return extract_range(argv[0], addrlo, addrhi);
 }
 
+static ofnode mdio_phy_node(struct mii_dev *bus, uint addr)
+{
+	struct mdio_perdev_priv *pdata;
+	struct udevice *dev;
+	struct uclass *uc;
+	ofnode node;
+
+	if (uclass_get(UCLASS_MDIO, &uc))
+		return ofnode_null();
+
+	uclass_foreach_dev(dev, uc) {
+		pdata = dev_get_uclass_priv(dev);
+		if (!pdata || pdata->mii_bus != bus)
+			continue;
+
+		dev_for_each_subnode(node, dev)
+			if (ofnode_read_u32_default(node, "reg", PHY_MAX_ADDR) == addr)
+				return node;
+		break;
+	}
+
+	return ofnode_null();
+}
+
+static int mdio_probe_phy(int argc, char *const argv[])
+{
+	phy_interface_t interface = PHY_INTERFACE_MODE_NA;
+	struct phy_device *phydev;
+	struct mii_dev *bus;
+	ulong addr;
+	char *end;
+
+	if (argc < 2 || argc > 3)
+		return CMD_RET_USAGE;
+
+	addr = hextoul(argv[1], &end);
+	if (end == argv[1] || *end || addr >= PHY_MAX_ADDR)
+		return CMD_RET_USAGE;
+
+	if (argc == 3) {
+		interface = phy_interface_by_name(argv[2]);
+		if (interface == PHY_INTERFACE_MODE_MAX)
+			return CMD_RET_USAGE;
+	}
+
+	bus = miiphy_get_dev_by_name(argv[0]);
+	if (!bus) {
+		puts("No MDIO bus found\n");
+		return CMD_RET_FAILURE;
+	}
+
+	/* phy_find_by_mask() resets the bus, and with it every PHY on it */
+	phydev = bus->phymap[addr];
+	if (!phydev)
+		phydev = phy_find_by_mask(bus, BIT(addr));
+	if (!phydev) {
+		printf("No PHY found at %s:%lx\n", bus->name, addr);
+		return CMD_RET_FAILURE;
+	}
+
+	if (argc == 3)
+		phydev->interface = interface;
+	if (!ofnode_valid(phydev->node))
+		phydev->node = mdio_phy_node(bus, addr);
+
+	return phy_config(phydev) ? CMD_RET_FAILURE : CMD_RET_SUCCESS;
+}
+
 /* ---------------------------------------------------------------- */
 static int do_mdio(struct cmd_tbl *cmdtp, int flag, int argc,
 		   char *const argv[])
@@ -209,6 +279,9 @@ static int do_mdio(struct cmd_tbl *cmdtp, int flag, int argc,
 	dm_mdio_probe_devices();
 #endif
 
+	if (!strcmp(argv[1], "probe"))
+		return mdio_probe_phy(argc - 2, &argv[2]);
+
 	/*
 	 * We use the last specified parameters, unless new ones are
 	 * entered.
@@ -328,6 +401,8 @@ U_BOOT_CMD(
 		"read PHY's extended register at <devad>.<reg>\n"
 	"mdio wx <phydev> [<devad>.]<reg> <data> - "
 		"write PHY's extended register at <devad>.<reg>\n"
+	"mdio probe <busname> <addr> [<interface>] - "
+		"probe and configure the PHY at <addr>\n"
 	"<phydev> may be:\n"
 	"   <busname>  <addr>\n"
 	"   <addr>\n"
diff --git a/doc/usage/cmd/mdio.rst b/doc/usage/cmd/mdio.rst
new file mode 100644
index 0000000000..9f576a9021
--- /dev/null
+++ b/doc/usage/cmd/mdio.rst
@@ -0,0 +1,97 @@
+.. SPDX-License-Identifier: GPL-2.0+:
+
+.. index::
+   single: mdio (command)
+
+mdio command
+============
+
+Synopsis
+--------
+
+::
+
+    mdio list
+    mdio read <phydev> [<devad>.]<reg>
+    mdio write <phydev> [<devad>.]<reg> <data>
+    mdio rx <phydev> [<devad>.]<reg>
+    mdio wx <phydev> [<devad>.]<reg> <data>
+    mdio probe <busname> <addr> [<interface>]
+
+Description
+-----------
+
+The mdio command accesses PHYs and other devices on MDIO buses.
+
+The 'mdio list' command lists the MDIO buses and the PHYs known on each of
+them.
+
+The 'mdio read' and 'mdio write' commands access a register of a device on an
+MDIO bus, as a Clause 22 register or, with <devad>, a Clause 45 register. The
+'mdio rx' and 'mdio wx' commands do the same through the extended register
+access of the PHY driver.
+
+phydev
+    the device to access: an ethernet device name, a bus name followed by an
+    address, or an address on the bus used last
+
+devad, reg
+    the MMD and the register, which may be ranges, e.g. 1-5.4-0x1f
+
+data
+    the value to write
+
+The 'mdio probe' command looks for a PHY at <addr> on the bus <busname> and
+configures it with its driver, without connecting it to an ethernet device.
+This runs the driver's configuration for a PHY that no ethernet device uses,
+such as a PHY behind a switch port, so that it can, for instance, load its
+firmware. If the bus is a driver model MDIO device, the child node whose reg
+property equals <addr> is used as the PHY's device tree node.
+On a bus that is not a driver model MDIO device the PHY has no device tree
+node, so its driver gets no properties from the device tree.
+
+If the PHY is already known on the bus, it is configured again without a bus
+reset. Otherwise the bus is reset first, as when an ethernet device connects a
+PHY, and that may reset the other PHYs on the bus too.
+
+Some PHY drivers use the ethernet device of the PHY when they configure it and
+cannot work without one. 'mdio probe' is meant for PHYs whose driver does not
+need it, such as the Airoha EN8811H.
+
+busname
+    name of the MDIO bus, as shown by 'mdio list'
+
+addr
+    the PHY address, in hexadecimal like the addresses of the other
+    subcommands: d is address 13
+
+interface
+    the PHY interface mode, as used by the phy-mode device tree property,
+    e.g. sgmii or 2500base-x. Without it, the PHY keeps the interface it has,
+    or none if it is not known yet.
+    An interface given for a PHY that an ethernet device already uses
+    replaces the one it has.
+
+Example
+-------
+
+::
+
+    => mdio probe mdio-test 5 2500base-x
+    => mdio list
+    mdio-test:
+    5 - Generic PHY
+    mdio-ch-test@0:
+    mdio-ch-test@1:
+
+Configuration
+-------------
+
+The mdio command is available if CONFIG_CMD_MDIO=y.
+
+Return value
+------------
+
+The return value $? is 0 (true) on success. 'mdio probe' sets it to 1 (false)
+if the arguments are invalid, the bus or the PHY is not found, or the PHY
+driver fails to configure the PHY.
diff --git a/drivers/net/mdio_mux_sandbox.c b/drivers/net/mdio_mux_sandbox.c
index e1801c1426..b5c9538252 100644
--- a/drivers/net/mdio_mux_sandbox.c
+++ b/drivers/net/mdio_mux_sandbox.c
@@ -10,7 +10,7 @@
 
 /* macros copied over from mdio_sandbox.c */
 #define SANDBOX_PHY_ADDR	5
-#define SANDBOX_PHY_REG_CNT	2
+#define SANDBOX_PHY_REG_CNT	32
 
 struct mdio_mux_sandbox_priv {
 	int enabled;
diff --git a/drivers/net/mdio_sandbox.c b/drivers/net/mdio_sandbox.c
index 2b50ffc3ac..6524e67290 100644
--- a/drivers/net/mdio_sandbox.c
+++ b/drivers/net/mdio_sandbox.c
@@ -9,7 +9,8 @@
 #include <miiphy.h>
 
 #define SANDBOX_PHY_ADDR	5
-#define SANDBOX_PHY_REG_CNT	2
+#define SANDBOX_PHY_REG_CNT	32
+#define SANDBOX_PHY_ID		0x01234567
 
 struct mdio_sandbox_priv {
 	int enabled;
@@ -30,6 +31,11 @@ static int mdio_sandbox_read(struct udevice *dev, int addr, int devad, int reg)
 	if (reg < 0 || reg >= SANDBOX_PHY_REG_CNT)
 		return -ENODEV;
 
+	if (reg == MII_PHYSID1)
+		return SANDBOX_PHY_ID >> 16;
+	if (reg == MII_PHYSID2)
+		return SANDBOX_PHY_ID & 0xffff;
+
 	return priv->reg[reg];
 }
 
diff --git a/test/cmd/Makefile b/test/cmd/Makefile
index 9ecc665262..ba73981451 100644
--- a/test/cmd/Makefile
+++ b/test/cmd/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_CMD_SEAMA) += seama.o
 ifdef CONFIG_SANDBOX
 obj-$(CONFIG_CONSOLE_TRUETYPE) += font.o
 obj-$(CONFIG_CMD_MBR) += mbr.o
+obj-$(CONFIG_CMD_MDIO) += mdio.o
 obj-$(CONFIG_CMD_PINMUX) += pinmux.o
 obj-$(CONFIG_CMD_PWM) += pwm.o
 obj-$(CONFIG_CMD_READ) += rw.o
diff --git a/test/cmd/mdio.c b/test/cmd/mdio.c
new file mode 100644
index 0000000000..fe1d2216ff
--- /dev/null
+++ b/test/cmd/mdio.c
@@ -0,0 +1,100 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <command.h>
+#include <dm.h>
+#include <miiphy.h>
+#include <dm/test.h>
+#include <test/test.h>
+#include <test/ut.h>
+
+static int dm_test_cmd_mdio_probe(struct unit_test_state *uts)
+{
+	struct phy_device *phydev;
+	struct mii_dev *bus;
+
+	ut_assertok(run_command("mdio probe mdio-test 5 2500base-x", 0));
+	ut_assert_console_end();
+
+	bus = miiphy_get_dev_by_name("mdio-test");
+	ut_assertnonnull(bus);
+	phydev = bus->phymap[5];
+	ut_assertnonnull(phydev);
+	ut_asserteq(PHY_INTERFACE_MODE_2500BASEX, phydev->interface);
+	ut_assert(ofnode_valid(phydev->node));
+	ut_asserteq_str("ethernet-phy@5", ofnode_get_name(phydev->node));
+	ut_assertnull(phydev->dev);
+
+	ut_assertok(run_command("mdio list", 0));
+	ut_assert_skip_to_line("mdio-test:");
+	ut_assert_nextline("5 - Generic PHY");
+
+	return 0;
+}
+DM_TEST(dm_test_cmd_mdio_probe, UTF_SCAN_FDT | UTF_CONSOLE);
+
+static int dm_test_cmd_mdio_probe_keep_interface(struct unit_test_state *uts)
+{
+	struct mii_dev *bus;
+
+	ut_assertok(run_command("mdio probe mdio-test 5 sgmii", 0));
+	ut_assertok(run_command("mdio probe mdio-test 5", 0));
+	ut_assert_console_end();
+
+	bus = miiphy_get_dev_by_name("mdio-test");
+	ut_assertnonnull(bus);
+	ut_assertnonnull(bus->phymap[5]);
+	ut_asserteq(PHY_INTERFACE_MODE_SGMII, bus->phymap[5]->interface);
+
+	return 0;
+}
+DM_TEST(dm_test_cmd_mdio_probe_keep_interface, UTF_SCAN_FDT | UTF_CONSOLE);
+
+/* the sandbox MDIO reset clears the registers */
+static int dm_test_cmd_mdio_probe_no_reset(struct unit_test_state *uts)
+{
+	struct phy_device *phydev;
+	struct udevice *dev;
+	struct mii_dev *bus;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_MDIO, "mdio-test", &dev));
+	ut_assertok(run_command("mdio probe mdio-test 5", 0));
+	bus = miiphy_get_dev_by_name("mdio-test");
+	ut_assertnonnull(bus);
+	phydev = bus->phymap[5];
+	ut_assertnonnull(phydev);
+
+	ut_assertok(dm_mdio_write(dev, 5, MDIO_DEVAD_NONE, 0x10, 0xabcd));
+	ut_assertok(run_command("mdio probe mdio-test 5", 0));
+	ut_assert_console_end();
+	ut_asserteq(0xabcd, dm_mdio_read(dev, 5, MDIO_DEVAD_NONE, 0x10));
+	ut_asserteq_ptr(phydev, bus->phymap[5]);
+
+	return 0;
+}
+DM_TEST(dm_test_cmd_mdio_probe_no_reset, UTF_SCAN_FDT | UTF_CONSOLE);
+
+static int dm_test_cmd_mdio_probe_errors(struct unit_test_state *uts)
+{
+	ut_asserteq(1, run_command("mdio probe mdio-test 20", 0));
+	ut_assert_nextline("mdio - MDIO utility commands");
+	console_record_reset();
+
+	ut_asserteq(1, run_command("mdio probe mdio-test 5x", 0));
+	ut_assert_nextline("mdio - MDIO utility commands");
+	console_record_reset();
+
+	ut_asserteq(1, run_command("mdio probe mdio-test 5 bogus", 0));
+	ut_assert_nextline("mdio - MDIO utility commands");
+	console_record_reset();
+
+	ut_asserteq(1, run_command("mdio probe mdio-test 6", 0));
+	ut_assert_nextline("No PHY found at mdio-test:6");
+	ut_assert_console_end();
+
+	ut_asserteq(1, run_command("mdio probe no-such-bus 5", 0));
+	ut_assert_nextline("No MDIO bus found");
+	ut_assert_console_end();
+
+	return 0;
+}
+DM_TEST(dm_test_cmd_mdio_probe_errors, UTF_SCAN_FDT | UTF_CONSOLE);
diff --git a/test/dm/mdio.c b/test/dm/mdio.c
index b9d007ebb9..1b97d437c4 100644
--- a/test/dm/mdio.c
+++ b/test/dm/mdio.c
@@ -14,7 +14,7 @@
 
 /* macros copied over from mdio_sandbox.c */
 #define SANDBOX_PHY_ADDR	5
-#define SANDBOX_PHY_REG_CNT	2
+#define SANDBOX_PHY_REG_CNT	32
 
 /* test using 1st register, 0 */
 #define SANDBOX_PHY_REG		0
diff --git a/test/dm/mdio_mux.c b/test/dm/mdio_mux.c
index 866feb2638..ae16d2e464 100644
--- a/test/dm/mdio_mux.c
+++ b/test/dm/mdio_mux.c
@@ -13,7 +13,7 @@
 
 /* macros copied over from mdio_sandbox.c */
 #define SANDBOX_PHY_ADDR	5
-#define SANDBOX_PHY_REG_CNT	2
+#define SANDBOX_PHY_REG_CNT	32
 
 #define TEST_REG_VALUE		0xabcd
 
-- 
2.53.0

