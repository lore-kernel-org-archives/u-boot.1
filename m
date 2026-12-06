Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BB9606A33C
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ifzje5bM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKq6Sluo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B9BD81153;
	Sun,  6 Dec 2026 12:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8a5Sb3Up9Gja; Sun,  6 Dec 2026 12:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCD6D810EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561016;
	b=lUMedhEYeXG0NUd6Q6olll8mwxDhg5O11VsE3wRZDq4Y8v+C69ZL8jdu3TqcrZMmP0zW
	 ihJT9FgmqSvfBtTPR8TiTOZIMJHKy2JgPGFT/jrYBzvuHtId9NI8dyxBIb3R/YLiz6c5Q
	 2V3rsV0rl7s4nD4+QuJYwUWC9KGjPGQkjlcyFz0F6uJV1mKhQAJC7yErZpcfyVgohrfN+
	 axz1svkogdmU54mhFj+MCUuYxuSEEiLTIdrqI5xrwkeEGl6PAdAp0lPg9FOXIlMNOR8rt
	 jN7IqgYbnuEt3K03HeK8B6lnPNUVDo4Q2GRnFj4O3w+A8c2EXBigosZ+Y1TiXX9/7LA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561016;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VNVLGNYQCqsDQS8l9Jsa5twSIv0uApekXu3v8MwRrVM=;
	b=QEA6/VE9DPvZsHlAZW/5azWTJCn//DoI9KqcPx++DB2/M7ORmiy5/JXacOIlv+U6J80o
	 hZ9gPmQFSfhVUukcsDIdwEG6U8GDIXV25tDR4vVH8BChwpI0g1hOtGe4FboBdcMmsIqvM
	 mcHR4LrAHG6fUaS7YOrhaI0G6RhEeo57rd5uI+VURPi0uCKGyGMvyp65EzFgB3X19KnKi
	 q73aPp9H9U2s4a9FGNnmLCjglkBkt0DZPq5DutdyfA/bh8+fQ+NO0cEGqFrQalcbhlBkR
	 ynbcVbJ4zUA6pwOrYAOV1HEFKKHqKWXvwL2Wytqge1M1POELotb2kXPTvYCfRjSxarw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561016;
	bh=VNVLGNYQCqsDQS8l9Jsa5twSIv0uApekXu3v8MwRrVM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ifzje5bM6yzm4fkAGcpTnz2uD+a6P0U2eY/ib+8diFgnftL+TBZJQLSRJMN/q+JKw
	 VoyoIGj1Or8Xz+HTnZM4z8DryiMthaif3beHTyOQCCsUEb1u/YGklQZ2beF4cA3Zkv
	 vIMq+S4uekR0pMhp7I961v+lE6uKjixO2sSxGlCGHEMyPSxP+L7ptifWKj1awkQe4K
	 ZAl2PQDkuX/Ov+zoiyMykVlb5UIr14GDYws+l2zAE+fUeuqSNLMSpljYum/4OKribK
	 ENX8udoeiA6RLTiSH2FAyVjcBPny/uy3nryxB6vuyb9b3DxS67J7punfCnAaLJzzXL
	 Fa2VvBLYg+7og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCD6D810EE;
	Sun,  6 Dec 2026 12:43:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BFB1876B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B191760629
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XszwJ0inLCsh for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 036406061F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QKq6Sluo
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 036406061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:24 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-717080a2d50so2137064eaf.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561004; x=1797165804;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VNVLGNYQCqsDQS8l9Jsa5twSIv0uApekXu3v8MwRrVM=;
 b=QKq6Sluo1ErVx8wTwKawROIyv9GOKZmhp6zBDLuMdRKad7gHJ4hcmnZuxbCEct0GY8
 eC9oRHFTDsV5oj2/81FDKdW9/fRXAk6eBpBYMKIZD84+1xLlcLzUyuEXNjvzBavxyuMJ
 R6qEM2L8hG532Cd+/SyIwTIT5Adh9ClE7yiDq6uVUuzg3vu3DQyPN7j5NDF6bQJHDEWF
 nPq4tnHXUM1Xq2tgr7+k5zHinxjR/iareNR5Lc0C3B4WwdGYG5ddc1yo1ylyO5CkVxn9
 fUj4gZr+QYRIkT/vw8lxMLK0Z9rxzGeYuyVC5Dm68Ap0ATGXehFHljjq17tq12gpcp7r
 Pfvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561004; x=1797165804;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VNVLGNYQCqsDQS8l9Jsa5twSIv0uApekXu3v8MwRrVM=;
 b=olv469mUXGxBAJoNyLL/ieEtzExREYsopg/h8xLjw3vXsSFBAodR4s/Ad571yz5yss
 Po34OzNUp/Z4+PlvBhYBSN8QK3wF0PvOXfCeuF7R8tiWdTc7YgTf5H1O4Uj+Byl1mSDL
 Tzph6FD/A0GeK2s9SbGw2R60TJZyUQ9xfXBIhoDeH8iON8rlD96uelf3JQoTuTfXeYVR
 gm0P+1v9GVwEo4Qp/NmR9vDMHfyEC68u0mZGJWztgkTfwPQ8U6kCCZ4JKN6RCh1RtUkc
 Z69EVTA8ejG/UkYY5QCCHpG/RP27cELTyE11MNBO7yQHSJE4LjG1nHfUC0yvlnx/AoHJ
 C5MQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEfWL9B388tvG44sEH9vJO9MKlDhB4ehakPXlL9pfr5UywL5hsQslzy7e7X6PoikLUkpEKsmQs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+8xMXv8xM8P64+Ny3weDN/0OREgsL0q1Fnqz8cq4ZAFizvHKuh
 cqcPBwXZiH4Nr18frw613MzdEQs02b5l8SbfBhbz8R3tHmEPyXWvGE6w
