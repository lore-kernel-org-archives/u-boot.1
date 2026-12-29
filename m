Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB60606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pJeIpRhC;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=nvZLz9kk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59D4A40540;
	Tue, 29 Dec 2026 20:10:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eUz8IVikPVXO; Tue, 29 Dec 2026 20:10:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0D44740535
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575022;
	b=DNHDX9OaG54liFBELkQjQTmSQFarlinZwoGLQibacHzE0oLmm0KWcmaJPsFzmU4+8qcV
	 E1vkDm2EH3HkYDrDln5FVb1sMXsKSScibDcgHYbxvv3hTGW2/mTuZY46ShfPdabiWMfR/
	 9UUfkj2a+F2+xOW3IsshkIct1nT4ZYGA5Lu3eiDVoE9vNZ8pYDkOz5Ju5IPcZvDXaTPMR
	 dSaeaj2TUlAkNUtm914lz5AJxSQalf5GONvztltXvCu1zWzcezT//gHPvAYUdDV8pAH29
	 zA4Zm8kUYFWYDtjgJ9U9Aejfc+XPZ7Z0GvvsXLhrV7dVQtNCKPO57uw+ASWH7qWGcSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575022;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wFwlskEBB/loYo5CyoB27oSGZLE9f5vKkbIzUacR2Tg=;
	b=SSvxgfKiiqk4r4kOkVmxctxhhdq7jhts90w10NqqSsiwznoBkqAOdq7yab9L7z4I9uQ1
	 XpTkIQtdJ1OCDkCDNSpjCSWA005NbLUpIfEkDHZIMO9gSuVXnlzXgkZFhgN99KT12p40y
	 sIk1/oBf7ESQ6AaZ0bnfNVVS4YPKxAkesuhcfx2rKkbZigCE7tYLM6S3QJ8En89TyH6MD
	 cAMxp8OGPsJ1RfcgTioAwkf7pdu72NDEP4i8jy+yst9jAiCc2fuCglB091LA2lOQQqQ6K
	 dXHu65ewFgAPIPHRTTphkUGTNCudpZ94HbtZ3PrJzUXhlr0NrBS5BhlBVFtokfOyH3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575022;
	bh=wFwlskEBB/loYo5CyoB27oSGZLE9f5vKkbIzUacR2Tg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pJeIpRhCokfWMXMTL2/S3CfRNd92FblLjj3hcT9uRRU2rc/PL+dAC8JziKVyzuRyY
	 t9JUoidWxlUxRIJuT6wI3HdTnrm4mCF+3eDuZ1DVuF45wHrJDUSyVNz3GvQ5UC0gAi
	 LjThu1Y3RwoPp6P6wNanBfGD95LsnvaowcHbQyRVy67fbMXH6SpxsinJ+IptlbAww2
	 uqd3iXFdhbZ+vCnJDn07m+D0W9oz1PZQcD4Q+vTFAPgozABg1y9MhbhdiCSLjN8Vnk
	 aoiWlquF41U5lH2kdLACyoU7S5j88YgvxrkCn1FC1Gb/2PZcWU0GeJXMP2WMrmAig9
	 2ws90sLl9pdXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D44740535;
	Tue, 29 Dec 2026 20:10:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EB3133E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D15C2606A3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id neUDz2QZOqKw for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:10:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B02D06067D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=nvZLz9kk
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B02D06067D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:16 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so59286995e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575014; x=1799179814;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wFwlskEBB/loYo5CyoB27oSGZLE9f5vKkbIzUacR2Tg=;
 b=nvZLz9kkd9KunqaG8k7R4jKtICYF9dTC/ofaVUZPmJz3TRkOjS4zNKtNcHuUIuNXyn
 CB8Gj10uNnaqxXWwCUSbE2UjtnXL+DvG3dmt8Hqaf8Xogjr6bMXlgbXtAXpM2lIVdIIk
 h2o4siKUcX/dKLsP4VO1Vv1ZIxXItev8DJCU4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575014; x=1799179814;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wFwlskEBB/loYo5CyoB27oSGZLE9f5vKkbIzUacR2Tg=;
 b=botw8ULUu79Qik2sftzO+B5J6asVLzdqWQSley8zuDUmDRH6wR6x/YKOdPdghfQP5o
 KvtBfF99hYbYz0FEoon/FqzamrGe28E+8twSxHJlocOeEI09nD/IZY+og+wDccul+U8K
 Z1YFg5Fkpqil2a8R0BsK+0HrDisp2tWJUEoKqwS+WORYbxKMlUAOxqCbqH43xhUdBKBi
 svY9wdqeNgI3roKL6mj1jgFh3WifRi/m13zbdi63iT2e95TaRDfdKI3rXbtAGLqOSBv4
 sYKjeXQx/P4VtQgANbPlgs4hYor43EGjZ+gxj/jniipZzKT47pIaL9BAkErrM5e2L/i9
 Pvfw==
