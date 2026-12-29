Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC89606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EQdbqJv3;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ANjZXRo6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 480454051A;
	Tue, 29 Dec 2026 20:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zwL5ACgWHp4h; Tue, 29 Dec 2026 20:10:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 77F2E40518
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575019;
	b=G4E/4mVmEy9/Fw+PlBBJl6wNTvVxLbajlOc6enacX/ekkS1mLro1EVS0jteVgWr0UMj1
	 vTir5Xw/MZvP4imTdpc9rylqoS+UuO0YElnYuND3qfE69YwamlI8z6xaYTbxRLcLCdAVH
	 Yxa/kWeYzlgIqFZMqm7au8HxwHHm54QwTZjVBH6TtxKDmJ+BIroCO/MaKZEx/xNAJArFB
	 8tCFZ6/z1M7tTaLwW/COWQR753VtKRJhL2d4YXV81FPJxMnJ2NAsACNi+rc7t6Sj+Gkcy
	 p+86+ximSenVGS4nmqbMKbZT7W+gbOzvGmWX18TH/VAjbwCiv8yuA5L03wGQ2MjRqng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575019;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=le3GSd32Ewr2Z/Yio79i8AT82TvjtxiuIisAsoq2Zuw=;
	b=QUPXxFjP4L/ymj8llRbNkozUq+Gtgh12BLLxAKEqp21/G1mvhJrCcTormLSv/S0+2vdJ
	 dlOpdm3nvufCrvKLdQWthp4sH4wk2DWXcE5HkbnPukIoiqeFLzbVFOLCPyP+SYhsjYDTN
	 u1kZ5pA1hgY+SglDRIHkq99LjMl6stz/0yjtkWkbTTW942EdlO8gurFx8x8+7dFriMh49
	 p2sFOJixy5/7DXDADYIECm8VxgYB2YYSPJae87tuHFBR2iD+qjQKU1r3Fatsla4Xe0kMg
	 /rKZLSY4CrGVjqLAAxkMsGFNmH3mA3vqsfTwoMjMWQWx4qU61E9UpYyGug3KeVQoQ0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575019;
	bh=le3GSd32Ewr2Z/Yio79i8AT82TvjtxiuIisAsoq2Zuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EQdbqJv3p/NrnOghHeMZt2wakKrmWfbAwZXlG82ES0opaWZD1kDeHUJ+JcRr8VbQn
	 UlSLz5iiSMvU33mRpjGMdlgMh8/z3kKSgjffLyXbHnJzcsydnMANHW/D9JA9g1mAWP
	 IUtOttThmoP3NGU8mk8dwR8oT7qTrUqtvcu+q3B4HFRV80GUVQjLWvW5kMKkW1sZdZ
	 mX6TLKXjHmGME21eftqYF6zlFUBTENgrbxrVfd1j3jXr5UfsRtmFiFlfmUM22iY3J/
	 UcSTXbqyaycBfO+kr3c8RyNlZhWVX4CFQyNu7sI9R0hUlFdxrGk0tWc6IFHw8dxzDL
	 5isk+crx7MlOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 77F2E40518;
	Tue, 29 Dec 2026 20:10:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 77A40296
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 694BB401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XVG2oSPMOH5D for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6CF3640127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=ANjZXRo6
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6CF3640127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:14 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4f16b711e33so1486490f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575012; x=1799179812;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=le3GSd32Ewr2Z/Yio79i8AT82TvjtxiuIisAsoq2Zuw=;
 b=ANjZXRo67UnZbFBZkHwXOlUnBOcZwegG8aZkn8UD4lCO+SQ1Gx2B7sZ7QdFCEu67Mv
 iIuv8rhf2Uzbjsw6ki/qEGlzE3brPdupADEjZc9EQMsR/RM1IjuZJ1UGlFETsRfCvbQq
 Tm15FUCMTNigGX0tK5Y5NQUC7c9+U575kzvXM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575012; x=1799179812;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=le3GSd32Ewr2Z/Yio79i8AT82TvjtxiuIisAsoq2Zuw=;
 b=VBhQQjFqlwn8p5SjG7wgcOwoal/FDt0Fer9kcT+GugDzq1ikA1FT85lhKoQFepRWuA
 kP749+vQdcW/2LEKAYZhxIq0Mtli8gc/jRm6CJ0ta4AWX6E5b8IbOU6HUCPnOt9vC3bU
 gzVuHCE28eZhTGA89VsTD9wMRph+OpZHQ+TFbrggbH8qbx4gjxuIUmrJFVWhvgD5DMlm
 RnYdxnr98eJAIfeXq0AD5YWjynb2/iB/9PwfhtIuEotxpTUqf6Aew5dMFEf7uOsXRR2K
 E27mxeHilpSoh4BqlpvP9fpAr5iEfF9t2hH/l2BUk90f2tWWZ5oBN0TzvRLnwFMR69dN
 Vv3g==
X-Gm-Message-State: AB4q+uGno4CZ5PdCUME0n6dBX6G6BMwrNdFvODVlOIOCrN0nXWQCE9a8
 dpbMCV6B9UZ/GFYppuJmnqWGhWZgwRBmE921/ACXllwWD6o9q6H+HMzvMoq9h2vlXm77OwG561g
 1SDDLO1E=
