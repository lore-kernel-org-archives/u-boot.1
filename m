Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9BE606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Oe1mj5cj;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A+BniIDN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E94A80ABD;
	Tue, 29 Dec 2026 20:10:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PFY1gHLChF9I; Tue, 29 Dec 2026 20:10:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3D6CA80A86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575017;
	b=scFMhXTC97QWw17Jiy/EIh56f+eotx7ElpRyDJjHbvEEM/z/g3nifsvbzVeLTfbTVhbc
	 5vyOrBUK/yT7Kjp7ny2YnMamIxKHyJltyDeivaAtkR294yGof6AHyYka3dObJpMc65yMe
	 qd9/asqcyhmJLcbhnTs0NHslEUmiG8J0e9HM8ViZvhCoU6dbZt8MApVrO7kvvSJjooQKF
	 YA7/ZRphSoJ+IDMBLrDikoaGJ+kaUjLXHI2U6omN7FABuwIKIR6VONn9eO1z7BF6a7j/4
	 OgVMFhJf5PVlERo57YRKLaAY3vwYI5V1evWcSLwDgoAWd1PaQ2FpHYWmtzinsF1EDkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575017;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=snIc1mo+qBYnV3tYvgpa0hdSrWHXvZDCiIHhAJwCYBo=;
	b=FvEv7Z3SQhybitZvGPG6cVMV/YbKEE9oE+qLjfdX0m2z1RFmS9mvM8v7uIIYS/cR7fQ/
	 eEhkeXAArwB2OTELtIsl8E5kq5b5g1rOaPRlLgouuIBCKurDiZyjjfbEKVTwlYlV0Bvfe
	 KkYvkT7U64QDrP7K/O2qtxv/LBo4BGyc1hRMcEv/gShQ0asqfpOyikkYJqVKjlicQ+zjy
	 jBS4QUNUN0AlfnKyw4uBHDoVspyIzWyf8/swCZNp7l6LH4g5iT4kuMI2FikyK2OnxVeae
	 dl21VctmbnwxCIMTId/2BsAbGrEBkKmE7vBwlcUkSjrl1DRSy2BVzgJRs9xsBVzhWWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575017;
	bh=snIc1mo+qBYnV3tYvgpa0hdSrWHXvZDCiIHhAJwCYBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Oe1mj5cjel1iXmEplLjTVP3h8ijy98meUbIkknXH9uHxPojCgn5nVUIqJFNp1l9Ac
	 ypNc6rpWeO//MG4cVslZmEkLmhAoWeMrK1Ho8czoPRi44MECA00V3oRqzxHV1aYmPY
	 dBeDjuJkF7/INXhpkybExuEtYDv476u10GhxX3APAKu6Zp8LgEF9Z5f5ltE2nQeyIc
	 9ep1GsY3wDYW5IrUap846MnnQxUWWfRdpCKMMIZ/grhbpNBf2A1cInV/3IO9RV3IgJ
	 u5m9Ot9I2oIj+GI94KqikJeTA6rFlNdrWe5sz3pfKLVn7CvdQ4tRCOqvb17tgoIHnI
	 RSx/GZPT6NLqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D6CA80A86;
	Tue, 29 Dec 2026 20:10:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 49398296
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2DA9D404C8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iIUX_s2OUrJG for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:10:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F068C40478
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=A+BniIDN
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F068C40478
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:12 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so53893195e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575011; x=1799179811;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=snIc1mo+qBYnV3tYvgpa0hdSrWHXvZDCiIHhAJwCYBo=;
 b=A+BniIDNeQSYOJg54vWaiYIleojDvFw8/v+8cS+yZzoCYAu9jiPHqIZvB5ofthTtdB
 RGfS3pg9Kork7959Lkd4RF2Q4/xegewZO/weLIsXDMt43ImK3CimFsKpMEteiiSxg3Vq
 97xkQFFXAMq61g2p9egayZ+UjRBCX7Da+qPBk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575011; x=1799179811;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=snIc1mo+qBYnV3tYvgpa0hdSrWHXvZDCiIHhAJwCYBo=;
 b=uNKPuho+cWzBtTrmbh4As0yH2lyYUo3vpaduCKndKC97kDr9hhUJ1AczoJ8V8CAEIx
 I+bLLECwqSV9kTPk3n+Nc/1hT/ZVvbORFXZHTjfE5y1KLKAAnLcuZFBqsLmuMHhm0uQl
 uMKsI24KMIxiEmsL7kA7C6TqzFit6/3TnUCidjes0+1ChTEZuqSZdaFDb3ir3U7EC2m3
 uM32LfzCdtG6zLps65Y51GHQ+9EFaiV1VqX73uB2Ngpw/Rwmp5o6nm7QkmIrW4rFrBp2
 LXDK9HYHYWEVwlNV0nxa9mbqVX8zbqYHSaXznPupx1mfQDk/lRQbk/WlrWWzmu6E/Sdu
 ed2w==
