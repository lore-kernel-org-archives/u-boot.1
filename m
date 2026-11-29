Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DD8606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 05:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s8o9iPzM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+dZYevT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 002CA60619;
	Sun, 29 Nov 2026 05:20:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f0dcFy48FezJ; Sun, 29 Nov 2026 05:20:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBB0460604
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795929639;
	b=cNjihJk3C/uMGw5TIcDUBZd2OhnYqduNhcUVNIJGRj2w/zvYvWno7LwempIMmC5rp0OG
	 b1PA7HYl59EAf1JDHKzcB5BJmGCuHvdimCdQs5rbh4G7pG6iAWRfcvE98uE0+uHxNawAq
	 bSrV9lg1RtofufgBvF0NPF0fsGOfZNk8xiNlD5pZR2KG83H62X2K1BMdnQGs1dCf8AFmM
	 RR8lwtl05XTWEWMbfiLZKNmKrAQOoTqwrN5W7Vm8sr9TyctYrRnGsy5iXFW79I5oE6w0U
	 uV/IrzgDayL2eYlIzmI+KVy0l60m8VYaZULiThnLtrdiDz15d/f8PKuoSful6ALn7vA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795929639;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rb518ICNphURf9pc7MM5MZJWhDEWXYCFbG/SCHfujqg=;
	b=NozjRJdXPM5ouLuLeGnRtIMcjD1KgpUvXB+RTKm8pLofAzNGq/ghJ8oe9OUu6JWbYKeB
	 22lvrj962oEAguagiNvyUPqXNEzB5ETPT/JRRE731MgDTGk7+Dp8RYSc9R2FVWgIlDdVp
	 PzTNRv4Eg4dCfQtFn0haMKtErnINPX/07a+FeFW+owl5GeK5FMf2p1nXbe+aT8WtP6ad7
	 ZvSzGMprRU99DnaUbhS2IiZ6Zp8tc9y8Xag4PyIHiOozvo70RSslPQgMmGh3TEwYzzjuY
	 /adhr546KhgySfMjTqbNXZl/TqqiYtl6kJj0jYMJHVVi9JgskIkhsrZGBhfeOid2+zA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795929639;
	bh=rb518ICNphURf9pc7MM5MZJWhDEWXYCFbG/SCHfujqg=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=s8o9iPzMRHaSHCFaF7VIOo2C2A8EpYRDan2B1qErEpcc80kxAgrlUbcVasEMJxE6b
	 0CMWpy860Rg5CL3VhCo3/R3ox4hvZJu7BokJb+9LVk6mKfRL40s5cbIJn1XqumdJQe
	 xEDHxcPr72fgIO/TWz94y8bLx9L9eT0hJDQt+fWdpnCqMaG0Y1H4hj9KbDaBBunuWE
	 KJPAeyrVdhGWCckwxCYxhmdjZ1Wk5aC4a09Xd8V6z3YRn7cPjUEqrlAk2/rfgYrhkl
	 IKRK764ZKBaiPeW8aqU1CCkhymWjkuxeLk/AwshDSrmCy2fts76Kdm1N4uTJBPbAaY
	 4K8av35rnpO/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBB0460604;
	Sun, 29 Nov 2026 05:20:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B449726D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 05:20:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9AD86400BD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 05:20:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 38E-v1fkdN_E for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 05:20:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 772C840095
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=E+dZYevT
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 772C840095
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 05:20:36 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-4b28d7c729fso7162186b6e.0
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 21:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795929635; x=1796534435;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rb518ICNphURf9pc7MM5MZJWhDEWXYCFbG/SCHfujqg=;
 b=E+dZYevThmbMKTVHVu7MQtv9GZ2CWBzUPpVDCve6jUpImyGpZqHSm4V7pbsby6Gp70
 xcXBMWRVvCgcinjCCF1wh0Co8qUy6xQCXcqx3CU5R9IrPicxzsckMcy/Oa4AG6KaCD63
 P8jpTHiXALcrxTUMj9DPHQxN2ZHXo6Dn/S8musb/QIQqkB4ZZiP3EidjuxWuJOzcmFv7
 08IOhlhBzk2pNxr4q8SS4NSy7bTmLCjr44nLvLSYNhdB+RTOFHzp3SjvoadUe/UruxEj
 7lasFI5EiiHmndC/+tU+iIlaJTeMkNp/UadmBQLE1SP/iNZfzwgLJdw/g78ZAIi2kyMU
 Sz2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795929635; x=1796534435;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rb518ICNphURf9pc7MM5MZJWhDEWXYCFbG/SCHfujqg=;
 b=Ki23mgDhoxz420Zdnf6EYTxs5a4qkI5EZtVSGBoaUXkE0daBU1Eu7r7DBclA8ReNKA
 5rsA3zCXWIJfWazndeqY6zKbD6mDgKqjC/X7++lU+0eaEYPYGnKCXgeqOMR4jRAx2hUu
 8aQtrUyRPyqfyq651PcbpQDKijZbeuG5OLNLU2d/Qh2Stgt/O6mY692fTi0RWOEun3oe
 WHOdDmQ43n3cRAoUPwVp0h//0FG/Q3xV24e4LoZklschq/OWcOpz+t0/Ohsm9sr9oP/e
 DUtfwVfCNGs9Tc9Pmx/8rv6iC7i0cLTBW3Won5HHaLBQTuSXA8GO4DrhG5uwyy8hTMcF
 zLKA==
