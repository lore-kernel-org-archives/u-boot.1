Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42C2606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TKtK9ATk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSyTRJpf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8525F8214D;
	Thu, 17 Dec 2026 12:05:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eIzj6JhuTZdA; Thu, 17 Dec 2026 12:05:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CDBF282154
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797509123;
	b=m+EYAfTMIdM9MnnpKXrlELuQxKaqjw9YxP9s3UhR6Lc2ys21l0UIUkznK2/K58pj0cuv
	 3M+vPBORVQK6nynDOdoA0n3tvC+r92xxNvKFzUFHqNz+F3DYd8Os+KifoznqCtKn2BUvh
	 kf2R0BzAJ8C90w3eyn+ncZG2iktBTPtIDeArVa9pLOl+mE09kTIVDPcqQRnrLcf+hRTpF
	 vo0aqGciPQ+CBaUtcBhv3EWX+GiCK4uttOeJIOHRr1wWmsXU7+8kwij14wseo7f789dnB
	 aKzHVBCtClCmx8TB+JE4Pe3pNv11oFn65lpw79CagVn+fbfrWbiuL3Cmi0h6WiL4eRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797509123;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gDEl2b4UoHYzMR40PyunDflH0LyVsP62cRdSNg3PnEE=;
	b=EQVvOa2L6UrUk+XND6yF9kvBritJvUy9gRx9TCM0CJtEaBB0J6pvZksFGPz9iBQsSw7J
	 +WwGd2arutbC8ImJLhw/VjwPAiUlziDGhQmBz888Xb//5hBns5YM5hQxFcngShFsuC7a7
	 5E+Yzp+gJcIbsqMzcJdy1ybdghs1vSGFiUEgEonxfuJhKkhyY66CDOzrIMykhKBW3ARmC
	 Wm+5RWVIvrGCFAGZED0kV8Zf3KIziDTJWf5hdub7gMxMbEtjwPpo2dHP+uECA4mqMKovv
	 OlKfMs69rN8PiZSSk62RqiHIBArQBesiegUFdLpAge6ZAvy63MUQDMaGYPfliDypbvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797509122;
	bh=gDEl2b4UoHYzMR40PyunDflH0LyVsP62cRdSNg3PnEE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TKtK9ATkW1/xXYSkP8UJeKOdKjDXqbQL6wO4i/wkAVxflu7b4vsSS2h5zJRvEMWi6
	 YYC7yOmPyVrMgpUqPMkawqGPt9fsBsHt09GSjnmjsR1bj1SD035dDcuQ1A5sNCc30+
	 qs8jxOsBsIjp03ZS4BAhwwTsbPwVb3kOu/pkss/ifoEodcS81O5FvKrwKjAkRV31Hp
	 K9oBmo22CA7s8v1gtqZXEQMXk94wlXOVQdqPIskimUrz5tKwRvrt+LZ4YLY9mK0lPx
	 9hyiKoBmYuW0Z224Fk3oR6StZf68brVrthnKllYsxAmuj0iKX9vheto+eZvcQFDd2v
	 LOfxhmpp1AwfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDBF282154;
	Thu, 17 Dec 2026 12:05:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C54B105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:05:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2E5DB60EB8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:05:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rD5YNlJ6FpH9 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:05:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1A43060AE3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=KSyTRJpf
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1A43060AE3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:05:19 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-491971ac844so517557f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797509118; x=1798113918;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gDEl2b4UoHYzMR40PyunDflH0LyVsP62cRdSNg3PnEE=;
 b=KSyTRJpf/D+pgJzu5Bc9ZKllaR/IeIg+7TQj+Mbx4D/SJKlmbjp/evtyN6n57e283/
 EccXgfKeuKMlzTfDB/t68YZAOHK1EHq0Tg5/PpUjT2vn+uXtcMS5vGvSY0XHfWT22Gmw
 NiBOjf5FNZb7MpfIb3j24hfwS83whCYiX4vv15WvfWIdlzoj6baPHCDwC/mQDMKdJKV1
 HELjScmbUOx8WBEDsD1gXJ0EldzplK88ne4PAjdNTW6mFi9jGOf0HzR5PCkNfTU1kbCH
 uqRNOflDzdXjg9/XNIZzIJ9ucKU+JUvIKbT4ncAF9lNuesxKrmimZK/lpcxgosunVQLR
 bM3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797509118; x=1798113918;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gDEl2b4UoHYzMR40PyunDflH0LyVsP62cRdSNg3PnEE=;
 b=BW5Mbv3h+7HEmiSlVD4+phsAEXrXHdVTaTVzWAb3GdjHilvv1aKqiBvImmh5LGM4L/
 xptkIz0Wvn0ZnYk9brcuxmZKboCQdLoz5lvAGr3qTRfQToXjCsZVPzVE+8tzjDLMAsWo
 VET8T+5PVOHzCEbG71BS8aZm9aolXzJk5YqBb1E3oUmw0MzOgTN+JOXR44KsujW07c+d
 YmLZD28BV2ka6bKQn87XuLzNp03hJjKQoMKR/KZOWj9JTtyFOixZfMff79vHo434szbx
 x2SRwySGcWSIZxbXXgNz9ApX34xER4iaUxBH/AKP9jNeA7mtP0j0QzG3AqZ1jgD/LykV
 XL3w==