X-Gm-Message-State: AB4q+uHRBo1nUpqqBUEDpigujxCb9AIpVAs0JGG0vm5PQ7o2ywSmtUyR
 JCVOEfzmizbeVVcJjYp+Qj5aDa64FcK9YryUYTW9/dM4K1do3BNetwkooC0NohGAblMPyifLW9X
 QKY8mja0=
X-Gm-Gg: AZFdTZfh/yR2pBfmVdjcHmd7eaMIIe4rFEdr7IUzabDCshlZEy204hvM4nCzm5ee7ZN
 C5RxQSP6DkYHltkI9ZEDwb+D+8L94HQwEzzJxEC1vNQxokvMRrJAN4ShSSeoeDDn7/hTNmSBy0c
 Qo0KJFbUCce1yoSrcgj1nqS5sf9zF21+gi4it/NjzMpxeSdFYbZKxW7jxg6m+M5xKl1tlAmNBXS
 lK0UhpXuzbDbr6vTAWwYL3KEQ77O0aHkhg8I2RQzTXCUTCW2svxYuTffDz6UTRLm959y1XTXAav
 bwgWFEv0r6iChG1QRAX+00QJIGTuz+Ol22j7YdmBUE30BwRj1U/lsJGb4ueW1H/+3RwXmE7KXf4
 5RTDnYXgigmNwEhtvfXsKmZGwWTxiO2VnxfDTeJ0mbsBFTY7eDRbPMm2B37NnCs9H+VTbS7Gplz
 G22EqMfNzuhV9aySAntp0cyGoiAWn+fuichV6r1oPep/3S/thEQY8zAayshx/2WAp6PKW+9G29Q
 EBDBjr9zzcCcrfbTBLWyd+Hj+efCtJQ/+j5An8bscoXltjo+dAbk37y7LB//YJRVN56Jvxz4jKj
 vCORpRleVLEDIoS0pow/SQ+Wu4CiT4yOFFUGkOVO+ie4Zw4vFE3U1/IT/2LE49ZVBrK1bRwxK7T
 LmbyEzN+JIeh/fCPcSNejFl1lN+7w+je6WRT2UbOzg9a94TzkwBzsM5V4LdeHKixaEkKN04Rm/d
 Bj+mBRkaGjQwyGqY8WuN9nu4DCBSIahPIeYI+UxRKVwnfy
X-Received: by 2002:a05:600c:4746:b0:4bd:cc5a:d91 with SMTP id
 5b1f17b1804b1-4bdcf8ce812mr404974425e9.24.1798575014686; 
 Tue, 29 Dec 2026 12:10:14 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm495423445e9.10.2026.12.29.12.10.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:10:14 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 3/7] clk: clk-uclass: fix parent reference counting in
 clk_set_parent()
Date: Tue, 29 Dec 2026 21:09:45 +0100
Message-ID: <20261229201006.465386-4-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clk_set_parent() enables the new parent only if the clock is enabled,
but on failure it disables it unconditionally, dropping a reference it
never took. On success, it never releases the reference the clock holds
on its old parent, which then keeps running forever.

Disable the new parent on failure only if it was enabled, and release
the old parent once the clock has moved away from it, as Linux does in
__clk_set_parent_after().

Fixes: ac30d90f3367 ("clk: Ensure the parent clocks are enabled while reparenting")
Fixes: b493db39ea7f ("clk: Only enable the parent clock if the clock was enabled before reparenting")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v5:
- Add sandbox tests

