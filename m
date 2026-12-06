Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB761606A330
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kzohYPKL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP5Em165
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 873DC40764;
	Sun,  6 Dec 2026 12:43:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TCOQWe6mR-dP; Sun,  6 Dec 2026 12:43:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B97E540707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561038;
	b=NfQn2RbghFLuV+rUqzvqikCq5O5o2ei0F2fFppubKDJIMnXyQB07ro3lhpNvd9IPMcgV
	 g5uGewJImfI1tPoOWAp5nlUyDTFyvK7+D6xvlsvNWtIWsfog3a35CKXuY7uEynlbsne0+
	 JDEoZWCdlxKOqA3y/NuwtD6LJ/9K8985aBXS/qit6i1/QtYR2SO9RAqeghNQjjgkh3gt3
	 wgL/d5FzXp8/bANjOWKhRV044k7RjyPiWV9ZEqlV4KPfrvDG4rvKGNe/oItD153V8H7xn
	 XUdJOzALsM4J24xuNjNE9AqBr2TiGJAdGD/Gm+c2Naqu2poj03RAiQiiz8X+h00kZ7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561038;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oq5sgzDQ0vH8nCvc3fL2C0bwAqXhplM5qmKLf4ajp98=;
	b=JWLyr2UAqxx1/nZhWGMRW6jVkk8ZYi0EoGKGXrO9muNDCCIogFCrXwUt5yp/U7skFwVW
	 VkPWkaVwF8ByJ7UmJpllPGgjMdMYcdPjelXriMhQ66VcWxCRWtjHhZgMhVpyZJVq9uxTL
	 /43gLpcrmmnUNVJ2/OYZu1MwkDP1+EeS6C4OfiG9eanE9ElWEiEf93U3+J1AnZQCorFuM
	 S3WkDMPeXonzk8ELXw4wmQVXBWbDgMUdnI10T8x3S8VhjBZc7DsNYuLIve4YYn/V786/U
	 wb+jltEFR1VTjWoP1RAT/o1rbb2G2W6tnU2gM4nO6WpaVbkZ6Eo8YS/mMvONkW4piCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP5Em165;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561038;
	bh=oq5sgzDQ0vH8nCvc3fL2C0bwAqXhplM5qmKLf4ajp98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kzohYPKLubPP17EdIhrtTCEAanv2BrZdzYOxPP/CWDkiXF7eZERUufiMFvLLgtSRn
	 T6gM3XRWZxT7AXtu2QOrx5gAvX1BbGe1jElaISJxRWl8MNUuPJcfpNCxi/XZkLsFFu
	 bA/Vsw+alie/C0toaeD36GtCubbmyPOz8Yl5rU04+vkVBCs6d42/b9hhnxbLoSvCoy
	 bWKck47nE3J7rJcFeTfaVlYA6CEXogos1W5WeVmenfmCVuZOvrZOdAJVf1B4D8CMH4
	 3Uwhgw7pIjszzZHbI69/qIJZyVBrs+Jka1DTkz07ZDG/QH+he1YHWltDMDOSFpbo1Q
	 +HNjOofN6vTig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B97E540707;
	Sun,  6 Dec 2026 12:43:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BA2AF76B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AC4C440733
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LDiDYYE4YwBV for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E703A406E8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nP5Em165
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E703A406E8
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:41 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-71bf012f440so1500487eaf.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561020; x=1797165820;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oq5sgzDQ0vH8nCvc3fL2C0bwAqXhplM5qmKLf4ajp98=;
 b=nP5Em165uibjF7UUDTic3iUF3gnB3KY6QcERK4nMyg2PqdtWvbNeJAF+pB3bZ5/YhA
 FGetJ3zVnfhfFrO9EQJRdCZyxoSsh0qp9xg9twZL1lanLsEIuCvSP+FT8dF+lN3Bg/O8
 YriQh2K0uk0HlEdMpTKlL5xlxwewCWrdS7SBBm0CJF0WLQW67s3gJe9CumZS5CPzCJNo
 PnjA1JLks97RaHFhHP/jyvb17zqifUGXZc7lEdehRJSTqyebd0kiJ0BhKeVEsoG24nbK
 zg6qbpD1PkVnVNDaBMtVpA2QF5vbr8g6qmfj4AEGoT2+Pji1FmU4TE4aYt+UPYbm92ZH
 9dnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561021; x=1797165821;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oq5sgzDQ0vH8nCvc3fL2C0bwAqXhplM5qmKLf4ajp98=;
 b=nuieZvx1dfcUnTY+e4rrqccHsLwYAAhRf9+Gepw/hbQ5vlAmryhHk8tSjuQEBPF5oF
 TtbQwaOm1cD093siL/pHG4ASXWU7pTYVYrmGWjLu/SLopqHA0JE6RwhYANtjxoQGNwBj
 fuSk2OIsc8J/zI0UCBCkBSlEifteTjUPFL11gy1vm5oWug1AMtXhaWLjQOg8O+0CQggj
 exLPrKaqgVRcd9xMc3rDutiUJOkvoMQepee/9+/CpaE6qTMT9r7UswaTFeIYJcjcPCfR
 zOZk+u+p0Bo7b4dVlGUogfmMIH9RfRflJyrsnndbGhsp1Yjfjm14LO8a58O2f1T+dXbO
 VuRw==