X-Gm-Message-State: APuU4Z+XOTtRO/1xDLY+ejoZL536V4aMEvJnON3AuvNH+OvFKf8PvoOW
 GGHTwQxjQlhX0gYCT0Wask/Sdq2qfbdmvmaQpn3Xa4E9JJYcmNvcPn3S
X-Gm-Gg: AZFdTZdeT2tCEnrVC1ZIf+gySn+sIKpzF/38nFnxazl5IkHF0bYawZWslgDbwLO6w4W
 ghjS19xeK/VdsoVzfFUpiCTUh8Q9h9mDQJ5vb5/6O5vpTv1RN20GgVFicg5I05C2UvjBCWxlfay
 80B9ZJOWuu4Q/xtDbxdGtQseH2JKKfm6S+R8xoJhjMohaXrqNMWBRuLk6EJRK9Swn1sZa8ct5I3
 z+4tu1YWZBcdRSzz48m2wGC4Rhga1dqICsOcs4Rnq2suaoFFrUqy5ZFfDga1XO6BysWtBL42UTd
 OFitDJ5gFTffI3nOCgTkbOd0TpaPHsjeUQTD235mH0PU9AP+HSxvBgSWo3fzs+oeA6znfPQgUDi
 +2uTd+PeSrl/gRIAJGSGC2nlc+Mm+WdijZBafaR+BvtpYDJY2Rt1enzdNdwk9PCY0zwvNMf5sq2
 cMOyL+gQllyPPiYe4dyXrchMIFX5ie4DHrvdH/VjJWJluqW93tcr0nmVlMh0OHf7IDmlubk5M8x
 eurk/hTKcUumhXpBSLOzq31w40CFtxASvaBMOQNES+eNaHc7tOHzCYL3jyc7J0S8BnbIw8JlqWt
 5Ui+DQjOt0QLOxoF8A1hQEQ0wBZkYLwEkfi9rzStCs8fNwzql//Cm6H8hFfdtFw4ySP1CdSG0sF
 pU81sLadYFzSr47nYjUW9ARbQtQVjHVK1SG7qWY86qJ0gFm1cU2KaDCS1DacNKY7SU8FGmFk4W/
 DNXmzXv17fUNOG6+fvDxutdcgK0gSYzXFtS/ILNasNvHXg7kZNK0k2qgI=
X-Received: by 2002:a05:6808:2211:b0:50c:8007:8ef2 with SMTP id
 5614622812f47-57a0ae3ba1cmr30464646b6e.68.1795929635094; 
 Sat, 28 Nov 2026 21:20:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a35055486sm20897541b6e.12.2026.11.28.21.20.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 21:20:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 22:20:30 -0700
Subject: [PATCH v2] net: ftgmac100: receive Ethernet multicast frames
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-ftgmac100-multicast-v1-v2-1-1432e14da1ed@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQQ6CMBBFr0K6tqZTBIkr72FYtGWAMRSwLURDu
 LsFPIDJbH7y8v6fhXl0hJ7dkoU5nMnT0McgTwkzreob5FTFzKSQOYBMuZ+0pcDr0FhlQAhupy6
 QUT7wGbiCzMjrpc5TkbHoGB3W9N79j/LIUfBEEzbpRrTkw+A++4AZNu7frnjANSpZoNFVofN7x
 Kg7m8Gycj3KHL6m+FP4LVjXL/JH3k7xAAAA
X-Change-ID: 20261123-submit-ftgmac100-multicast-v1-a15c274f6305
To: u-boot@lists.u-boot-project.org, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>, 
 Jacky Chou <jacky_chou@aspeedtech.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FTGMAC100 driver enables local unicast and broadcast reception but
has no way to register a multicast group. This prevents the MAC from
accepting IPv6 Neighbor Solicitations sent to a solicited-node group.

Program the multicast hash filter through the Ethernet driver's group
join and leave callback. Start with an empty table and count memberships
per hash bit so leaving one group does not disable another that shares
it. A multicast frame can then use an RX descriptor only if its address
hashes to an enabled bit.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Use the hardware hash filter instead of receiving all multicast,
  following Jacky's review.