X-Gm-Message-State: AB4q+uHQBPCfE57dHujPkNnqh7UyJW5Qof7m0HB4xBH/VwLAaFgVv+29
 XlDp+En3Z1Ly5xxNvDSWrICYEong4m6e3n2u77ksdjuXAZI2tWoHMfgTk24yPIWWFddThQdHMAd
 7pqN9RFI=
X-Gm-Gg: AZFdTZcLUEM4dWL2KIXmjnamyYMYof6Xhh0I74IkQz/W1nf1dYjllTzmaKBN8NOpe6j
 tBzX6ZsV1P1UmtMcnTD8MKj7gIS5A29SB1Wjh7T5DUOrFpWkQ8d1u8sLRhprxmCnr4Z5/S++i6d
 wNznuCw+PGjbn39Z+7wbJ07SlNIjQZOFLknFmxikVxBl3dQFzCDuAOw02UJjd+FNQZz4k+/UfgE
 jwBVxG3NmcEhwroLaTiEVzaiJdqMSeAmjGqQMVRf1AdUDYIjkxK+nP9v4F82c2AJbw2UyJEiN92
 +pEimW69LNx9KidVcEml15ui+nbDrKZQNK8ayW2xTuavPt0u8ZdQCKLcf/oi5TIpZRmtSqzyRRw
 ZfibaIvlzYmd+ONw0SXMYA4dSm6p8RxqgVAThZjTlGdiWMpVc5qD53SR1lHNolW+mqi8v8FG6j7
 itWd0kb/5TtORB3rAPYANDG0tRXJgVOhfam9iDiJN+1HOUXiWmbhG7nfYC+mPR/v6DmL8DWXD9y
 PQIWxQnbZKRJTvC9eL6rvsWA8sMLnklNKmddJ0B6UzMgC1CiUqqqlFXIINqd0SQUTFVpZnukd0z
 j7lB4m+ljEaXThNPzqIkH97aCMLSm7dYUExsvp8oFxeX/Vr+mybuD28KNExIxrUiSuhv1g3r2m1
 wnhuRK1T0jn1le8dw4b2gKLpatYsKvD/amr8ZBp90yf7zPOKiGEfiQB03xqwQcV9F9G9Qn8ssqJ
 2Lu0N8h80Ck7z4fj14Wf3pSGKYlgouXiWVgCm5yu4yru8N
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bdcf8bd431mr365367945e9.9.1798575010926; 
 Tue, 29 Dec 2026 12:10:10 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm495423445e9.10.2026.12.29.12.10.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:10:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 1/7] clk: ccf: enable the critical clocks when they are
 registered
Date: Tue, 29 Dec 2026 21:09:43 +0100
Message-ID: <20261229201006.465386-2-dario.binacchi@amarulasolutions.com>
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

CLK_IS_CRITICAL only prevents clk_disable() from gating a clock. Since
nobody enables a critical clock, its parents don't account for it, and
a parent shared with other clocks is disabled as soon as its last
non-critical user goes away, e.g. on reparenting. On the i.MX8MN this
turns SYS_PLL2 off while the display clocks are set up, and the system
hangs.

Enable the critical clocks as soon as they get an ID, as Linux does at
registration, so that their whole parent chain is accounted for.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v5:
- Add a sandbox test

Changes in v2:
- Add patch, replacing "clk: imx8mn: Mark IMX8MN_SYS_PLL2 and
  IMX8MN_SYS_PLL3 as enabled" with a generic solution

 drivers/clk/clk.c             | 15 +++++++++++++++
 drivers/clk/clk_sandbox_ccf.c |  5 +++++
 include/linux/clk-provider.h  | 12 ++++++++++--
 include/sandbox-clk.h         |  1 +
 test/dm/clk_ccf.c             | 36 +++++++++++++++++++++++++++++++++++
 5 files changed, 67 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index b8c2e8d531b9..1e735c8fb2b4 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -13,6 +13,21 @@
 #include <dm/uclass.h>
 #include <dm/lists.h>
 #include <dm/device-internal.h>
+#include <linux/clk-provider.h>
+
+/* Let the parents of a critical clock account for it, as Linux does */
+void clk_enable_critical(struct clk *clk)
+{
+	int ret;
+
+	if (!(clk->flags & CLK_IS_CRITICAL))
+		return;
+
+	ret = clk_enable(clk);
+	if (ret)
+		log_warning("%s: failed to enable critical clock %s (%d)\n",
+			    __func__, clk->dev->name, ret);
+}
 
 int clk_register(struct clk *clk, const char *drv_name,
 		 const char *name, const char *parent_name)
