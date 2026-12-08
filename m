Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724E5606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 11:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wItKWI1Z;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LwbNUyrV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4697040536;
	Tue,  8 Dec 2026 11:55:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HFRZoBpSbNjS; Tue,  8 Dec 2026 11:55:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 77EF1404F7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796730948;
	b=JV746Qpmd/V+ymnVFgFAZeVWfwR/KH20StBVyia0vpd9d2J6RBmk/fzh9LBY4uYq2VY2
	 tAXqQvVvE2wCzFGqZvtEQ7Ff5H9ajxcyKD5jOE8xYg62u+0I1V8TQFB6tqN2t6auct2qE
	 Qc98DfARHaNsrob7ywnaMCqpALNrjVYdH5PGMvsHtUAtvxbjKMQF+2gTKbaT+XX1PpBFk
	 UBKxKDzXPQFAEaYLZICzDDlSuWrqAwn4T3cgIuOfNTWiJGzfPmZO+9ab9oKq7X7NlbqZt
	 5OT/8tnAMLuqvzn1tNGSjJRa64qbqPln0ea4tU9SKsHLlkid4locdOrzqbvJiWuwgrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730948;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=25ZqbjfvDfzZwvm7oVvEAqXHMQTPfBKJptcV/QItET4=;
	b=LjGzJgzz9Gzm0EzhVBON5X6acBdAXt8no7SjW5A9KK5tmFmADPSUVEhEIVl63XIkMGnY
	 KPqKHRkLbkAtQbAACsyTc5+/1m56g4fU8sgrkPgHPsOfAd8i69ASW0z7wAmx3TJNdSl2d
	 ULcN44xsLK3IR/ipUhM1HyGPFh4DQyRmo3TolQ2ZQ2AaqkuFwTHAhPFCXA8inkjQWdNPr
	 D8gFQQbRAcXsSt2eUkteHS0tGSAFxf6lpwPCUW4pCYKw5rPC+3aM8UZMTM4dieeUk9dti
	 LmdKR0pdaP1OauRHUME+wtse2twWxYGBWMqcXoFhQeeo8JhOlOYxW1Mtu2QhMy/LeTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LwbNUyrV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796730948;
	bh=25ZqbjfvDfzZwvm7oVvEAqXHMQTPfBKJptcV/QItET4=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wItKWI1ZOtFc0c8msUYNi9uS0tMhZI1t6fZPMl9iWe+Hvs1vvSLNJ9om8nNPhaiTU
	 z5ZqyUfEtJ5w3+qTTVr8HC+dAIFDK22bBENt4PfVb4kYAYNOUfk1WOiEPP2PeuhLxq
	 2iRODyArg9QF+2XesDvTkk7Zn2fgZkb0c/4XTWzxfq9LoiKLNiu5ZP+9PSbM2oJtrm
	 PCTtfXW+rjGmsGFBt5Q4yUoqetBj4Sj8dqyOOzLjPZOk3P59kSWz6WMMjNkL1yGwN7
	 9SI5KbdIBLoX3BIeL0Ndj9XjGldiNO2izCEFDO4tZjm2xVXI5dzHzXWjJbA2uRw1zB
	 /0SgBEt9dYc7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 77EF1404F7;
	Tue,  8 Dec 2026 11:55:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B61095F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 11:55:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 11348404F7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 11:55:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dn2FMX_Kqqwg for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 11:55:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 254EB404E8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=LwbNUyrV
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 254EB404E8
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 11:55:45 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso51244345e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 03:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796730943; x=1797335743;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=25ZqbjfvDfzZwvm7oVvEAqXHMQTPfBKJptcV/QItET4=;
 b=LwbNUyrVQ+ykOb3TcHeI0ORUYh9XZahvxpVMhBnNXQjsY1sIVBYFtH6Y4cyBEiQe4a
 4pHCNSdJKehZd9D40gHqnJ6rUdoY6b2Vzt676D8LMho+0k/7AkHVEhNZpxgVknADUTee
 yrF+Q+66Okcg/gYc/LHp+lRrvqekFJ/5W2c1vq6So2OKSKqZkHo3SJeNyllu+evFp0qh
 MAdrTvwyiGw2xfTgfXLxRnkIelCDcPhNHxgs0rGqA3kBm9mW/u1Nx+QZ+cpvF13H/l9O
 4ebqL+s5L0fVORk1qBay1q01zfFT9flf1YQTUgFtbXbitJ9cXrZffxn1nFkdeehKne2x
 OrEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796730943; x=1797335743;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=25ZqbjfvDfzZwvm7oVvEAqXHMQTPfBKJptcV/QItET4=;
 b=MzwXCyPrv5mWKWU6DwUgP4g7O4DeSpOljCfrjPx1K7IJzmEwA/eAdhrxeGSQ/G5+8A
 TG9XEtANUbUWdLRVy8D7yP18CvZMGJNu81j4gLH0//xl+83n/bIxFQ3c0+yVEzsznswk
 FLQS3CZHmB93fzgzCtW9drlGVmGd2vqiYjCluurbqL4L46U48Z46MrIICa9soDF3nNHk
 BVr0DR5guZamC7FEtgFCUvh7mwdwPC26O1txP5FReWkl4MiQs26Z4zEfVPjuDLrQ2D6a
 jnzrDtPJ+mSvWTu62dyzGTE+p2uDZQqlzgtWiqwfu1zgh/46iXGv8EmMyXsdpayIMnQv
 6JpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHAq5LtDfs7mpA9JRV2TSzCivKvDN5jwdiPLvvwE6VCIPEKAtMuRGdJyf49vCcrXj3lO3HtFPs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+y/7u9A2souxyti4X7hEMYA00A71CXfchYjuJU9rN/gnmlEyvI
 UpYfpoE43ZP+VfQqhR1dtn80w0GQVZ701nMAty5G8SgeT1a4hYHf+42L5yVuBHpelBacytyQscC
 TrbPM
