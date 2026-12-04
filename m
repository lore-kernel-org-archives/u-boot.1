Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C486E606A330
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B74YBn5X;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWTXuGfC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D50661020;
	Fri,  4 Dec 2026 18:15:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9SzNIYqxvdMS; Fri,  4 Dec 2026 18:15:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6A91610B2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408120;
	b=DMqG3LnicBdyzIwELGkJooRwp8CYWReOUwbBbUXUpvfnpqbS5H++c5WT5UMq8rBLctWp
	 fiY4XTlqDMfUUTAXKnduxQ/9aeruW1LBwel1I4KZSZzVByNlxSHJOZHZSHpWp0Mmxlf2D
	 1brf1Y6A5D7nrkVBB95305eYDFPwNZQ3atKNRkt0k1KmJeL0TzEgBY3LpAJlFNiYcQSY5
	 G+8DtD1Snt4snUiuxevr19L5bLFWy777LGrqX3vR2FpMekLk1ZuZ02f2IIR3jDIRVYUte
	 cP1rvDWd9Y0IKZOhthpYaFEhoN+nW4gwiypX8UQOPX1ABp+q7sl13EbIGZowD1Y1STg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408120;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8QrJc0SuYJve5wwvk7VtvZClm4E1AMAjAV4/PpUIwns=;
	b=U0FslPGt65s60sSG/AXIZSy2exOtDXQWDG5TFvtJbIrqGjv0xpJYH0Le1HgRqzb6pxA+
	 JWAQFlXMqLpe0XZh9L6HenyJqF2GH/W5/fnAt0l415g3JJdtq3Pwmk+/r+Ef1vhcuE94W
	 evQpm1m1BND7NNZZWXFo6F0VGuP3zV4NzK6wWwT1xFOWCKoOlTg/R/x4872aoqRVqaiLN
	 DVvrM0ZGnszzWikyuW9QpOyV5T7wh7HZ6qWmoqeaoBA3t7dUks6o3HMT1INvSa+S/lZzl
	 LSWPESW1tyDJU7UFcV8Oz/4c6TT8LaeJw/ANQDlaeHaQMxl91955jy7EaPqttFu12kg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408120;
	bh=8QrJc0SuYJve5wwvk7VtvZClm4E1AMAjAV4/PpUIwns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B74YBn5XTcu/0T50JgrM7/KH1EnWQaajQviquH17j5UdKUnpKqD1t58d2eQc01LR2
	 sKhEst7jpRTUy3Ea9xgt8JlWaTzzXXcw+MVig23EwCAX5xttUato6kuevTF2IkWbwM
	 hPTr6Ap/6eqgYNmnOM+iZei/t6xlygb7lt+tSKnlOqVRcFyGPrbxCj+uIyBbJHfcL2
	 bf+R1tvdQ8hzLZXHuUoKLMC4ajSPkOvz8UU/GN339vIn+5LJjsSYLl+/cj8hwru0Hp
	 C1QSp+djFB6gS37l9dWDttEZZO3vAAQTVorWvGY4wZYEI0LfcdFNYgSPpEgcP5lAWl
	 e1qyKWU5vDCAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6A91610B2;
	Fri,  4 Dec 2026 18:15:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CBED09BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B1FDD40EA9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y8lkZvRrcCyA for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:03:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B276940EB2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NWTXuGfC
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B276940EB2
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:31 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso9985385e9.3
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796403809; x=1797008609;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8QrJc0SuYJve5wwvk7VtvZClm4E1AMAjAV4/PpUIwns=;
 b=NWTXuGfC9ZPBkD53DmVKuN7qGgjCbxLZ6GSVD/TaYmHuS3gnMIqTjEhTcMz3BvrlI5
 C/q6tMLYADmFYp4DrhTs5a/c3XozMzGTzYVt2AbZxT6GCHnIdcSBsljhAebFQJP/G4fD
 hHD2THv1cN3iKSb4Su8nMs3z4zarIf89+annxwTLhXHNAw3NYS5xRha4lH1b/x89y8f4
 3syJgTHp/IzQg+qSU4pSPQdjMKH1wyfLNbGow53VMs48xN3jx6Y6l0/lTFlwABx45paD
 ayTYfuPCnP7DN1YN+pFcOWKETl1n8yYNJn2B887qPlPlSAyi4J6wIVf6Wp1zF+hqYUdQ
 HLOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796403809; x=1797008609;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8QrJc0SuYJve5wwvk7VtvZClm4E1AMAjAV4/PpUIwns=;
 b=EtS+KiEeiLFcsCTFvtLeWET+cS0e4sVK1biTow57ZpmViBlUmt8LyEsBCCj8Sbtg9s
 HUEwtd5/owrxiKeIYUPTdbffYg9vAohyp6Hb7CMJq0cxh2a4ugGT/MOszFQ6v4JxkDZy
 YEvHcMXQwO/6q527suqZd+hCw+VFRDzq7FZlwl3JiNemvk9q1ZDoIMCfaEMJGK/8hPtL
 3/lIy9W7sbtkJ6Vh1AQZdjzv+TjG7gmTEXwMTaCzwG1XZQBMY7N4kGqBfjzvoiYvu32+
 yrc4KmK9Oa20MGS3uP3pXRcu1SFeGE6vb5xwtJT4srm9yHcGMSvhgsvO9K+H9iAa+NnE
 9FoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHYtsZDMges8fUDCU9KZQmXqbnFlKFki9cUQIerxnYIV2G6RE//MK4H52WXlL4wPW8s60U+Jug=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+dWdKCWZxIVMGpiU8E92wPmKmSHAlHhkX4WD+ionoTS3aMsoFo
 7l22DRPPu/l+frU2E8UXsXgTC64jqH17K7oXRmthfvZj/K/GSP9GAs1j
