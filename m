Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC376606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wQBpqaWM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYen7vLl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A934809B3;
	Thu, 17 Dec 2026 13:32:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QuHdd1s8y-w5; Thu, 17 Dec 2026 13:32:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5FB6811F3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514359;
	b=QDprMIqbIZfM/cm08ohNTtcYl20FnEsILxZvfYQzd3chCSjntA96U2oL77xWRPF6T9bW
	 g61Kuypn8qiX6OfzKX81RYtssWUJVwUEGlErKT+u//IQ3gEOy6nAltU+FrSA/K+GZhhtO
	 ebc1Zh2M0oCRnTZM2mAT7bwO6okqyp3PZGvSnmq4XS9VZ5z77rcJhwMxpSTox8dMfG2bc
	 ACn0Yvb3zBvhw5XNzc6k2mL8ZUjsxSMM36jvIQS1KqK7dTGkbH/BnmAqq1HiHA5CGtfIL
	 XWe8aV+SOG43nc4ubowuQrCXIsQTUtHphKjqiiSZy5NGyTeW5PmV/6CdrCdSOaYxauw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514359;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DlqBcFX6uCrirclntSRLVJPUzbIDftDPbNbZa4/0bqs=;
	b=kUwsjcurQABKCbq33/Gszr1cpoFwYNOf6My+fU0hNUCKEa9iemxLUGtyqLumqF/MaAEP
	 igBZ3u1aDVuP1LsTaZ5YrHyUhRBXjKKTYYaEI5xgOs+wW8HBjd8Sh8M6wqrxUON6Rqfe/
	 j8n9aWZTLwPhAabFDP0XmxsVIApb9JJh/U0Jr0VXbtw/0JrddTYpv2rbiN9IEpAG7s4ES
	 8SB7tUOuE92Hp/RBPESLFz5hjA1zJfpe4L1is8+L6St9NvkSoXqrTE+qIHhfLNkSZSSxL
	 zFWlsaCVxlTToOMa8oV5GFXCQUmOeL6dxNpuwn/tBpLlm3Jv9YjTMirG/TWFqEz+Qvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYen7vLl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514359;
	bh=DlqBcFX6uCrirclntSRLVJPUzbIDftDPbNbZa4/0bqs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wQBpqaWMLBREjYPX6wPc6VF+xju1nD371RD8CM6yGM/oVmO/TRSm08qK+2XSp5VtU
	 vHkmCNI/Hqf1AR5nPl3AhOv680AKkFpNsbr4hv6huM28alXcHkXAolW6dVuzdC9q4g
	 8Co2MrvtoPRaf6sXbVhBSXY92kW7lpc4cBfE1TgLtB4bicEiRC99eJjhMnPkVZtzE3
	 p8+XAl8JBfMDe63Gc9a9ht+e0OQaeGqEpxyUUstrBKX1quY4+0qJM51Imu18lyv5Py
	 YfY9zOR6M5F0qNOdLlsnRZhgQrwcaEdvBaexm/nJ5aXWiHFFdfozx17T/YZeuacow1
	 NXlBYX6hO5ijA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5FB6811F3;
	Thu, 17 Dec 2026 13:32:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CA1DE1836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:36:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BB67581F3B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:36:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pgvMcTZBqeI3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 00:36:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EBCA781F2F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::729"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JYen7vLl
Received: from mail-qk1-x729.google.com (mail-qk1-x729.google.com
 [IPv6:2607:f8b0:4864:20::729])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EBCA781F2F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:35:59 +0000 (UTC)
Received: by mail-qk1-x729.google.com with SMTP id
 af79cd13be357-945e6d9ceeaso24452985a.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797467758; x=1798072558;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DlqBcFX6uCrirclntSRLVJPUzbIDftDPbNbZa4/0bqs=;
 b=JYen7vLlYyOaPguZ6OjfTFHcNN8gVicDwYKAFmWlXFeG2MKdBA8txnO/V82mfF1Lwj
 +KHMjrzFtpnSJ/5sPMl0Z7JMdT5fy0p9V9RzkABsanseplb4SDNZCNO4tTxSiBWuuXkN
 fGVdPS2/srxuNqPN8XYf70lj1rrUgGEfW0nh5o1POAml8fbSLa0aGj2oAIMD5H5HcZod
 8vyLnVpTPo0U+y4ZCLbBgscquopGlLa0dPwqabHV8PRzCZMwM8ioUStGVrqW1cI52MGD
 jHA4pzX3rC4HsyBXWmHUkALsTyb+vAlQ1eUg8z01IL+iasfZATupmuJdCQxbbnB1zZNJ
 Ny+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797467758; x=1798072558;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DlqBcFX6uCrirclntSRLVJPUzbIDftDPbNbZa4/0bqs=;
 b=UMZMCe/MOxmknRViexSRVrcSSvtyhRddxRgd0qUI61r9b+4CsUEwuIj4aubyiF4h/h
 bPnmkVghLAedV27uVUwODj3dig06yhgyIXEasK1YybwMlODrTqn3MKLTDz456FjgBxba
 ju3IfbNzHZl+p9Lassr2FXP96usgQXDxSwHLYvq+JZgoHAp/1mFYuW/mmFy2NKyeRjlw
 Xch5U1B6itfNx9LMsHHcAfp95dQjGEcA+G8Ep1zEYR6YQFctrjgO7Z+oa8C0StasWU+U
 dc3hYCm9kUgDLpp089qFnRQ5c8P7iD3ReQMv3VhC+tjTjtaMeZws7hWlaSkF5ky0vwIb
 TlTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHfWFWJbwflXRKys/Qi+v50EqIYA80+1XJCgZndYuOZj2ThUpomoR78PmwmB8ikjjfq3At3Pxg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHOesKaphOQIDXpQ0eO5f2TCamgDrRvWRgNIaWhhjXikdue5aPS
 0V0vVBQcqOxmDODT/fxHMNPOyWTZ669Fm/PZMIcu8CvQ25/aEv93Q8q9