- Keep a hash bit set until the last group using it leaves.
- Link to v1: https://patch.msgid.link/20261123-submit-ftgmac100-multicast-v1-v1-1-bea28ecbd8b6@gmail.com
---
 drivers/net/Kconfig     |  1 +
 drivers/net/ftgmac100.c | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index 72b77064638..0492538b4c9 100644
--- a/drivers/net/Kconfig
+++ b/drivers/net/Kconfig
@@ -506,6 +506,7 @@ config FTMAC100
 	  This MAC is present in Andestech SoCs.
 
 config FTGMAC100
+	select SPL_CRC32 if SPL_ETH
 	bool "Ftgmac100 Ethernet Support"
 	select PHYLIB
 	select SYSCON
diff --git a/drivers/net/ftgmac100.c b/drivers/net/ftgmac100.c
index 5e74f976999..450a4230628 100644
--- a/drivers/net/ftgmac100.c
+++ b/drivers/net/ftgmac100.c
@@ -30,6 +30,7 @@
 #include <linux/kernel.h>
 #include <linux/printk.h>
 #include <linux/bitfield.h>
+#include <u-boot/crc.h>
 
 #include "ftgmac100.h"
 
@@ -81,6 +82,7 @@ union ftgmac100_dma_addr {
  * @rxdes: The array of receive descriptors
  * @tx_index: Transmit descriptor index in @txdes
  * @rx_index: Receive descriptor index in @rxdes
+ * @mcast_hash_ref: Number of memberships using each multicast hash bit
  * @phy_addr: The PHY interface address to use
  * @phydev: The PHY device backing the MAC
  * @bus: The mdio bus
@@ -97,6 +99,7 @@ struct ftgmac100_data {
 	struct ftgmac100_rxdes rxdes[PKTBUFSRX] __aligned(ARCH_DMA_MINALIGN);
 	int tx_index;
 	int rx_index;
+	u16 mcast_hash_ref[64];
 
 	u32 phy_addr;
 	struct phy_device *phydev;
@@ -331,6 +334,25 @@ static void ftgmac100_stop(struct udevice *dev)
 		phy_shutdown(priv->phydev);
 }
 
+static int ftgmac100_mcast(struct udevice *dev, const u8 *enetaddr, int join)
+{
+	struct ftgmac100_data *priv = dev_get_priv(dev);
+	struct ftgmac100 *ftgmac100 = priv->iobase;
+	unsigned int hash = FIELD_GET(GENMASK(7, 2), crc32(0, enetaddr, ETH_ALEN));
+	u32 *maht = hash < 32 ? &ftgmac100->maht0 : &ftgmac100->maht1;
+	u32 mask = BIT(hash % 32);
+	u16 *ref = &priv->mcast_hash_ref[hash];
+
+	if (join) {
+		if (!(*ref)++)
+			setbits_le32(maht, mask);
+	} else if (*ref && !--(*ref)) {
+		clrbits_le32(maht, mask);
+	}
+
+	return 0;
+}
+
 static int ftgmac100_start(struct udevice *dev)
 {
 	struct eth_pdata *plat = dev_get_plat(dev);
@@ -345,6 +367,9 @@ static int ftgmac100_start(struct udevice *dev)
 
 
 	ftgmac100_reset(priv);
+	memset(priv->mcast_hash_ref, 0, sizeof(priv->mcast_hash_ref));
+	writel(0, &ftgmac100->maht0);
+	writel(0, &ftgmac100->maht1);
 
 	/* set the ethernet address */
 	ftgmac100_set_mac(priv, plat->enetaddr);
@@ -419,6 +444,7 @@ static int ftgmac100_start(struct udevice *dev)
 		FTGMAC100_MACCR_CRC_APD |
 		FTGMAC100_MACCR_FULLDUP |
 		FTGMAC100_MACCR_RX_RUNT |
+		FTGMAC100_MACCR_HT_MULTI_EN |
 		FTGMAC100_MACCR_RX_BROADPKT;
 
 	if (dev_get_driver_data(dev) == FTGMAC100_MODEL_ASPEED_AST2700 &&
@@ -916,6 +942,7 @@ static const struct eth_ops ftgmac100_ops = {
 	.recv	= ftgmac100_recv,
 	.stop	= ftgmac100_stop,
 	.free_pkt = ftgmac100_free_pkt,
+	.mcast	= ftgmac100_mcast,
 	.write_hwaddr = ftgmac100_write_hwaddr,
 };
 

---
base-commit: d778970a189b977c14f93961d7009f404d895b5b
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
change-id: 20261123-submit-ftgmac100-multicast-v1-a15c274f6305

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