diff --git a/drivers/clk/clk_sandbox_ccf.c b/drivers/clk/clk_sandbox_ccf.c
index 9b8036d41aac..7565466068da 100644
--- a/drivers/clk/clk_sandbox_ccf.c
+++ b/drivers/clk/clk_sandbox_ccf.c
@@ -277,6 +277,11 @@ static int sandbox_clk_ccf_probe(struct udevice *dev)
 	dev_clk_dm(dev, SANDBOX_CLK_I2C_ROOT,
 		   sandbox_clk_gate2("i2c_root", "i2c", base + 0x7c, 0));
 
+	dev_clk_dm(dev, SANDBOX_CLK_AXI,
+		   sandbox_clk_register_gate2(NULL, "axi", "pll3_80m",
+					      CLK_IS_CRITICAL, base + 0x14, 0,
+					      0x3, 0));
+
 	return 0;
 }
 
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index 366f2d968a33..c09f56b2b57d 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -15,17 +15,25 @@
 
 struct udevice;
 
+void clk_enable_critical(struct clk *clk);
+
 /* update clock ID for the dev = clock provider, compatible with CLK_AUTO_ID */
 static inline void dev_clk_dm(const struct udevice *dev, ulong id, struct clk *clk)
 {
-	if (!IS_ERR(clk))
+	if (!IS_ERR(clk)) {
 		clk->id = CLK_ID(dev, id);
+		if (CONFIG_IS_ENABLED(CLK_CCF))
+			clk_enable_critical(clk);
+	}
 }
 
 static inline void clk_dm(ulong id, struct clk *clk)
 {
-	if (!IS_ERR(clk))
+	if (!IS_ERR(clk)) {
 		clk->id = CLK_ID(clk->dev, id);
+		if (CONFIG_IS_ENABLED(CLK_CCF))
+			clk_enable_critical(clk);
+	}
 }
 
 /*
diff --git a/include/sandbox-clk.h b/include/sandbox-clk.h
index c2616c27a44a..70f888d600b1 100644
--- a/include/sandbox-clk.h
+++ b/include/sandbox-clk.h
@@ -21,6 +21,7 @@ enum {
 	SANDBOX_CLK_USDHC2_SEL,
 	SANDBOX_CLK_I2C,
 	SANDBOX_CLK_I2C_ROOT,
+	SANDBOX_CLK_AXI,
 };
 
 enum sandbox_pllv3_type {
diff --git a/test/dm/clk_ccf.c b/test/dm/clk_ccf.c
index 9c06aadb7ed3..2f9688b3c840 100644
--- a/test/dm/clk_ccf.c
+++ b/test/dm/clk_ccf.c
@@ -209,3 +209,39 @@ static int dm_test_clk_ccf(struct unit_test_state *uts)
 	return 1;
 }
 DM_TEST(dm_test_clk_ccf, UTF_SCAN_FDT);
+
+#if CONFIG_IS_ENABLED(CLK_CCF)
+/* The parents of a critical clock are kept enabled */
+static int dm_test_clk_ccf_critical(struct unit_test_state *uts)
+{
+	struct clk *clk, *pclk, *pll, *sibling;
+	struct udevice *dev;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_CLK, "clk-ccf", &dev));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_AXI), &clk));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PLL3_80M), &pclk));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PLL3), &pll));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_USDHC2_SEL),
+				  &sibling));
+
+	ut_asserteq_str("axi", clk->dev->name);
+	ut_asserteq(1, sandbox_clk_enable_count(clk));
+	ut_asserteq(1, sandbox_clk_enable_count(pclk));
+	ut_asserteq(1, sandbox_clk_enable_count(pll));
+
+	/* A sibling going away does not turn the shared parent off */
+	ut_asserteq_ptr(pclk, clk_get_parent(sibling));
+	ut_assertok(clk_enable(sibling));
+	ut_asserteq(2, sandbox_clk_enable_count(pclk));
+	ut_assertok(clk_disable(sibling));
+	ut_asserteq(1, sandbox_clk_enable_count(pclk));
+	ut_asserteq(1, sandbox_clk_enable_count(pll));
+
+	ut_assertok(clk_disable(clk));
+	ut_asserteq(1, sandbox_clk_enable_count(clk));
+	ut_asserteq(1, sandbox_clk_enable_count(pclk));
+
+	return 0;
+}
+DM_TEST(dm_test_clk_ccf_critical, UTF_SCAN_FDT);
+#endif
-- 
2.43.0