X-Gm-Gg: AZFdTZfW3F109emyXlhzATScUtW4sr9LTiJvpV5LMWl1UB9dAIv8FnGM4WKPnY7VtTr
 /TaG8CtNsXy6ZJb8PdiP4pTA211EFbG7DP9BNRlf7RY4duPxQJ9RVgzc1UJL70bXF1QdKqmce2x
 IfvW4W3Lsml1lSprD5jmieg1V3QnhUghnY9hHNcV/trbvl+gSfG8wET5ITu4bfQAp3GrOYJRo8G
 LnlxiaziQsEWX0Ylm9h7QPeRdP1mN6dzxD46VF2TxSkJ7/tzO3kZgmV3F0G7KaBI/nYKk1iYmwI
 VQ14aLqzRKkRAlj7Lkt2nyQNjqhEXaLJ+lrVYphgvC2GC7PSi0QFvKgVeFVttMFMLKqaNo0oU45
 ALr8e/bdalGabbWssRrefZ2LzF1dn9mcnD9r00NtUtSnzZzX/jYiIXWIR6ViMPEBXCsTkcDK52r
 sao5ER4kOHkyNruTVfFjcFvDp5tkkGgiCibPctztQTIC8IiDvUCs+TPjuHXDeFRPAIGSAfRN2Tk
 oQZXlp4trmXqnJtjDSTMYcxztKwlJ/xsc7Nhanauqs6PFrd2JBz/mEOjuCJJBFbVbEGzDG4snfy
 bBY1VBqTnRtLytJ8QjHtxeHl2iVWKz2Okv1qOvjgxa/8U6qSifhofzoYLpF6884xwl+vgjUgVJM
 0
X-Received: by 2002:a05:620a:6c85:b0:94d:713:da4b with SMTP id
 af79cd13be357-94f12b9ef59mr8136485a.61.1797467758161; 
 Wed, 16 Dec 2026 16:35:58 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:69f9])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm304428185a.13.2026.12.16.16.35.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:35:57 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Peng Fan <peng.fan@nxp.com>,
	Jaehoon Chung <jh80.chung@samsung.com>
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 u-boot@lists.u-boot-project.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: [PATCH v2] mmc: dw_mmc: Use FIFO mode without an internal DMA
 controller
Date: Thu, 17 Dec 2026 00:35:35 +0000
Message-ID: <20261217003535.183294-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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

The driver supports DMA only through the internal DMA controller
(IDMAC), which is present when HCON[17:16] is 0. Other DMA interface
configurations, such as the external DMA interface on the RK3128,
never complete IDMAC transfers.

Force FIFO mode for them, whatever the device tree says, as Linux
does. Add HCON defines and read the register once.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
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
index 7e1a6646518..f8f9ae072c2 100644
--- a/include/dwmmc.h
+++ b/include/dwmmc.h
@@ -125,6 +125,14 @@
 #define DWMCI_FIFO_MASK		0x1fff
 #define DWMCI_FIFO_SHIFT	17
 
+/* HCON register */
+#define DWMCI_GET_TRANS_MODE(x)	(((x) >> 16) & 0x3)
+#define DWMCI_DMAIF_IDMA	0x0
+#define DWMCI_DMAIF_DWDMA	0x1
+#define DWMCI_DMAIF_GDMA	0x2
+#define DWMCI_DMAIF_NODMA	0x3
+#define DWMCI_IS_64BIT_ADDR(x)	(((x) >> 27) & 0x1)
+
 /* FIFOTH register */
 #define MSIZE(x)		((x) << 28)
 #define RX_WMARK(x)		((x) << 16)
-- 
2.53.1

