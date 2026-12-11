Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B99606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hqNlJy10;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ITA5y58s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F49E40B21;
	Fri, 11 Dec 2026 07:54:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nop_O0ymrFWt; Fri, 11 Dec 2026 07:54:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 67A294072F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796975664;
	b=A9CRPUaHVXtHlL7OccDbGU5Z322fMOLQc8Ivz/m55doFilTZXdAbK9F+Ru+9CVEOK1AP
	 SmiAchyg4CyCfa2nWIPBQ1dOzS4/pNo88rG6qkL6uqINcSl7vpj3/fT7X4Vyj3X1TUARe
	 OA0Ui0blWNDZcwyojgpsxAfAdIvbYVLrad1SyONJXTp+10KM+qp9t+DjnDLk2DLc3dHaT
	 EsnH2HTxCwTipfRXm7NZOaAridHjP0omsiY6GHQTTY2Jq2ucVuXkvqL7PGmHvR9a4Yqjf
	 Rm57W6CzT1tP1ExWn+DGnUrjUeswSxqK9jCqATSiqao7pxVyfTmg5Lz5ZhYuMIxaMHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796975664;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo:X-Virus-Scanned:X-Virus-Status:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QQCJrWXYgmBxF5elyUzpCP4Rt+QI/cDI5NK0bLlDM4c=;
	b=kAKjPHnmveKurHOC2TLEVScjCH1UlED6WnQOOuiXUP3jHmptqBJLJ+TQKTrTNffJyGqb
	 WIcyAHgVUR3fAD5U0PV20rrKpGUP9HbIwKXewAUFh8r8kur68vBD9eKtdoJNuyQ5TNlnu
	 c1WdbPwJZNlmq3KFqRSt+a74V9OfMTPm1FDxbilWthnYbgLoSRCM59RwuL72Jh8wcTcyE
	 cAtW+bTVgb1id5dpYrEvs4/R0OFRD+8mun85/Yyo9g3nCKvj7A56aUtx3ad/LN/QfBIjX
	 CDjbyss48//WgqIdJ7FDA1vdSD60XZ4GIS+0XbDOOU4T414NTRrXwszyKMQPuvuT3pw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796975664;
	bh=QQCJrWXYgmBxF5elyUzpCP4Rt+QI/cDI5NK0bLlDM4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hqNlJy10fSNd1VOhHg7Xlfd9NjHjddf0JLp4GUEXAR9wdBWvJx9dGrhWJi22bZX4c
	 WjBmtfAcNVq6v8frNZsF5ig/7gXc7iv2MpSvi81AYA2n10Vb3BfvzlgZBnj85f2MG0
	 pk9Kv2cRSqa/E4K5eAlKukDaIGTZrHLwlL3Jk+jtVa2544PK3PnSJ5S8KJ7qNPab04
	 YjQXld0hvk1bhahzHZulkIvrW27Mvn8GItqnCsMPyQ+YAP6tL4XU67i7PzWYIOWw8O
	 Z0sYzi5waXRuUjkFLxrORRb3FRlI3SIXfJzmT+wK5jmGY+52oW37arVg4P4GzmUe4P
	 z/yH7fomZWsqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67A294072F;
	Fri, 11 Dec 2026 07:54:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 95D30364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:54:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 87B6480DE9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:54:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dR_ZR7qwYAoT for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 07:54:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5692E810EA
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=sgdfkk@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=163.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=ITA5y58s
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5692E810EA
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:54:14 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id AAC6A847F0; Fri, 11 Dec 2026 08:54:12 +0100 (CET)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 60ED683108
 for <u-boot@lists.denx.de>; Fri, 11 Dec 2026 08:54:03 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=163.com
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=sgdfkk@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QQ
 CJrWXYgmBxF5elyUzpCP4Rt+QI/cDI5NK0bLlDM4c=; b=ITA5y58sr4G3bMo5MM
 0WYl/GMkzPcfxA+xlhkqU85AlZBsAgKx6X0PvKc2S8JP66B70th49qfoy2KePbyv
 rTbNq9+UjAWZ8J0kCNl+klXZ2aYHQsfbdsh+7ZjB/ZX3OtmiB8modwo3oJnXEuZ0
 WLBcRW4YwVYSxdvgRnPUyLWEs=