X-Gm-Gg: AZFdTZf+CPu3X+VrwmmHGGNtiYlW1AnRLo9Z7uQsFnn/5jsXO2GhSAFEO2EJnmAy71e
 pBSdqollDVHCjr02VLqzxOkcPPlP1LZ9HC+tNqQtBwTSgse6TRPDZCAfQd69BXOpIHiVEjmTjM+
 z59xCCDg00BnC78f5z2w5VJYiUm0sT5NmQjyNF/LNkbiX9Es/Fosyu+kB8sAN5UIxPbfeHUI/aY
 EgGAuynjHthFWRbAxkx9dKjKHXrGCNYuPwXsG4A68W+aVnO3e5ODdds/WrueXEB7mgOQPtfSdwU
 0CJXYKHaIXxN4BC5rYG2BEq9Un+bxkwWspk40EvRAaR8SX/3ydWXnazWGqHbI1OMTZs/vKjtlRc
 p3zwwreNb1GiLhl1EtrYCcWEbSgskveaOIHJtfOfb5/1jNVrEWpCoQm7ROpnn2YMQinUfSRNg9v
 IuZGnaG3hM6X6uCh7Q/gEaV/Sxpby1pG4RloZtXrcYeIZR/Z99cBcYkG9ZNrl0qM7Uw+XtWlPox
 BujMgiopVWx2JyvwpS16qLGaLjqtR6WDai0VP7Btdc/YBT09f+kxuSUD19nFVTtCEhKxiNu2nn5
 fS9qFOUdRG1ON/Nuo12zPI8PhTvhz7AFl84vzUOz5hBU0jJzIeN1iCBDVlrLNN2daFvCzb0gRS6
 OT4MZNeW99kmydB2hxQUG7RqA/hFfyFItCw==
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id
 5b1f17b1804b1-4bbeb8b930emr55257875e9.18.1796403809089; 
 Fri, 04 Dec 2026 09:03:29 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm124705105e9.1.2026.12.04.09.03.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:03:28 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:03:22 +0000