X-Gm-Gg: AZFdTZd1SGwsGBjyTjGlNsfRCLOa6i0hxxmD6ugNS0/D+2H9k+384if64yulxVsUWr2
 zosU3LFQwxC6YKJSW1vPowc97B141SwIpTdfW2YT1cJl8leM9paFVZka6/F7xnc9jQXp5Majxp3
 XwWmc2qfJuwGSv4j/lDXOLqn0z1Qiu7AI0CjTUFimsa9ETK+7TczbTG8cmabBk6CSOKEm5rjY/C
 e7RZZ/dKPEV5gLPmTuDEozFCYhrVogtHHcEH7+1BAUNElAU611QlwIPbanwx+pvdM6gnKXQGhu6
 j1cGGEqqxPHMwb0vB3fKVP7B4o67iEwIqD1fwMcBJFOOuyL9u2+Odu2cAD5j+yZgGUCTtE65VaD
 ISSOAXgYUql3plUUdi+/DAYZC46dah9D/n0/CegA7WYmErYSCG7ATByTh09jw6Tn/mJD9xJHRmE
 h+DJC8Vq81eF/keRp1UXEaYeOTDHP7KwzSNi9DZIUcFKOiNCvNRjamj5YQDMBdGyesQs1Tpw4St
 2G/qBj2eakpBJ3TZThShOgAac9GxwUe8YeBo1Cykw5ocFyxRIxkqJm/O7jleIZNIzkVzqYC52it
 qwHMC60g+KVhS64diWuoGbVUe3+1sc+npLWuI9J3cxckunaZuiAl+oi98FgZ2k9lNBxU3zXEWMC
 ExCnzC1m+KQ+Pac2uCSBN3hSLv6zYtNynocfugHZjh6H1arfA8VGZjKLhi2KnWYm5I4f6kQO/n+
 l9Xap3mb/6qWFUW38g8Oozncd5MCDLBIgpi1hr9zW2iUCF97SMrrQeFA==
X-Received: by 2002:a05:6820:2207:b0:71a:f2a0:a9c5 with SMTP id
 006d021491bc7-71bf203df9amr6126207eaf.23.1796561003794; 
 Sun, 06 Dec 2026 04:43:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:08 -0700
Subject: [PATCH 11/29] mtd: nand: sunxi: position spare transfers at the
 physical column
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-11-0b50b0d379ec@gmail.com>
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

Small-page NAND needs a read-area command and a relative column where
large-page NAND can change the column with random output. Select the
right area when moving between data and spare bytes. Compare the
current physical column with the full spare column for tail I/O.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index b7c2dcd3e71..05ca5c1559c 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -980,6 +980,26 @@ static void sunxi_nfc_hw_ecc_get_prot_oob_bytes(struct nand_chip *nand, u8 *oob,
 		sunxi_nfc_randomize_bbm(&nand->mtd, page, oob);
 }
 
+static void sunxi_nfc_read_column(struct mtd_info *mtd, int page, int column)
+{
+	struct nand_chip *nand = mtd_to_nand(mtd);
+	unsigned int cmd = NAND_CMD_READ0;
+
+	if (mtd->writesize > 512) {
+		nand->cmdfunc(mtd, NAND_CMD_RNDOUT, column, -1);
+		return;
+	}
+
+	if (column >= mtd->writesize) {
+		cmd = NAND_CMD_READOOB;
+		column -= mtd->writesize;
+	} else if (column >= 256 && !(nand->options & NAND_BUSWIDTH_16)) {
+		cmd = NAND_CMD_READ1;
+		column -= 256;
+	}
+	nand->cmdfunc(mtd, cmd, column, page);
+}
+
 static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 				       u8 *data, int data_off,
 				       u8 *oob, int oob_off,
@@ -1001,12 +1021,12 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	const int nfc_step = 0;
 
 	if (*cur_off != data_off)
-		nand->cmdfunc(mtd, NAND_CMD_RNDOUT, data_off, -1);
+		sunxi_nfc_read_column(mtd, page, data_off);
 
 	sunxi_nfc_randomizer_read_buf(mtd, NULL, ecc->size, false, page);
 
 	if (data_off + ecc->size != oob_off)
-		nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
+		sunxi_nfc_read_column(mtd, page, oob_off);
 
 	ret = sunxi_nfc_wait_cmd_fifo_empty(nfc);
 	if (ret)
@@ -1116,9 +1136,8 @@ static void sunxi_nfc_hw_ecc_read_extra_oob(struct mtd_info *mtd,
 	if (len <= 0)
 		return;
 
-	if (*cur_off != offset)
-		nand->cmdfunc(mtd, NAND_CMD_RNDOUT,
-			      offset + mtd->writesize, -1);
+	if (*cur_off != offset + mtd->writesize)
+		sunxi_nfc_read_column(mtd, page, offset + mtd->writesize);
 
 	if (!randomize)
 		sunxi_nfc_read_buf(mtd, oob + offset, len);
@@ -1226,7 +1245,7 @@ static void sunxi_nfc_hw_ecc_write_extra_oob(struct mtd_info *mtd,
 	if (len <= 0)
 		return;
 
-	if (*cur_off != offset)
+	if (*cur_off != offset + mtd->writesize)
 		nand->cmdfunc(mtd, NAND_CMD_RNDIN,
 			      offset + mtd->writesize, -1);
 

-- 
2.53.0

