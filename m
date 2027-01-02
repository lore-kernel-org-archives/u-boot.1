Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B47606A683
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 17:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VMp6pvad;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=W5xLua3D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBAFB4060C;
	Sat,  2 Jan 2027 17:29:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZAytx6c_-y6; Sat,  2 Jan 2027 17:29:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0BD94405BA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798910982;
	b=eN2PrHoUeAfSxwua9Tn8kf66wI45SObClzAb7V0J3ka+nfAUJ7/q2aRtURYOj/oCDkjt
	 1rpAm6QWF26AgcNVXXWOgrJVievIQ+XCkhn0FhatODEL1n3vVaiP+hBdO90Rjb9FtYrqO
	 4O/9A2oCIPZNVyNJSbA6qP3LBfoZ2PSWgFwJF/K3csS6QAVDfq9GIGFXlCMNWbt6lsEl8
	 eTQ73izaFizkW2lMbHtDkB23MeZiESlMwq+4f+lyLG2cE7XyZKcgCfowW98+Hkh1DWiZ5
	 6iR+DfbvFJbGXDsScEyU/MdIu6lLq8Hiz+CCnrRTxM1LHKcoABpcDpqMNhGN/Tau1mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910982;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uBmFBTHlmh0y0xjIZfPUsp03EviTEcA7SmDBEdt0O3Y=;
	b=ErxDX5yqOq5Tae3Dg/J80E4Su2YQmNw8ItHt+3GU6PZ4HP7sGBHJXv7HSbtCCTbWvk33
	 juDNiIsJMwa4iokvXl9OUBeUbD4KnKsIwTC4eI0HNA3EXRM1TOFSjre36bRjI23eA0Eqt
	 0fG8OkmMUPFCzt/u8eosjmprQDcTJqRPhHIqNdXIYrJ1rI/W9IEb+swQDGJr8PT5i76pY
	 SNLJyKurgFnopY5Zfm1A/YO+ZVUh3L3ZD429MJSE/eYj24l5L2QzcYF0jjh8zq6BkSXol
	 ZgJsR2HrB82741vMMskkCBVRrnp2AbmCWpxt7HAmJA8P9D9DAnIdVkvpn6it/l4Etvg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798910982;
	bh=uBmFBTHlmh0y0xjIZfPUsp03EviTEcA7SmDBEdt0O3Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VMp6pvadXq2JPhe0dujmedhefn9AEYQHin+L+XMwN2gmsG0kFMz4azJTrePFovZHn
	 4SctaMjgP/daG94QsdEQ/NFFizYE9Ka2kpz6XKXYRNfv9RmqMRXO6j4bng3oJmG4xq
	 287uBoLFBDiJVL8mSZngtYODe+Mit5RgRJnrFdK/9HTJUxhz0CUmdY8a5T57B+Hr0F
	 wqMM4OqNO9MdZSi4i7KTIReBjsvHGuaGotsPLaJJDIlT9NQ1wevJSefkQYvXwSsx9Z
	 xQq9FXjAQqcypZuQtYofLeQ9nZeOStWEiUOEknO0YSNAlEsLPvUDbiI64pR7cMZ1jS
	 JQptRVLNYpwFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0BD94405BA;
	Sat,  2 Jan 2027 17:29:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D6EC176B
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D44C2605DF
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4NXlVv8owUTD for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 17:29:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BB0B7605D9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=W5xLua3D
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB0B7605D9
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:38 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bf555918ecso1144845e9.3
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 09:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798910976; x=1799515776;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uBmFBTHlmh0y0xjIZfPUsp03EviTEcA7SmDBEdt0O3Y=;
 b=W5xLua3Dz6CDewfR0I6EVLix+DhKYkIzdvpFwaX7GSqYDPt3cl/XA3p/NFLlYgVy8Y
 5jbfcVXwGL1Z4fDaL7kWpQcuG6hNYhdXaKgiQ/n0yxuZ6IapdIvXZxINO9z/ErixScJj
 NHU/NPON46HFQGTV2wLeynDl3JYy7Mz2gJwC4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798910976; x=1799515776;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uBmFBTHlmh0y0xjIZfPUsp03EviTEcA7SmDBEdt0O3Y=;
 b=Y9sW1d4dRAA0dUIgUwJCC0YkdpIRGzMgrXnyx8yTtkxPUtjKFon62q3O/VLwU//b5q
 f03t+JUguWIiGt/aqVtJhLAaZIFI04RzjmRnTbJczL0anGuRcji6RMNs8I1cDCdQaoby
 zABPgGvl20B3EXxGrw0K+X0kLzQJfal3PTwva736MvOifhFHMZooVnGn549R03wix0xQ
 H5u8KQVDyaAP3rIjdyp5o0zKYKYSwi4ciyh71rs7yoEhDOvlmMmfzm61K9hnol/yk2n8
 YMZ79HcJEbekwKCe8wn5U/CAvtcbUEsy9EsEwjCpJk8B/yLTFEPSccIFAB8zoI2urrX0
 OaxA==