X-Forwarded-Encrypted: i=1;
 AL+hErFPHcJDScpeUFoTija28n/zU3nIiedf/Y0pS12ZX4Mrqz1wWyl7/4nEdFmFz1NNG7d8INCK9wQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+emYW2m9hSkT4M+OsFq/8khyMfJT1qOJ2K/VPKn48k3VtqqbmG
 q2Hs5PRrbipu0WfFfqO5yjLTLfae/DDbss3jJSQ3ZO/IF9UjFxEvtb4u
X-Gm-Gg: AZFdTZdCWQcHjzoXHaC1yirXC+HJcUW8k/J4bsTDPItpu9WFAuh8M+8rhK1jqA8/OET
 qFG7R0/m/Z1hclxKdd/cW9/458DRDN+ymV6FKgp3ltxs8oQALKbqAvjv001COak8ekRWFi28QHF
 KQvcBnstGU5sFUkogY20zCiAnG7LN2p6nplodCTWeVHldL6FaqWlwoYChEmei1S6AZa1Vc0H7Uq
 tunNv23SFGqZuyuEqfU0549QeRwRSZicmD7GNjytOcU2jdCHfI+CKeYdGDT1XHtK9euBanqaspG
 +/kvWmgmfenfHhEEXGkUA+re3fOJ2NEYTFIfbN+qBoybvkTKzlvLg5EeKiyGP4EFCzJULzykCzv
 JIxdJszWQ47xDtZTG0W5WB0Ak1SU64TR11fYeVUVKhUvw2IB14rja0CesuhuAVpmZlhjJQiYFWW
 9b9cz+MobpTM+z/QmrhXoh0ETvL15kc8BDiMWb6jbAjyyR9bjf4vZh9lZ0dUAkhq9rCOA5bi+zG
 c3P4B//ZjzML6mXGsecrAh1TmU2LMSKibFisH0ZYrn0nDUGc4IFfjlT4PaMElEPwSz7frpb3aMF
 aT6qTgAcXt5ErWJnqVWeRO5QIv8g4/fPUESwt7XbiECWMDgZzix5bNDIAjQnKP185y9U7ziylV/
 kkLsej16v92j+7kSd1NCXFRfqQFageGysBRUplNh3UfY+25GIThV1FskDKGQZVAu6ky2EeUsp5u
 +sMfwrK2+sZKOiwCZDasZGxbnN4OoXQ+vciMgZpw8sxUmwvxkLIXYdSB0XdJLo4LfijF1ChmAfD
 7em
X-Received: by 2002:a05:6820:8598:20b0:71b:d08a:504a with SMTP id
 006d021491bc7-71bf1ad0f0dmr4389179eaf.12.1796561020601; 
 Sun, 06 Dec 2026 04:43:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:20 -0700
Subject: [PATCH 23/29] mtd: nand: sunxi: avoid redundant PIO ECC register
 accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-23-0b50b0d379ec@gmail.com>
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A10-class controllers report pattern and error bits in the same status
word. Use that snapshot for both and read the correction count only for
a correctable, non-pattern step. On H6-class controllers the first PIO
step overwrites the first packed length register, so only the remaining
registers need clearing beforehand.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 4ff9d2bf22e..1c2e5132281 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -894,10 +894,7 @@ static inline void sunxi_nfc_user_data_to_buf(u32 user_data, u8 *buf)
 	buf[3] = user_data >> 24;
 }
 
-/*
- * On H6/H616 the user_data length has to be set in specific registers
- * before writing.
- */
+/* The first PIO command writes the whole first length register. */
 static void sunxi_nfc_reset_user_data_len(struct sunxi_nfc *nfc)
 {
 	int loop_step = NFC_REG_USER_DATA_LEN_CAPACITY;
@@ -906,7 +903,7 @@ static void sunxi_nfc_reset_user_data_len(struct sunxi_nfc *nfc)
 	if (!nfc->caps->reg_user_data_len)
 		return;
 
-	for (int i = 0; i < nfc->caps->max_ecc_steps; i += loop_step)
+	for (int i = loop_step; i < nfc->caps->max_ecc_steps; i += loop_step)
 		writel(0, nfc->regs + NFC_REG_USER_DATA_LEN(nfc, i));
 }
 
@@ -1059,7 +1056,8 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	*cur_off = oob_off + ecc->bytes + user_data_sz;
 
 	status = readl(nfc->regs + NFC_REG_ECC_ST);
-	pattern_found = readl(nfc->regs + nfc->caps->reg_pat_found);
+	pattern_found = nfc->caps->reg_pat_found == NFC_REG_ECC_ST ?
+			status : readl(nfc->regs + nfc->caps->reg_pat_found);
 	pattern_found = field_get(NFC_ECC_PAT_FOUND_MSK(nfc), pattern_found);
 	if (!(status & NFC_ECC_ERR(nfc_step)) &&
 	    (pattern_found & NFC_ECC_PAT_FOUND(nfc_step))) {
@@ -1082,8 +1080,6 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		return pattern == 0xff;
 	}
 
-	ret = NFC_ECC_ERR_CNT(nfc_step, readl(nfc->regs + NFC_REG_ECC_ERR_CNT(nfc, nfc_step)));
-
 	memcpy_fromio(data, nfc->regs + NFC_RAM0_BASE, ecc->size);
 
 	if (status & NFC_ECC_ERR(nfc_step)) {
@@ -1107,6 +1103,8 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		if (ret >= 0)
 			raw_mode = 1;
 	} else {
+		ret = NFC_ECC_ERR_CNT(nfc_step, readl(nfc->regs +
+				      NFC_REG_ECC_ERR_CNT(nfc, nfc_step)));
 		if (oob_required) {
 			sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, protected_oob,
 							    nfc_step, bbm, page, user_data_sz);

-- 
2.53.0

