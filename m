Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB02606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NFs67b5V;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=JRnVipkt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3060380DEB;
	Mon, 30 Nov 2026 22:09:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g1URcViVSTeG; Mon, 30 Nov 2026 22:09:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 96DCA80D81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796076579;
	b=VgEQES5lqf1kWN9FBxVNityMESev2jm1edilcf+dIaSnyIS4ZS0wcPts6oxumEMr/Cr5
	 zqD6c8QpOBKkaS4OH06hVvpZAKPCYn8IwPRSa8GZP0ljeeA4GWFrXevpUPieh6p5U7+D+
	 6b4g6qC7uSizqKIcbrvVHm3GXQ54lLP6/gqbFcSZ+2wEW4DbfVed1oS/dGqhgjJNWz8Ji
	 uG2XrA8FmQPPoRr/3raLzqLsFqcWfiqDru1X3fHknzkzpjdYGZ4Pk+D/4GJIjP0BL7MVO
	 p/KrtaY0hqRnjK+T2UmHa+m/yGUzazSOjUtf+F1+GJyAvb0JTCl1P21VrvClemxLgmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HK623RiAnHO17n5NL3BBxtcYt3XwtOaYQFmRo21Apv0=;
	b=oLn2SBHvVRzp4OjtHIzoLTwBqFCB2Yh8SBvFA/5ALrBbKUoIQArKe/YZkg7GU0kNizCN
	 sWWh0CpIfVnYrfMuH2kbraNjrfYXkPMSeabLcCRGolecNbBpbdziaJKAnEOC8lFNnWgrv
	 hyI119et5hSorIHrLg9m8lYkzIdmvyPgvTzRdXqDupu5LY9Z4KtHmAJbVCnTm3lWcNXOj
	 Th+i/4Txz/NfA0guGiGhNBlrjx+jjpXKxXsxZBVmzOfnAU4UOXdjny6dd/Q+YJrizGSXq
	 KQ20EA0VHtr6chF5g8EduBd6Sf2/1ouNgO/tZvI+uZa618BBcNXmOHKzuGlbpAgac6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796076579;
	bh=HK623RiAnHO17n5NL3BBxtcYt3XwtOaYQFmRo21Apv0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NFs67b5VPrtJwAAkXjxX4JLh2TSC8FUAnBX3Js/31wvOHggxmOmV7nfniwq67I09R
	 w1yez5SAQS2CO8fbDTtF+KEBEWIF2kjVKGsY0tCucpOPK9EjS/KjiVHFTjEhlyJnQ5
	 nKSryaOE2VXyFzzS2ieHViwKto+Wuhcez0Rv7GZoVEDoZRKH+I1oTB5Bcs5zTZvsQn
	 MTGF0Vm4VdNs0zIn80+62G64REfIFCj09w/MBqnFSo3qESbAYQL1KEkNZP1esV6waa
	 hRnkjosW8uMisj6Cf8wRctWch+8cGLTkykHJY1XY2OkbZoelYvRDOsq1/Jngd0b0ju
	 4zyp/L9WS0pwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96DCA80D81;
	Mon, 30 Nov 2026 22:09:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 372A3158
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:09:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 201544020D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:09:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id khbJxcAhER3w for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:09:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C458E40050
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=JRnVipkt
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C458E40050
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:09:34 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jddV35J3Xz8vNb;
 Mon, 30 Nov 2026 23:09:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796076571;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=HK623RiAnHO17n5NL3BBxtcYt3XwtOaYQFmRo21Apv0=;
 b=JRnVipktOvUelDa/UwFSDF7lCHyq0AnXD8YRhn7KbRPlDwhMNYQqHjzcl+kfDzGNxV9T6B
 x7/SmivZ1Emr5mYu7PKuZm2Q6jRtYJDEeegI0ZmT/fkCB1OtaRfJ11tn+oSnlZgxSmcr8y
 WqPj5JCDKWGxRLVGCDYqV0ozQwuylolvG3Rz6X3c0DSrUIB1I8uP1IhofUzDvmmpU4jhJg
 5zc5lUmtep6De4YMebSoBduSqGV5kQwrKWqXFLmchsVzAICHfme2g9ppoqGmfWrprbJvZB
 tAg4YHF/It+9vwwmPZSP2kZTWSdb7NpF1qMh3RLvvQ7Y1fZefHHgrccAG/p6sA==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, Tom Rini <trini@konsulko.com>