X-Gm-Message-State: AB4q+uHroGmObJ0TCL4iSr1eD1EQzak9Elngy8/UirIbWvtdfPmNPlR0
 UxZrDrAphFmNUPPBDhrJb6EDg0WSRaJtWrHigoc/PzYX33fZ0C13zUCkGUt+ESBJL42P3QQYCMh
 kMFZiyhA=
X-Gm-Gg: AZFdTZe7eL5+dIDkBT3q7qEnfWArHyV4l1LNpy53HCbaihFvtWfR9t7w7ZinSzNIUaP
 /OmBYIqVOOhnnG2VL0ca9kIs8KvIZ0GBjVPY2uAijawRjht2a/vuQinehEd8gwoL8egmWrR6rf9
 8hIPOli5PrGmkPrC8cTqyKA+glplXQvnB+7aY5y00wrLEx5q8Z0SY+9VT+ooh5ih+0E4hv+mfDC
 5Xt5KXQALStQXEEVoYa+DK37tYiowm4kJo//V52QOCeS+hcs0drivTsx04dEYo0pinWN7emY1Gv
 rDL/vJeLUCumjULVwxR0ZA1oxrXYK7xVknyR4LLBGTtKU+SlGUy4zT1kW8otYw0IEUOUDhNpDpA
 cR76KD0SoeGhvFVU5YbWinNvSxdBKhRC6uwE5KB9OPdQm2OaqLC9STTMZ2WJZFxrb1I6MvamGw3
 DZDV0qadq8J3NTYObtL+9FgfQwRJ1EUyt1+9wIwFzTN+tDPFoX820JQD6mwcwRowive3i0TQQkH
 Sm+jlMInNZkV412yah/iaKmPIKNKifzc8RT+IHObVmnMV1ScwwUPmemHGqT2t2CoKPyUdNZGqEo
 zu06MqfdNRm4g3FkxMY6yTLxyLhO0TBZONccVY3CsW0o4zhkZDUZd+lIHgsihz4NtKiLw9SrFdj
 hB3yV0iBt6h6cKE224qJMns/pCk7BrUnbfBu5RWiWhZCVknudzySztC3wIuX4AngqjxbLj58Uuk
 a8XP81Udzz0bro/wFwNwXjnb4uxvW0hFpWUHzsH/7lYGfdOqW6
X-Received: by 2002:a05:6000:1849:b0:4f0:e68f:e2ce with SMTP id
 ffacd0b85a97d-4f0e68fe4c5mr55198901f8f.48.1798910976410; 
 Sat, 02 Jan 2027 09:29:36 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-95-237-97-23.retail.telecomitalia.it. [95.237.97.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f2020aadb4sm5587347f8f.16.2027.01.02.09.29.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 09:29:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v6 1/7] clk: ccf: enable the critical clocks when they are
 registered
Date: Sat,  2 Jan 2027 18:29:13 +0100
Message-ID: <20270102172923.907086-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102172923.907086-1-dario.binacchi@amarulasolutions.com>
References: <20270102172923.907086-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Reviewed-by: Fabio Estevam <festevam@gmail.com>
---

(no changes since v5)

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