Received: from localhost (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgCH6DMMrBtrhOJDLQ--.55376S2;
 Fri, 11 Dec 2026 15:53:49 +0800 (CST)
From: Du Huanpeng <sgdfkk@163.com>
To: u-boot@lists.denx.de
Cc: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>,
 Du Huanpeng <u74147@gmail.com>
Subject: [PATCH 2/2] phy: davicom: dm9161: select RMII mode from phy interface
Date: Fri, 11 Dec 2026 15:53:46 +0800
Message-ID: <20261211075346.1954770-2-sgdfkk@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211075346.1954770-1-sgdfkk@163.com>
References: <20261211075346.1954770-1-sgdfkk@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgCH6DMMrBtrhOJDLQ--.55376S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AryrWry3tw1xXr1fJF4fKrg_yoW8tFW7pa
 18WFy3Jr1qqF4fJw4rJrs5AFW5uan7trW2gw47Zwn8uFyava4rtw1Y9w1jv34fAry8GFy8
 ur4vkFyUWFy5ta7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQ18PUUUUU=
X-CM-SenderInfo: xvjgwyrn6rljoofrz/xtbC5w3PJ2sbrA0lBAAA3y
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_NONE,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Du Huanpeng <u74147@gmail.com>

Follow the Linux davicom PHY driver: program DM9161 SCR (register 0x10)
bit 8 according to the PHY interface mode. The driver previously wrote
SCR_INIT (0x0610) unconditionally, which leaves RMII disabled.

Select RMII when the interface is RMII and keep RMII disabled for MII,
returning -EINVAL for unsupported modes, matching Linux behavior. This
is a generic PHY driver fix (not specific to a particular board).

Tested on Smartloong-1C (LS1C300B, DM9161C, RMII mode, 10 Mbps).

Signed-off-by: Du Huanpeng <u74147@gmail.com>
---
 drivers/net/phy/davicom.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/net/phy/davicom.c b/drivers/net/phy/davicom.c
index 88a61c3cc43..d38af6caeba 100644
--- a/drivers/net/phy/davicom.c
+++ b/drivers/net/phy/davicom.c
@@ -9,6 +9,7 @@
 
 #define MIIM_DM9161_SCR                0x10
 #define MIIM_DM9161_SCR_INIT   0x0610
+#define MIIM_DM9161_SCR_RMII   0x0100
 
 /* DM9161 Specified Configuration and Status Register */
 #define MIIM_DM9161_SCSR       0x11
@@ -24,17 +25,35 @@
 /* Davicom DM9161E */
 static int dm9161_config(struct phy_device *phydev)
 {
-	phy_write(phydev, MDIO_DEVAD_NONE, MII_BMCR, BMCR_ISOLATE);
+	int ret, temp;
+
+	ret = phy_write(phydev, MDIO_DEVAD_NONE, MII_BMCR, BMCR_ISOLATE);
+	if (ret < 0)
+		return ret;
+
+	switch (phydev->interface) {
+	case PHY_INTERFACE_MODE_MII:
+		temp = MIIM_DM9161_SCR_INIT;
+		break;
+	case PHY_INTERFACE_MODE_RMII:
+		temp = MIIM_DM9161_SCR_INIT | MIIM_DM9161_SCR_RMII;
+		break;
+	default:
+		return -EINVAL;
+	}
+
 	/* Do not bypass the scrambler/descrambler */
-	phy_write(phydev, MDIO_DEVAD_NONE, MIIM_DM9161_SCR,
-			MIIM_DM9161_SCR_INIT);
+	ret = phy_write(phydev, MDIO_DEVAD_NONE, MIIM_DM9161_SCR, temp);
+	if (ret < 0)
+		return ret;
+
 	/* Clear 10BTCSR to default */
-	phy_write(phydev, MDIO_DEVAD_NONE, MIIM_DM9161_10BTCSR,
+	ret = phy_write(phydev, MDIO_DEVAD_NONE, MIIM_DM9161_10BTCSR,
 			MIIM_DM9161_10BTCSR_INIT);
+	if (ret < 0)
+		return ret;
 
-	genphy_config_aneg(phydev);
-
-	return 0;
+	return genphy_config_aneg(phydev);
 }
 
 static int dm9161_parse_status(struct phy_device *phydev)
-- 
2.43.0