X-Forwarded-Encrypted: i=1;
 AL+hErE3eWPmP4tg62pt0lAHrdVsGs3xsM70sCLJPOGP1q3asqPFjA8y7ijje9IHQj0U/TT9my1WkHg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEIJEvRXUbgsG8xBWSgZzjLY0FhceYETwon4lA1B+DppkZZSzbY
 jnnVAtueXL5OiTcpatZf60Sy9Kd8NqMI0pLPb5mCIvPEgfllQg9OofXE
X-Gm-Gg: AZFdTZegqDgqd23pr2VIgj4AjuPTDo52ff9vTTEJ+w3PU8K972rN3oqpvkj5i1zXDIJ
 sWJTifdg1G4zChfilryoOw2TzjmQN32MpjSF2hXOmJRK7Qo8AIfa+lz6PgLsjY44h9Z1gz32B37
 uZUFwoGLwDihB7soYVnzpBoCXXMSPEi82a2DhVJfNZ93XN/Lba+OCfBWis4ThOKeRk6Uig3KRDc
 /zZAlGsooD5vXsHoaC3VgHcpqhn08Ryh/i2tqVo4eAEN1mo74KLyOe7EfMCJpQKaRLyay3KsQEq
 lsygklwna+PPMUQwSd86YYQ4dcxd7+yHLmo99WhQbdjd5F9nuJe1u9sg6Y0npku2yJnHKMvMWnO
 sN+0J/4Zkt2CsZeCnIT5Eqo4jIZzE+e+pNrZ83wdFvWZR/i3FSLHS5IryOfL2DeZ7m9HmPLvucT
 sju9RJxJ6uncwdfsbjPc+ig9YOvcXAaswHtin1B3t8sUyAavyeCYQSm/jwGknzwFTQzJSpjinSF
 xBPzNFnz/AVp5MABJ4aRwfDYOvrnS/PMnv5SPqdHGDAhsx3NBp5YrY1mctJHE26CLwY3sJCZuEY
 OCN/P5wjA6YvSI09UXQopYIESyo3djg0g95YPXvGb0VvZ5qHzBG1g8+JJ361GGS/j0bfpiud