Changes in v2:
- Add patch

 drivers/clk/clk-uclass.c | 23 ++++++++-----
 test/dm/clk_ccf.c        | 72 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 97228e5411e2..d0e9204c9acc 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -631,6 +631,7 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
 int clk_set_parent(struct clk *clk, struct clk *parent)
 {
 	const struct clk_ops *ops;
+	struct clk *old_parent = NULL;
 	struct clk *clkp;
 	int ret;
 
@@ -650,6 +651,12 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (CONFIG_IS_ENABLED(CLK_CCF) && clkp != clk)
 		return ops->set_parent(clk, parent);
 
+	if (CONFIG_IS_ENABLED(CLK_CCF)) {
+		old_parent = clk_get_parent(clk);
+		if (IS_ERR(old_parent))
+			old_parent = NULL;
+	}
+
 	if (clk->enable_count) {
 		ret = clk_enable(parent);
 		if (ret && ret != -ENOSYS) {
@@ -659,18 +666,18 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	}
 
 	ret = ops->set_parent(clk, parent);
+	if (!ret && CONFIG_IS_ENABLED(CLK_CCF))
+		ret = device_reparent(clk->dev, parent->dev);
+
 	if (ret) {
-		clk_disable(parent);
+		if (clk->enable_count)
+			clk_disable(parent);
 		return ret;
 	}
 
-	if (CONFIG_IS_ENABLED(CLK_CCF)) {
-		ret = device_reparent(clk->dev, parent->dev);
-		if (ret) {
-			clk_disable(parent);
-			return ret;
-		}
-	}
+	/* The clock no longer keeps its old parent running */
+	if (clk->enable_count && old_parent)
+		clk_disable(old_parent);
 
 	return 0;
 }
diff --git a/test/dm/clk_ccf.c b/test/dm/clk_ccf.c
index 4de82d34dba0..435c265cb07b 100644
--- a/test/dm/clk_ccf.c
+++ b/test/dm/clk_ccf.c
@@ -278,4 +278,76 @@ static int dm_test_clk_ccf_set_parent_handle(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_clk_ccf_set_parent_handle, UTF_SCAN_FDT);
+
+/* A clock moves its reference from the old parent to the new one */
+static int dm_test_clk_ccf_set_parent(struct unit_test_state *uts)
+{
+	struct clk *clk, *p60, *p80, *bad;
+	struct clk clk_h, p60_h, p80_h;
+	struct udevice *dev;
+	int c60, c80;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_CLK, "clk-ccf", &dev));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_USDHC1_SEL), &clk));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PLL3_60M), &p60));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PLL3_80M), &p80));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_ECSPI_ROOT), &bad));
+
+	c60 = sandbox_clk_enable_count(p60);
+	c80 = sandbox_clk_enable_count(p80);
+	ut_asserteq_ptr(p60, clk_get_parent(clk));
+	ut_asserteq(0, sandbox_clk_enable_count(clk));
+	ut_asserteq(0, sandbox_clk_enable_count(bad));
+
+	/* A disabled clock holds no reference on its parents */
+	ut_assertok(clk_set_parent(clk, p80));
+	ut_asserteq_ptr(p80, clk_get_parent(clk));
+	ut_asserteq(c60, sandbox_clk_enable_count(p60));
+	ut_asserteq(c80, sandbox_clk_enable_count(p80));
+
+	ut_asserteq(-EINVAL, clk_set_parent(clk, bad));
+	ut_asserteq_ptr(p80, clk_get_parent(clk));
+	ut_asserteq(c80, sandbox_clk_enable_count(p80));
+	ut_asserteq(0, sandbox_clk_enable_count(bad));
+
+	ut_assertok(clk_set_parent(clk, p60));
+
+	/* An enabled clock holds one */
+	ut_assertok(clk_enable(clk));
+	ut_asserteq(c60 + 1, sandbox_clk_enable_count(p60));
+
+	ut_assertok(clk_set_parent(clk, p80));
+	ut_asserteq_ptr(p80, clk_get_parent(clk));
+	ut_asserteq(c60, sandbox_clk_enable_count(p60));
+	ut_asserteq(c80 + 1, sandbox_clk_enable_count(p80));
+
+	ut_asserteq(-EINVAL, clk_set_parent(clk, bad));
+	ut_asserteq_ptr(p80, clk_get_parent(clk));
+	ut_asserteq(c80 + 1, sandbox_clk_enable_count(p80));
+	ut_asserteq(0, sandbox_clk_enable_count(bad));
+
+	/* The same through consumer handles */
+	clk_h.dev = dev;
+	clk_h.id = clk->id;
+	p60_h.dev = dev;
+	p60_h.id = p60->id;
+	p80_h.dev = dev;
+	p80_h.id = p80->id;
+
+	ut_assertok(clk_set_parent(&clk_h, &p60_h));
+	ut_asserteq_ptr(p60, clk_get_parent(clk));
+	ut_asserteq(c60 + 1, sandbox_clk_enable_count(p60));
+	ut_asserteq(c80, sandbox_clk_enable_count(p80));
+
+	ut_assertok(clk_set_parent(&clk_h, &p80_h));
+	ut_asserteq_ptr(p80, clk_get_parent(clk));
+	ut_asserteq(c60, sandbox_clk_enable_count(p60));
+	ut_asserteq(c80 + 1, sandbox_clk_enable_count(p80));
+
+	ut_assertok(clk_disable(clk));
+	ut_asserteq(c80, sandbox_clk_enable_count(p80));
+
+	return 0;
+}
+DM_TEST(dm_test_clk_ccf_set_parent, UTF_SCAN_FDT);
 #endif
-- 
2.43.0