Subject: [PATCH] phy: renesas: rcar-gen5-mpphy: Avoid MP-PHY reinitialization
Date: Mon, 30 Nov 2026 23:09:07 +0100
Message-ID: <20261130220929.362625-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 455ecde80eb214b2b57
X-MBO-RS-META: ypx4jog6dt5gjptrwsz1w1rkb41tj5un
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test whether the MP-PHY was initialized by prior stage, most often due
to ethernet usage in U-Boot on RSIP, and if yes, do not reinitialize
the MP-PHY, otherwise the ethernet connection breaks both in U-Boot on
RSIP and on Cortex-A720AE. Now both U-Boot on RSIP and on Cortex-A720AE
can use ethernet, while previously only one or the other could use it.

Fixes: 3d50dba3a3cc ("phy: renesas: Add Multi-Protocol PHY driver for R-Car X5H")
Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 drivers/phy/renesas/r8a78000-mp-phy.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/phy/renesas/r8a78000-mp-phy.c b/drivers/phy/renesas/r8a78000-mp-phy.c
index fba130a65a1..a35d0b1898e 100644
--- a/drivers/phy/renesas/r8a78000-mp-phy.c
+++ b/drivers/phy/renesas/r8a78000-mp-phy.c
@@ -46,6 +46,7 @@
 
 /* PCS0REG5 register mask and values for each channel */
 #define MPPHY_PCS0REG5_CH(ch)		(0x03 << (24 + (ch) * 2))
+#define MPPHY_PCS0REG5_CH_MASK		GENMASK(31, 24)
 
 /* PCS0REG1 register bits */
 #define MPPHY_PCS0REG1_VAL		0x00010000
@@ -88,12 +89,16 @@ struct mp_phy_priv {
 	struct clk_bulk		clks;
 	struct reset_ctl_bulk	resets;
 	void __iomem		*base;
+	bool			do_not_reinit;
 };
 
 static int mp_phy_init(struct phy *phy)
 {
 	struct mp_phy_priv *priv = dev_get_priv(phy->dev);
 
+	if (priv->do_not_reinit)
+		return 0;
+
 	if (phy->id > 3) {
 		printf("Invalid channel ID: %ld\n", phy->id);
 		return -EINVAL;
@@ -134,6 +139,9 @@ static int mp_phy_late_init(struct phy *phy)
 {
 	struct mp_phy_priv *priv = dev_get_priv(phy->dev);
 
+	if (priv->do_not_reinit)
+		return 0;
+
 	writel(SRAM_CONTROL_SET_BIT, priv->base + MPPHY_PXSRAMCNT(phy->id));
 
 	return 0;
@@ -172,6 +180,7 @@ static const struct phy_ops mp_phy_ops = {
 static int mp_phy_probe(struct udevice *dev)
 {
 	struct mp_phy_priv *priv = dev_get_priv(dev);
+	u32 val;
 	int ret;
 
 	/* Get base address from device tree */
@@ -191,6 +200,23 @@ static int mp_phy_probe(struct udevice *dev)
 	if (ret)
 		goto err_reset_get;
 
+	if (!IS_ENABLED(CONFIG_RCAR_64_RSIP)) {
+		ret = reset_deassert_bulk(&priv->resets);
+		if (ret)
+			goto err_reset_assert;
+
+		/*
+		 * Test whether the MP-PHY was initialized by prior stage,
+		 * e.g. U-Boot on RSIP. If so, do not reinitialize the PHY
+		 * to avoid side effects with ethernet PCS.
+		 */
+		val = readl(priv->base + MPPHY_PCS0REG5);
+		if ((val & MPPHY_PCS0REG5_CH_MASK) != MPPHY_PCS0REG5_CH_MASK) {
+			priv->do_not_reinit = true;
+			return 0;
+		}
+	}
+
 	ret = reset_assert_bulk(&priv->resets);
 	if (ret)
 		goto err_reset_assert;
-- 
2.53.0

