Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE60606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hBEhrdbU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtiqoPfL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5624981EE9;
	Thu, 10 Dec 2026 23:10:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBCdrlQXxgQO; Thu, 10 Dec 2026 23:10:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 175E6820E6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944207;
	b=KqSAZBnu8WOHtfCLturEMEglkff2KQwHIYOf9w1iDJSZ6afjENsDXX+4dTD74NkGg6rx
	 IGN6enoQy26XlyWP4WUYKWy4sZrDvgD7C5x32sT/LLiQGr112EPP7BKDsiwnjEMKyUuX4
	 9OfLmHcYR2Q+mQPCyrD8tMjg1bSd/plybF9b9YhjhjkDEAXIA+OBSh4bcyu0pSupa5hSw
	 7xWpRQlO9W+5gzpye813y1LhE9fY/cDMCMYKpe9a/5VZzK10i+lfYj4lTKcZoOyUrSutU
	 szWOZ2hgM89wtIcMb9Pm3u8McdSEV3j/qDELNp4fOPqHUBRykR5hflfFf2QTC/ZcXjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JaFrMKh4fsvh3IShGuGQ23hZyCc+bIsrPl0VhtTDNxM=;
	b=KEIwLjBom3HzgSALlmEbvNtvGGZrjzLLrbG3j8eBMVOOc8/O1GMzUP0UI60ZeVuIp4+q
	 Z5/5T9FCcKuJ7tOE6J7jaVehX4x4oesMgR+W63LVOZY6CeIakYlMl/iOKoTqS1tvz/r7K
	 ygfU9UAY7mK6b3f1ZKSrC7X2uisYim50EWmRaKivca+Cbdq9Qm5sbYnxF+Jt9hp7tEp65
	 jrt5do9hw18flLf3h6TUMW3gk1HAbkACDxgf/AbTDVPFc8IqriNFdO2czxuysHK86+ivX
	 WL6F9XFWEjpegW+4p7eZZ8xvSleKFqxWWTEpuCeBAXuC1zjUnAbTCkaD8ZxnBiCZOog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944207;
	bh=JaFrMKh4fsvh3IShGuGQ23hZyCc+bIsrPl0VhtTDNxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hBEhrdbUHs7Ir+JyGFfVe5E+9WUjQyQoRU0Lecp5lv7AUtANOZBCglBkxF1DBSHoU
	 9aUpv4tHeiQJ3ltE0D+LTSKuXU9Ebct0NMpD3/nh6b1tA/4d/U8hqOjTa7JrKtIctn
	 zWisOAiLbkzfGAN5Tv19l8spXCYmwWcSt+Isk1ki2G6hnLWS955tL2m1krvpKNUaAa
	 LrlpE/CmkOV0ZYv+5007DY4VhF7VebJszv45KohsnpdAknj7E602eZJTcvEb63MhSy
	 NrYIt9a9TpY1eNsUeqh0XCrqB0uz8FWnKiN4pyZmNoipr3MKOvfwj/RyAY0zGh0fi2
	 0YT6LYFvgmNTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 175E6820E6;
	Thu, 10 Dec 2026 23:10:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 00CB6325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D496260BC1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T5t8Ov-jNsS2 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 863C760B7B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AtiqoPfL
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 863C760B7B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-4e4a4d77e5bso54312b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944184; x=1797548984;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JaFrMKh4fsvh3IShGuGQ23hZyCc+bIsrPl0VhtTDNxM=;
 b=AtiqoPfL79bU6YwFopX92uIfuYPy1S2o8L3R4+V6cJvZxzx86QJtfThnhdH9LY56rf
 PZKfU8BdcS7Y2oOmnBFfMXsEGCi3QGyAg8FUrhyg8MdlRLrgLCNiPlqI0Q9Ejg0G0N5v
 RlxqznWe9dhyqHu3iDDzn57w4Hq7BDIAeCHIy4RM449THRMIkh80Ef90anpIhrMDqhjZ
 XeOCqoahLNhFab9GUhPHwUOL4frruVHOLRzAnqmKPZgIpDC/MGZ1E3sKo1M14Fz1OUHM
 5yHtbTNOfhAJW5Sn5jeGaydsZ/OLw34QS8N2WeA4EtM9sijr9l9nwoF8SApS0i4Yh1/1
 oOPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944184; x=1797548984;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JaFrMKh4fsvh3IShGuGQ23hZyCc+bIsrPl0VhtTDNxM=;
 b=mdWNfzvZG5SqKHITxiDZC6chdlJZFOdhYNCrScWPAOmjMkMEZbp9pMGfVk7HwAvfRd
 fyA5iWBjQ+AHbDFjwqcTejypL/8MmdlwtYMtKoUCD0veit+s0aEdKm5Q6g0ZgaMqks0C
 rXbjfG1KWBLfOGAH91xyB+Ac3VuP8NnlCrgGlhUvq3NxdguG24brsoAwxMRPj2zQxh52
 YNk86ZrKsEjm91n25sxxKb7/l3Eir6v9J83C9VfqwAEdTih/a/wDn/JKrNY2yTi13OMe
 5QxAJ8SkVyZImGgyfZGxhnquYZDG+zJPbOE7l4lraqZPfWZfa1C+i0bdiw3lIPs1V2z3
 0cLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG2ErVcT77qHmtD5hlQgMbk463grqG4d5BkdFNPCs3xCpRWaJvocDH3jxaxh/dNJ6agQvHiaCw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFZtN6+eIBxQAyq7FNtZJv88HT1R1zHV6dNqiQ7aT6lnEM8Y7Oo
 0JRADApRndjQdLN3F3H3vpoH2xMNNvc/o5s4586SW5XyftCEjGAYk7vx