X-Received: by 2002:a05:600c:c173:b0:4a7:9006:b176 with SMTP id
 5b1f17b1804b1-4bd9e0b40c4mr24328285e9.7.1797509117816; 
 Thu, 17 Dec 2026 04:05:17 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2898sm200614695e9.12.2026.12.17.04.05.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:05:17 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Peng Fan <peng.fan@nxp.com>,
	Jaehoon Chung <jh80.chung@samsung.com>
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] mmc: send CMD0 again when CMD8 times out
Date: Thu, 17 Dec 2026 13:05:15 +0100
Message-ID: <20261217120515.2998765-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A card keeps its state across a warm reset when the board cannot power
cycle it, for example when its supply is a fixed regulator. Some cards
then miss the CMD0 of the init, and CMD8 and CMD55 time out.
mmc_get_op_cond() then tries CMD1 for an eMMC, which an SD card never
answers, and the init fails. A second CMD0 brings the card back.

Seen with a Crystal Flash FLSD04GHFLT SD NAND on an Allwinner T113-S3
board, whose card supply is always on, as in the recommended schematic
of the SD NAND. After Linux used the card, about half of the watchdog
resets ended in the SPL with:

  Card did not respond to voltage select! : -110

The boot ROM still loaded the SPL from the card each time.

CMD0 has no response, so CMD8 is the first sign that the card took it.
mmc_power_cycle() cannot help: without DM_REGULATOR, or with a fixed
regulator, it returns 0 and the card keeps its power.

Add the MMC_QUIRK_RETRY_GO_IDLE quirk, enabled with the other
MMC_QUIRKS retries: when CMD8 times out, send CMD0 and CMD8 once more.
SD 1.x cards and eMMCs never answer CMD8, so they get one more CMD0
and CMD8 timeout. The init goes on as before if CMD8 fails again.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Tested on a T113-S3 board only.

 drivers/mmc/mmc.c | 17 ++++++++++++++++-
 include/mmc.h     |  1 +
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
index 4835ce0c64b..0ab083e386a 100644
--- a/drivers/mmc/mmc.c
+++ b/drivers/mmc/mmc.c
@@ -2983,7 +2983,8 @@ int mmc_get_op_cond(struct mmc *mmc, bool quiet)
 #ifdef CONFIG_MMC_QUIRKS
 	mmc->quirks = MMC_QUIRK_RETRY_SET_BLOCKLEN |
 		      MMC_QUIRK_RETRY_SEND_CID |
-		      MMC_QUIRK_RETRY_APP_CMD;
+		      MMC_QUIRK_RETRY_APP_CMD |
+		      MMC_QUIRK_RETRY_GO_IDLE;
 #endif
 
 	err = mmc_power_cycle(mmc);
@@ -3032,6 +3033,20 @@ retry:
 	/* Test for SD version 2 */
 	err = mmc_send_if_cond(mmc);
 
+	/*
+	 * CMD0 has no response: CMD8 is the first sign that the card took
+	 * it. A card that was not power cycled, for example after a warm
+	 * reset on a board with a fixed card supply, can miss it. Send CMD0
+	 * and CMD8 once more.
+	 */
+	if (IS_ENABLED(CONFIG_MMC_QUIRKS) &&
+	    (mmc->quirks & MMC_QUIRK_RETRY_GO_IDLE) && err == -ETIMEDOUT) {
+		err = mmc_go_idle(mmc);
+		if (err)
+			return err;
+		err = mmc_send_if_cond(mmc);
+	}
+
 	/* Now try to get the SD card's operating condition */
 	err = sd_send_op_cond(mmc, uhs_en);
 	if (err && uhs_en) {
diff --git a/include/mmc.h b/include/mmc.h
index bf685a06a50..a4c2eec9b79 100644
--- a/include/mmc.h
+++ b/include/mmc.h
@@ -350,6 +350,7 @@ static inline bool mmc_is_tuning_cmd(uint cmdidx)
 #define MMC_QUIRK_RETRY_SEND_CID	BIT(0)
 #define MMC_QUIRK_RETRY_SET_BLOCKLEN	BIT(1)
 #define MMC_QUIRK_RETRY_APP_CMD	BIT(2)
+#define MMC_QUIRK_RETRY_GO_IDLE	BIT(3)
 
 enum mmc_voltage {
 	MMC_SIGNAL_VOLTAGE_000 = 0,

base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
-- 
2.53.0