X-Gm-Gg: AZFdTZfdXxbr4qGtTtTBOFdaTJKkClsjhaG+leKaUU3SJZik8ku4QXK6/AdKe659xx9
 Bw802yXCf6Kc3IYpP8wakZmeroRirBAXQgzZvTPA6u+21Ikvg9vM+YHyGhYtYvRKCGduwS55mm0
 i51C0eRAoRAWxfKj8ydxJtDsAyg6coSWiUvco8eyEVJdMOR9+0j38Pnt4NzNM8ZpS1eZ7P98Gck
 epe/Dki7ENbQYup5/2sU2g3WeS8Ab4B4Nt25RSZmOM6PPNV9vRL3ROdWpaxfPIQqOBK2VETlo6v
 ABgsqkHSwN4AtO80DtFYfIPfg4IMFvdsLl7BURUP3GTDAPRUWi1rfzYTU/snTWPqYdB3EbndVUH
 YveA2oZwKxzUwKhGOaAdkD77L6NilFSyJuHADwuQ1m5/yw0wz5srjw1Mw9imq8VvpG2/f/tAibh
 VFMTowYmxPB91ZsE8kELYS3bggCBCGxh10ZpoWqfJ/clOy9y4OemQ1gyeldc2W8er9oeUH2Z80U
 a0xkg4xkQAJC14A6a6K3p8sCfjp450WXkuPV3oODHbfSl750jP/C3brQcPB5dSKOU2QXLXo80K4
 6xp/vtzQH9dTw28oFeXDoHIx7GHOoFTq+/KGespY9F7gqtcCejfeZ7aFlDQDJKuGFU4ByMITYQf
 aIO8pvNwL660BHwY=
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bbeb8cf058mr268301735e9.30.1796730943371; 
 Tue, 08 Dec 2026 03:55:43 -0800 (PST)
Received: from [127.0.1.1]
 (2a02-842a-9e22-0101-33d7-2a6b-f6c9-7af6.rev.sfr.net.
 [2a02:842a:9e22:101:33d7:2a6b:f6c9:7af6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174c08b17sm30203692f8f.54.2026.12.08.03.55.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:55:42 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Tue, 08 Dec 2026 12:55:22 +0100
Subject: [PATCH] phy: ti-pipe3: Fix parsing of syscon offset argument
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-ti-pipe3-phy-args-v1-1-3ab537f1c374@baylibre.com>
X-B4-Tracking: v=1; b=H4sIACnwF2sC/x3MQQqAIBBA0avErBswA82uEi3EJp2NiUYU0t2Tl
 m/xf4VCmanA3FXIdHHhIzYMfQcu2OgJeWsGKaQapJjwZEycaMQUHrTZFzTSkFbGaWs1tC5l2vn
 +n8v6vh/qmrtYYwAAAA==
To: Stefan Roese <stefan.roese@mailbox.org>, Peng Fan <peng.fan@nxp.com>, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Judith Mendez <jm@ti.com>, 
 Sebin Francis <sebin.francis@ti.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796730942; l=1494;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=5USgwG7VU4sB5svvcmVmSkiok6Z6DFRVi8DBUhDrHeg=;
 b=5pOBmjHrxYV56miPHjI+cM2H0oZhrXHlwkK/XIy/PNeEjlqf0Ncyyh4fGUhKRH0i/OFngnFFZ
 2aDDv01GzWCD66eHTyaEeoQD+0qiFouyqNNfieVAq+uq0gX6dqGCdWc
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 6184a9b10670 ("phy: ti-pipe3: Use device API for DT
parsing"), get_reg() calls dev_read_phandle_with_args() with a NULL
cells_name and a cell_count of 0. In that case cell_count is the fixed
number of argument cells, so args_count is always 0 and the
syscon-phy-power and syscon-pllreset properties are always rejected:

  pipe3_phy phy@4400: syscon-phy-power: missing args
  Failed to get PHY1 for usb@10000

This breaks USB3 and SATA on DRA7/AM57xx boards.

The binding has exactly one argument cell, the register offset in the
syscon. Pass a cell_count of 1.

Fixes: 6184a9b10670 ("phy: ti-pipe3: Use device API for DT parsing")
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/phy/ti-pipe3-phy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/ti-pipe3-phy.c b/drivers/phy/ti-pipe3-phy.c
index 080016ba417d..08939af9e75d 100644
--- a/drivers/phy/ti-pipe3-phy.c
+++ b/drivers/phy/ti-pipe3-phy.c
@@ -450,7 +450,7 @@ static void *get_reg(struct udevice *dev, const char *name)
 		return NULL;
 	}
 
-	err = dev_read_phandle_with_args(dev, name, NULL, 0, 0, &phandle);
+	err = dev_read_phandle_with_args(dev, name, NULL, 1, 0, &phandle);
 	if (err) {
 		dev_err(dev, "parse %s failed: %d\n", name, err);
 		return NULL;

---
base-commit: 903c9578eeb36d72f087082da494c605ddaed3b2
change-id: 20261208-ti-pipe3-phy-args-929e769c7aa7

Best regards,
-- 
Julien Panis (TI) <jpanis@baylibre.com>