X-Gm-Gg: AZFdTZd3GbipCdXSk/ccSUnqxwOc+BQx6XMXpLmTgrm9W3Uit8DcXyFWZQcTK83AbVk
 ogP4IVoBl6lc0Sw10bSW28Qi16lNnhqK34nE8AeoZgtxpWFeE4fYdclxwS1UMESkC19ooAZyW61
 9hClXu9IspSArFzqAZqf16ksjSyjna44qzstjB2QScQsZCrXCznn68MKpm5NLdcbv9nUn3kqfR4
 rGtopAgSsYYydqK/eonEcXUjHuZry6zWD+4BLGtzreqr2UM7Cir2x2Tujmi9mQ1nSrvgOsUyuri
 y0Izli6yZG8kEszZbC0YzKH//5iXv4qJRkxTbE4S+ts8GGitpna30N+l94bRBTSEGSkVqyGXyom
 yZ93p04LHUKnna7QTD2v4RIW5sKQ3HT5e2thtRL6vRwlEHeLKPNDTeMms05uE4rj85ujLoyT7uf
 DdvyVud1dqg2O53Yw5hELu2te2I2Gwjc0bYvvnYZ+Qjhm7b1vihR3TPSShiDWMIVprZk8gCvu0M
 P6Zx1KGKrp6G+PNbuJsdKW7+lzoknjOfyY2Y93Z+HBOumULXJ8A2te6VGW3Jv+8wIuJeHux1t0T
 FBZ6Cs1FBpMcHwW2gg7NEj8rt6RXq75fpVhIS/AZXUXNzqZjPX8sYlN/RQYuogK3wcHC2NRv8Vg
 /oCmXqneRyceQArZwR/X6OrMzu2yHdR43YNWe6DWU+r8nQPz9SVg1Vzzmup+Ino4b4PH5WI1teE
 WB259U5rdp72i7TvEOJKS8Fer83mDeCdbR9UlZv63tBq2C5iiyZNgmYgCKu9p2F/J7SV04LGir7
 H0=
X-Received: by 2002:a05:6808:16a4:b0:4d6:9133:cff6 with SMTP id
 5614622812f47-57fc9d652a2mr257276b6e.29.1796944184309; 
 Thu, 10 Dec 2026 15:09:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:26 -0700