Subject: [PATCH 1/5] mtd: rawnand: sunxi: Read ECC status before OOB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sunxi-nand-fixes-v1-1-b84f63a15fb2@gmail.com>
References: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
In-Reply-To: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
To: Richard Genoud <richard.genoud@bootlin.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Hans de Goede <hdegoede@redhat.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796403805; l=3445;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=Vl0joMWVpREAYXd2rZtWLwJh2FZl5RHEQulYrAb2OUo=;
 b=3z7buOpbjVWX1tNRKQljDlMOtPO+4pVaLgw7pHdJ9n+CI0QFcsdFEkr/wJxqg6FAze/DhdAKP
 7thIHNAdkdPC9DgzoKTNPMGEh06jqASaXwFDnwm+5aJGvH5yaAyVmdX
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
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

sunxi_nfc_hw_ecc_read_chunk() runs the ECC read of one chunk, then
transfers that chunk's ECC and user data bytes from the OOB area with
NAND_CMD_RNDOUT and sunxi_nfc_randomizer_read_buf(), and only after
that reads NFC_REG_ECC_ST to find out whether the chunk could be
corrected. The OOB transfer is another controller command, and
starting it resets NFC_REG_ECC_ST. So by the time the driver looks at
it, the NFC_ECC_ERR() bit of the chunk is always clear: an
uncorrectable chunk comes back as good data instead of -EBADMSG, and
the check for erased chunks with a few bitflips, which only runs on
that error path, never runs either.

Before commit 2e6852a84184 ("mtd: rawnand: sunxi: move ECC_PAT_FOUND
register in SoC caps") the status was read once, right after the ECC
read, and used for both the pattern-found and the error checks. That
commit moved the pattern-found bits to a per-SoC register, and the
NFC_REG_ECC_ST read below the OOB transfer.

On the NextThing Co. CHIP (Hynix H27UCG8T2ETR-BC MLC NAND, 16 KiB
pages, 56-bit ECC per 1 KiB) this made 'ubifsmount' fail on a UBIFS
that Linux mounts cleanly:

  UBIFS error: corrupt empty space at LEB 575:<offset>+3072

The page at fault is erased. Linux reads it as all 0xff, after
correcting 12 bitflips. U-Boot's 'nand read' returned chunks 0 to 2 as
0xff and chunk 3 as descrambled garbage, and reported success. Chunk 3
has a few bitflips, so the controller does not match its all-0xff
pattern, and an erased chunk is not a valid ECC codeword, so the ECC
engine flags it: exactly the case the erased-chunk check is for.

Read NFC_REG_ECC_ST right after the ECC read again, as the Linux
driver does in sunxi_nfc_hw_ecc_correct(). Also check the error bit
before trusting the pattern-found bit, in the same order as Linux, so
that a chunk is only treated as erased when the ECC engine did not
flag it.

Fixes: 2e6852a84184 ("mtd: rawnand: sunxi: move ECC_PAT_FOUND register in SoC caps")
Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 49748fddf80..6a4113d342f 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -842,9 +842,15 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 
 	*cur_off = oob_off + ecc->bytes + user_data_sz;
 
+	/*
+	 * Read the ECC status before starting any other command: the OOB
+	 * transfer below resets NFC_REG_ECC_ST.
+	 */
+	status = readl(nfc->regs + NFC_REG_ECC_ST);
 	pattern_found = readl(nfc->regs + nfc->caps->reg_pat_found);
 	pattern_found = field_get(NFC_ECC_PAT_FOUND_MSK(nfc), pattern_found);
-	if (pattern_found & NFC_ECC_PAT_FOUND(nfc_step)) {
+	if (!(status & NFC_ECC_ERR(nfc_step)) &&
+	    (pattern_found & NFC_ECC_PAT_FOUND(nfc_step))) {
 		u8 pattern = 0xff;
 
 		if (unlikely(!(readl(nfc->regs + NFC_REG_PAT_ID(nfc)) & 0x1)))
@@ -863,7 +869,6 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
 	sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz, true, page);
 
-	status = readl(nfc->regs + NFC_REG_ECC_ST);
 	if (status & NFC_ECC_ERR(nfc_step)) {
 		/*
 		 * Re-read the data with the randomizer disabled to identify

-- 
2.56.1