X-Gm-Gg: AZFdTZff3/D63kX47RROhUyj0gYjiFM/YryoQ6XBQkYpMQiE6C5j7CAtBLNyuNVvY6Q
 aeAcNUKv/zEQvXgYZERkhbywFsH3mwn/LZacf8cFL21fe84DUutyYiGC9LmegWaERg7ZHa/aQqF
 zg75VZ33ywtK9vDEXxujBS35yyT35SqMuWnvg/BRXRRgC1QluJT/fMhROjC1K3nFX/F9x9kx1s2
 3dPdQKT7Jr0oHiL9so5pLnwGA3vYr7vHDXX4E3OJUYu3PEN0k8dBK1KZaLqQ6Cgy93QnJtXbXsw
 7WOlQcldkf0ESEsSaWCBA02BbjzxUKcWPQN00SWlYLT19tIA4BgtNY7lJqHLuCS5JrLa3A1CGk2
 vWDjxl9lQVdTCaEaynOlL0/V196qw00HHSLPYqxAq9oSpDSi/xeVWOIUHIsOJKqiOGRIeTbEvwK
 LnUAHEXriQ3cS7qxcdXFaSPEReXrV8zcgAOJbld1Yc++pLx68mxDZLwCk2pwD/Q13ZQjIuuixaj
 1QqvASahc46iyx4kPT/189vt3dHX4BqaEorwIuyQxAOlFxD0ZbWHCYRmhd6q+FGtE2A24xDM+pd
 IWhW1n81dS/r1f03xMZ5X56nBfsoMMN/hi4acwZ0VxH02dVTRyVq7n96uJxMv58ZonUaCAw69D+
 EKn9Wl1NPF7VTN5q5qkh3VLYGum2a+/F1ZIyO7ib8Z6r3xanME5pYBPoqjzKZ85UZm+PPeOHCFE
 UGHIbl/FKzw8nFAGWYJgSdZoJtiKxSX4sXuzze4pwtK8QDTT7tcU/pLeErbHnbz9sPBw==
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id
 5b1f17b1804b1-4bdd20f7be9mr351018245e9.3.1798575012400; 
 Tue, 29 Dec 2026 12:10:12 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm495423445e9.10.2026.12.29.12.10.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:10:11 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Claudiu Beznea <claudiu.beznea@microchip.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 2/7] clk: clk-uclass: fix clk_set_parent() on consumer
 clock handles
Date: Tue, 29 Dec 2026 21:09:44 +0100
Message-ID: <20261229201006.465386-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the CCF, the provider of a consumer clock handle looks up the
registered clocks and calls clk_set_parent() again with them. Back in
the first call, the handle and its parent still refer to the device of
the provider, which is then reparented to itself.

Pass the consumer handle to its provider and do nothing else, as the
registered clock is already bound to its new parent.

Fixes: 4d139f3838b4 ("clk: bind clk to new parent device")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v5:
- Add patch

 drivers/clk/clk-uclass.c |  9 +++++++++
 test/dm/clk_ccf.c        | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 0069ce9a8875..97228e5411e2 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -631,6 +631,7 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
 int clk_set_parent(struct clk *clk, struct clk *parent)
 {
 	const struct clk_ops *ops;
+	struct clk *clkp;
 	int ret;
 
 	debug("%s(clk=%p, parent=%p)\n", __func__, clk, parent);
@@ -641,6 +642,14 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (!ops->set_parent)
 		return -ENOSYS;
 
+	/*
+	 * The provider of a consumer handle calls back with the registered
+	 * clock, which is the one to reparent.
+	 */
+	clk_get_priv(clk, &clkp);
+	if (CONFIG_IS_ENABLED(CLK_CCF) && clkp != clk)
+		return ops->set_parent(clk, parent);
+
 	if (clk->enable_count) {
 		ret = clk_enable(parent);
 		if (ret && ret != -ENOSYS) {
diff --git a/test/dm/clk_ccf.c b/test/dm/clk_ccf.c
index 2f9688b3c840..4de82d34dba0 100644
--- a/test/dm/clk_ccf.c
+++ b/test/dm/clk_ccf.c
@@ -244,4 +244,38 @@ static int dm_test_clk_ccf_critical(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_clk_ccf_critical, UTF_SCAN_FDT);
+
+/* A consumer handle is reparented through its registered clock */
+static int dm_test_clk_ccf_set_parent_handle(struct unit_test_state *uts)
+{
+	struct clk *clk, *p60, *p80;
+	struct clk clk_h, p60_h, p80_h;
+	struct udevice *dev, *parent;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_CLK, "clk-ccf", &dev));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_USDHC1_SEL), &clk));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PLL3_60M), &p60));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PLL3_80M), &p80));
+
+	parent = dev_get_parent(dev);
+	ut_asserteq_ptr(p60, clk_get_parent(clk));
+
+	clk_h.dev = dev;
+	clk_h.id = clk->id;
+	p60_h.dev = dev;
+	p60_h.id = p60->id;
+	p80_h.dev = dev;
+	p80_h.id = p80->id;
+
+	ut_assertok(clk_set_parent(&clk_h, &p80_h));
+	ut_asserteq_ptr(p80, clk_get_parent(clk));
+	ut_asserteq_ptr(parent, dev_get_parent(dev));
+
+	ut_assertok(clk_set_parent(&clk_h, &p60_h));
+	ut_asserteq_ptr(p60, clk_get_parent(clk));
+	ut_asserteq_ptr(parent, dev_get_parent(dev));
+
+	return 0;
+}
+DM_TEST(dm_test_clk_ccf_set_parent_handle, UTF_SCAN_FDT);
 #endif
-- 
2.43.0

