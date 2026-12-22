Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AF5606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 13:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ajXY/VXP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/06xN6t
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7E4F80AB2;
	Tue, 22 Dec 2026 13:57:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hjNgzo3W5PnO; Tue, 22 Dec 2026 13:57:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A13A80BE5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947863;
	b=R65xsQ84T6HT4R36E+GeQ7hLf/1TZMz+BvTDRFmXtc0rkPjv2fWJUUouQlgzPl1QjmYt
	 pfJZZlz718vu21W2DoQFhpYRsQyyN72suNU8mIPa0cjm5HOWIHEkKL58hHvqufDlaoe4B
	 cNWnpbrkvW4nDVpDE3436EQAjuvCDzh0V+xdmeJTmnRxYKCsDI8rP4GEN2KnmZepqojF+
	 dEZkJLNusuJlVR5KMto2Gu2g5kFqQpnZHM7DLXjcn1QamzgLwgr1LVUny62f/L/Eno+ld
	 pGQJswr1CgQjwFxL92qkWCr2nqtc1QogsRE3wzr5IgUHWJ3c00rezmu6KajZ4rW1IOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947863;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GEeJ4vYF3FZmwrrauBsphlSbRq4x3uowdQvFdHzgWc8=;
	b=kMnurRqg4xnSkKsFsQaWcJWcksv8ULNStQD/rAWeYsBMBgDmCesUBJibKMT56LJCVIgI
	 atN68UewdJj9hEpm1nmq1ovtJssuBSqbPJFWv6eV2Af+dYVqOimx5gh4VeUYKIe5WgAez
	 EJHRm0ju09EQt2FVGqGa/aIToWUyuED9dX0T3qNGutz30NB8iu1on1PXDysU6ajSHg9n3
	 9xTL+tcMtdJkq4xTWGjqgfJuCtYvrl9lDn7Mi8+MZAX0Cy0Ig5TUHAMbXSwCJyTrAB/44
	 c8LEk69/CZ7z5yTHptQ0dogsun5aD3JSvhM+HKtXTKgIP0pfucg2D5ECva3vtrgqLlQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/06xN6t";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797947863;
	bh=GEeJ4vYF3FZmwrrauBsphlSbRq4x3uowdQvFdHzgWc8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ajXY/VXPVCKPIX9TPQFDSb04rReXbB32yPm0wDOEuMRK+oJ2FBGKObAS0lHixqbdO
	 p9sKNMYQ1A+WYrSuTB1TpEX6jE47mOIiNUKsvAbJkqtsFvImIq1NzMW20Zv63161Ig
	 /xAr/ppyMSOoj+7HF7d10eAlBmo46u17BfYvtqALKcQrOXXG1GzvYH68RHwnIpI2Fq
	 9KV9+njuIe/jyV22dsV1IH2NXV+QQKCpwnwpVl8Eeysig4PxlMJ1EiKriZtHe5fbCB
	 X//x41udoUWXlFnO+s68Ok+nQizXGdcizef4IsH2HArrEQrrti2wv8KKHaOx4Wab4P
	 49PE1eIgs1Hgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A13A80BE5;
	Tue, 22 Dec 2026 13:57:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 934DF3B1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:34:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7A75980C55
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:34:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o4aJK8ojZ3YE for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 12:34:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BAB4D80B86
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f33; helo=mail-qv1-xf33.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s/06xN6t
Received: from mail-qv1-xf33.google.com (mail-qv1-xf33.google.com
 [IPv6:2607:f8b0:4864:20::f33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BAB4D80B86
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:34:14 +0000 (UTC)
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-92110499585so7326996d6.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 04:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942853; x=1798547653;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GEeJ4vYF3FZmwrrauBsphlSbRq4x3uowdQvFdHzgWc8=;
 b=s/06xN6t2vE9NFs19wSP8nolVKhQnIf5u3oqdG/PPaW6GymKsPyr38xN/JB4HtNsGJ
 5R1KIX3C9eojaNTuZFrSPlMpw1aEt+ieWysZqzxEAC8X8L7YBhbZPAmCUZ3c8Yv3w2Ak
 LJgUa9XPuB+P8KwcOWoZCfvhLVdsr8s5LSyWX67DfkJ6suqTEZxlqmDPP0FAqlrIxL09
 ayPx2VEFvxB9WeR/c/lgNUbTBoD+ax21zE2I9ZhTVQHiD3g6gboaXnwbUR9j6Xer9NRY
 8CmJbbW564ZE4Ewmgt3Q9PS2xjcdw2SCrRdRN1FhwfqmESuYZECxLCfqwOzQMso/vxAw
 W7uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942853; x=1798547653;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GEeJ4vYF3FZmwrrauBsphlSbRq4x3uowdQvFdHzgWc8=;
 b=2l6peiDcuTG/Nh+ncGUWedidWhwTkOAt5TXZKEpZsZ2/dvtqvjkUxSvNVcZRW6+rA6
 5jIzweX/XTFYmQiqpBumUE1bwkprQ6SRuJxGecfuL2EGUUl4o1rsBtInIgXTe6Wz+bIi
 HmYJUPZeMYR/NhuxMliawBRnLRflbo30Gou6Szb4lncar2PG8JurqkkeMwr1NI0ncCi7
 1j1IJIJGn9a8Uvd/Rrj7IwHqA6HRk+/uMGqoqHwCYQ3Tw+C2ohIBetWyd2uP4sCnGMub
 NDd79i5z8yazXxktUXYwhy3qRuu3U53FTFJUoiMqw8Jf/97dJ7ovFAXLYSIPBKh899LF
 3ejQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEJUapZFjjzLrpDdlx+nJWifFKR6bqaWgF+IQ9PWtAd9XGkfX8DguiK4xcsDZBPPp26RWh9VNw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHaJXmbLovuM85mc2zKT/VglHwPDWlvLAh6p3XbeztMjTnhCrOB
 FbfAoSch5DiYkybBJzCeVZbtIVF1zJbIuYOlIFz7jzkXfvNctmS2meX2
X-Gm-Gg: AZFdTZfYjYjVo/wIuRK5dOy/rRU0drduFjCOHgmemPeURsjx0cXAWyY3E74HTWeb8po
 WaPgF6cnWVhhap4s4WrMYQ0i1uti932N5dGW1MZIKb9cC74Yf6c/c4WjW7+G1tYpGWvKiqqAe7p
 c4ielxOpEKsxIS1jDwJDMKY1xDH4egKG8Lb8xxQx6HHgOUJE011WhJPZF74BQK/hfuixtBmYPQI
 w8bQ3iUHJ0dwEC0IxtUeHBdawPGf3nvisst0wywHYcycsaI/2mAdzubKoNx8HjybH57is4U2Ibi
 AVmJsCHWf3fRuNKaqL8t1Upvo95MwtW9qjZT8vwxiJRyHjUjMfATfRlVEFogJDpVXsyECdj8nrN
 iUyIYOlCxNeerGkB/kKujQcl9sjJHvG6QN7EpmkaVA7FeCNQt5rnl4iV+k7EuOe8l56QHqW0cOt
 QGCxF3YlvFkcEusEhEr6/yJA6isudMH3eHNPlJuKFHro5vR1i3XRBpIeiaZb9hO/quBWNcgGF9h
 tlzJ/4pxg0p6pzfk4KtFNFAi3z2rm7qZ6qgE5Nq25hKmOnjaLMff5m7TXEK4rHH6LsxJfZg6Zxa
 P5zZB/80+ZtKk9jmG41xawj38yXis7olpOwqbuPD/D3wvuIXgvxNkxnOWWqhF1AacK8t5lphlQQ
 Y4A==
X-Received: by 2002:a05:6214:3003:b0:921:3766:8301 with SMTP id
 6a1803df08f44-9249fd81612mr34116276d6.30.1797942853011; 
 Tue, 22 Dec 2026 04:34:13 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249eee1920sm19508676d6.1.2026.12.22.04.34.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:34:12 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Peng Fan <peng.fan@nxp.com>,
	Jaehoon Chung <jh80.chung@samsung.com>
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 u-boot@lists.u-boot-project.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: [PATCH v3] mmc: dw_mmc: Use FIFO mode without an internal DMA
 controller
Date: Tue, 22 Dec 2026 12:33:45 +0000
Message-ID: <20261222123345.178778-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 13:57:35 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver supports DMA only through the internal DMA controller
(IDMAC), which is present when HCON[17:16] is 0. Other DMA interface
configurations, such as the external DMA interface on the RK3128,
never complete IDMAC transfers.

Force FIFO mode for them, whatever the device tree says, as Linux
does. Add HCON defines and read the register once.

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
Changes in v3:
- Move the HCON defines below the FIFOTH ones (Massimo)
- Add Massimo's Reviewed-by

Changes in v2:
- Reword the commit message (Massimo)
- Add HCON defines and read the register once (Massimo)

 drivers/mmc/dw_mmc.c | 8 +++++---
 include/dwmmc.h      | 8 ++++++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/dw_mmc.c b/drivers/mmc/dw_mmc.c
index c2424d7875c..7ca95d4fdad 100644
--- a/drivers/mmc/dw_mmc.c
+++ b/drivers/mmc/dw_mmc.c
@@ -681,13 +681,15 @@ static void dwmci_init_fifo(struct dwmci_host *host)
 
 static void dwmci_init_dma(struct dwmci_host *host)
 {
-	int addr_config;
+	u32 hcon = dwmci_readl(host, DWMCI_HCON);
+
+	if (DWMCI_GET_TRANS_MODE(hcon) != DWMCI_DMAIF_IDMA)
+		host->fifo_mode = true;
 
 	if (host->fifo_mode)
 		return;
 
-	addr_config = (dwmci_readl(host, DWMCI_HCON) >> 27) & 0x1;
-	if (addr_config == 1) {
+	if (DWMCI_IS_64BIT_ADDR(hcon)) {
 		host->dma_64bit_address = true;
 		host->regs = &dwmci_idmac_regs64;
 		debug("%s: IDMAC supports 64-bit address mode\n", __func__);
diff --git a/include/dwmmc.h b/include/dwmmc.h
index 7e1a6646518..fb895917bde 100644
--- a/include/dwmmc.h
+++ b/include/dwmmc.h
@@ -132,6 +132,14 @@
 #define RX_WMARK_SHIFT		16
 #define RX_WMARK_MASK		(0xfff << RX_WMARK_SHIFT)
 
+/* HCON register */
+#define DWMCI_GET_TRANS_MODE(x)	(((x) >> 16) & 0x3)
+#define DWMCI_DMAIF_IDMA	0x0
+#define DWMCI_DMAIF_DWDMA	0x1
+#define DWMCI_DMAIF_GDMA	0x2
+#define DWMCI_DMAIF_NODMA	0x3
+#define DWMCI_IS_64BIT_ADDR(x)	(((x) >> 27) & 0x1)
+
 #define DWMCI_IDMAC_OWN		BIT(31)
 #define DWMCI_IDMAC_CH		BIT(4)
 #define DWMCI_IDMAC_FS		BIT(3)

base-commit: b93210ed5f54bd80c4f42c451731613526beb517
-- 
2.53.1