Subject: [PATCH v2 24/29] mtd: nand: sunxi: share protected OOB register
 accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-24-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A PIO command handles one ECC step at a time, so the first protected
word is in hardware slot zero even for a later step in the NAND page.
The layout already supplies the number of bytes to transfer: four for
the fixed layout, and zero or more whole words for the variable layout.

Pass the hardware register index to both helpers and transfer that
many words from the same register bank, as Linux does. The bad-block
marker still gets its existing treatment before writing or after
reading the first step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 46 ++++++++-------------------------------
 1 file changed, 9 insertions(+), 37 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 1c2e5132281..dfe3616b69d 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -949,38 +949,16 @@ static u8 sunxi_nfc_user_data_sz(const struct sunxi_nand_chip *sunxi_nand, int s
 }
 
 static void sunxi_nfc_hw_ecc_get_prot_oob_bytes(struct nand_chip *nand, u8 *oob,
-						int step, bool bbm, int page,
+						unsigned int reg_index, bool bbm, int page,
 						unsigned int user_data_sz)
 {
-	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
 	u32 user_data;
+	unsigned int i;
 
-	if (!nfc->caps->reg_user_data_len) {
-		/*
-		 * For A10, the user data for step n is in the nth
-		 * REG_USER_DATA
-		 */
-		user_data = readl(nfc->regs + NFC_REG_USER_DATA(nfc, step));
-		sunxi_nfc_user_data_to_buf(user_data, oob);
-
-	} else {
-		/*
-		 * For H6 NAND controller, the user data for all steps is
-		 * contained in 32 user data registers, but not at a specific
-		 * offset for each step, they are just concatenated.
-		 */
-		unsigned int user_data_off;
-		unsigned int reg_off;
-		u8 *ptr = oob;
-		unsigned int i;
-
-		user_data_off = sunxi_nfc_user_data_before(sunxi_nand, step) / USER_DATA_SZ;
-		for (i = 0; i < user_data_sz / 4; i++, ptr += 4) {
-			reg_off = NFC_REG_USER_DATA(nfc, user_data_off + i);
-			user_data = readl(nfc->regs + reg_off);
-			sunxi_nfc_user_data_to_buf(user_data, ptr);
-		}
+	for (i = 0; i < user_data_sz / USER_DATA_SZ; i++) {
+		user_data = readl(nfc->regs + NFC_REG_USER_DATA(nfc, reg_index + i));
+		sunxi_nfc_user_data_to_buf(user_data, oob + i * USER_DATA_SZ);
 	}
 
 	/* De-randomize the Bad Block Marker. */
@@ -1168,7 +1146,7 @@ static inline u32 sunxi_nfc_buf_to_user_data(const u8 *buf)
 }
 
 static void sunxi_nfc_hw_ecc_set_prot_oob_bytes(struct nand_chip *nand,
-						const u8 *oob, int step,
+						const u8 *oob, unsigned int reg_index,
 						bool bbm, int page,
 						unsigned int user_data_sz)
 {
@@ -1186,15 +1164,9 @@ static void sunxi_nfc_hw_ecc_set_prot_oob_bytes(struct nand_chip *nand,
 		oob = user_data;
 	}
 
-	if (!nfc->caps->reg_user_data_len) {
-		writel(sunxi_nfc_buf_to_user_data(oob),
-		       nfc->regs + NFC_REG_USER_DATA(nfc, step));
-		return;
-	}
-
-	for (i = 0; i < user_data_sz / USER_DATA_SZ; i++, oob += USER_DATA_SZ)
-		writel(sunxi_nfc_buf_to_user_data(oob),
-		       nfc->regs + NFC_REG_USER_DATA(nfc, i));
+	for (i = 0; i < user_data_sz / USER_DATA_SZ; i++)
+		writel(sunxi_nfc_buf_to_user_data(oob + i * USER_DATA_SZ),
+		       nfc->regs + NFC_REG_USER_DATA(nfc, reg_index + i));
 }
 
 static int sunxi_nfc_hw_ecc_write_chunk(struct mtd_info *mtd,

-- 
2.53.0

