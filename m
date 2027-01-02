Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8402E606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 17:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AQ/E6kRp;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=L196qCA8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DFC860600;
	Sat,  2 Jan 2027 17:29:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EeieUyPbVxi0; Sat,  2 Jan 2027 17:29:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 19AE7605EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798910993;
	b=Ii1ya9Jvvy12vBb8/tdml+MKCBVnKHlFTKinerfbumjY0JRLCoXTl4YkoNCb3DClIFFn
	 jDZonftZQXwbFJxmR4upWFc9TRrtt2tEWkbN3BX+7y6GHhOxIfvqTbPLVJYacggjGhfVc
	 RM2tV/dxuUHmTu82GMkmZF6D0xB17OP0WURQYQEUMqXpWBQymOPzjl6oKPDuI7i7l2ls8
	 A+b16PEETZ7bmY5gawpvq1rW01Kty1nLXpkeIRWXC2wEEZbHyhrt0n5I4NjLBn2GQMI8S
	 Sj70WE9HucC6J8T1kx8IYUbdzFKqY1cQe6oYoafLj+lCBMh5jNalizOVbPwzd8ghm1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910993;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CjNjiER4041g9QmaaZx4pdeXcGa1gODbgYSkuYoupr8=;
	b=YsfAxXDIAauBXznh4udJD2qXtlGdPUcGuF7wt2UR7egcquKVBcvXebJQvgs5AuyMJrDb
	 p3RAS2Ut55+ixbMbUFCxDdYv09ZMjgep0sxLsldsUoWW3PXtWXR0UCkOxZ8VmZ+YJ2nRY
	 jrHvtOck72+0eXmRFtNJ6R4xzTVHGuQBTEEbV+F3s9l6YGZ3F+u9n8f8jnSo3/z7+3r/O
	 2DQ+ozMHntkrsS4i8qV5xJvLK05cwWmlXic2PA9RO5S0Mx3f0fzdVBZIQIdi3DaI9/f+g
	 4zUQNF6g1+5yowQd6NTIXh4QeOi5Z3E80hMhDSo0ZlT/ubndnKZawgLLG4FwyMGSmgA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798910993;
	bh=CjNjiER4041g9QmaaZx4pdeXcGa1gODbgYSkuYoupr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AQ/E6kRppqVLeXdDm5JThbWW46vs3L6Z0ZIeFd3dk0LTljR9aJV88Tcmm9p3tSd1C
	 IGt9RJe/KT1rpTTVDrVWNZyu1p6CB0fHBvVPaoEnLO5FYaW0OcdUOV3/6Z0hxreOIO
	 qd2mtTaghUl6RsBD1vriIA/1iw5S7WKEf2R7OHtsjk3OOd/yLdh11CpsOqmUxZNPqx
	 f9TEhgrmeXJdNtmnng1HgvLVWDapX86wAMD8RIlc+kQ/xOHRS8S8Lni3+5W99KoujN
	 pXx7WSrTcbsPdst6aI9tlfMYzE6NLwLM7X1qRejkGpSLP/tIc4ge73hJASfnybeYp8
	 3v+OoJZakJrPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19AE7605EA;
	Sat,  2 Jan 2027 17:29:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FE612DC
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8607B80839
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bvpXmF9NbIzC for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 17:29:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3BA918083A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=L196qCA8
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3BA918083A
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:44 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so4659031f8f.3
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 09:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798910981; x=1799515781;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CjNjiER4041g9QmaaZx4pdeXcGa1gODbgYSkuYoupr8=;
 b=L196qCA8WANND1jsUj4pytlRTT5ttPxyYflf/LOxt3fdOzz1mgzWB4lhZLs4JE7mUC
 TUXtrJFBL9h5t0VYqPni9XohRbXuy0jguAM+YHJbQBxe2u7DLo+ofP/ec7/0HcgaIlKu
 ol8JpxXcP5LyX4sksfpyawxCZgMThQvhjBpsU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798910981; x=1799515781;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CjNjiER4041g9QmaaZx4pdeXcGa1gODbgYSkuYoupr8=;
 b=zxCzdzI2rU8oG914Jn5onVEkIiiEQihSL9XDfAEFkgn+PF5IYonb5ZTI0jIv/4a1qr
 kSFZigSLCMVu4P88OoBD1rZgwTwdrG+3qu5r+tcRGuP7FvtF8wvn/t3I4TxKeQ2fH3OX
 TDyoRMR/cJXVXJAYni+i8wFXpRetBsGJmriJuT3KPlyh3sUGA7EVKB+c7vHW0JUEl0MX
 yrK01UUjIbTqEiaqfEmfcYHsKJPzQvlJDA8tWLrEEcSH7g8ObSKuwF/Rdic5/V0s0NOy
 yOCNuYRJRwS9PYNBK+SPUMJimecrq9GSgOHdYxfs254Z8etG9JqEEmdoVDNcy059DC70
 v8dw==
X-Gm-Message-State: AB4q+uHWxaf9MF4pw3m1PRbffvuj20b1468BxxRTxxUafWlBPD/nxVZ3
 k2nIONlUo3DyxE2lmWZHolMs4ofhedxrJmN07WlzuhznHbLAUsT9eWskzjh7ENcdiTBU/vWDPSD
 /a7f4fYU=
X-Gm-Gg: AZFdTZea1KJ3m4QTQOmGjwCNWRR3ceTduyTCxMbQ9NzeEZxlrWQ9hd3OEjmG8/fffff
 BoDzUeTckvpTgI2LeaqzJI2wcVp/zWR6QTpycrWt8RCiaktp4tY8ZI4A/bqbYEPpa1/WIgDeIyb
 b5zw/lRPbfW6k94UiW11BgKUgm+zGUTt/uWX4qKohzHxfhVbyNvyU9EGSDNY0Zg5irgOrEcQob2
 XdDa1qk+mWGKRpgoy6c02bKXy0a2DNQtKSlzOgMEewcAJXQOPhqeLEJ6LEk/kXXKqMjYeXOqbWC
 my36gwSBsIK8jaR+W6kzkq0JSGFrKfNpkF3RibwjImxiBusnltMUExOAB3W/nYjNd8xAFKKtRRl
 1d/BYs+pKDrGhDvtuSvsod4JhNTXE/Bnw6B/mLHWURLJf6Y2gDh1Wh5fmrPDeNZcb45Uqai+vST
 r1LdcJupQtmgEI8ReK3RI2Sjit+iEe/lEfj6neXRCga2yi08WbFANTdU6/qSMByycYEupXt5Qdd
 fkhl8tTpoA8ssiIp1cirnmvT5ixcLTebwbkOHbyv7kn10lyzsJ5QgrKgaOWxLCFVEs0eyDGAgJm
 BeV8O+q1deE9hUYKTI4UTb0RAIIMooM1s84aTJ3QKdebYPHChmDpxjDONsOXXipinAM7W0UDNId
 AbPeXO0mOfXr7xjx68uWRhv6KJ3I4Dl9KzON9cpNLGgxq/IuOAW012Nw7VYQafAmaYdGlGPHrC5
 lDWEDULiGjvHi0h/UpcZRcf+sV+OAWpPnsPZJCEFoPQ21QSEE=
X-Received: by 2002:a05:6000:230e:b0:4f1:5075:9723 with SMTP id
 ffacd0b85a97d-4f15075980dmr43618831f8f.48.1798910981107; 
 Sat, 02 Jan 2027 09:29:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-95-237-97-23.retail.telecomitalia.it. [95.237.97.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f2020aadb4sm5587347f8f.16.2027.01.02.09.29.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 09:29:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v6 4/7] clk: implement CLK_OPS_PARENT_ENABLE
Date: Sat,  2 Jan 2027 18:29:16 +0100
Message-ID: <20270102172923.907086-5-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

In Linux, CLK_OPS_PARENT_ENABLE marks the clocks whose parents must be
running while they are reparented or their rate is changed, such as the
i.MX8M composite clocks.

Support the flag in clk_set_rate() and clk_set_parent(), reading it
from the private clock like the other CCF flags.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v6:
- Add a sandbox test

Changes in v5:
- Drop CLK_SET_RATE_UNGATE support, no driver uses it
- Read the flag only from the clocks registered with the CCF
- Check the return value of clk_enable()

Changes in v2:
- Rebase on top of the parent enabling now done by clk_set_parent()
- Read the flags from the private clock
- Add CLK_SET_RATE_UNGATE support
- Treat an error pointer returned by clk_get_parent() as no parent
- Reword subject and commit message

 drivers/clk/clk-uclass.c      |  74 +++++++++++++++--
 drivers/clk/clk_sandbox_ccf.c | 151 ++++++++++++++++++++++++++++++++++
 include/sandbox-clk.h         |  11 +++
 test/dm/clk_ccf.c             |  77 +++++++++++++++++
 4 files changed, 307 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 54466e241c38..ff48a857bdc6 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -598,7 +598,9 @@ static void clk_clean_rate_cache(struct clk *clk)
 ulong clk_set_rate(struct clk *clk, ulong rate)
 {
 	const struct clk_ops *ops;
+	struct clk *pclk = NULL;
 	struct clk *clkp;
+	ulong ret;
 
 	debug("%s(clk=%p, rate=%lu)\n", __func__, clk, rate);
 	if (!clk_valid(clk))
@@ -625,7 +627,53 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
 	/* Clean up cached rates for us and all child clocks */
 	clk_clean_rate_cache(clkp);
 
-	return ops->set_rate(clk, rate);
+	/* Only the registered clock of the CCF has flags */
+	if (!CONFIG_IS_ENABLED(CLK_CCF) || clkp != clk)
+		return ops->set_rate(clk, rate);
+
+	if (clkp->flags & CLK_OPS_PARENT_ENABLE) {
+		pclk = clk_get_parent(clk);
+		if (IS_ERR(pclk))
+			pclk = NULL;
+
+		if (pclk) {
+			ret = clk_enable(pclk);
+			if (ret)
+				return ret;
+		}
+	}
+
+	ret = ops->set_rate(clk, rate);
+
+	if (pclk)
+		clk_disable(pclk);
+
+	return ret;
+}
+
+/* Both the old and the new parent must be running while switching */
+static int clk_parents_enable(struct clk *old_parent, struct clk *parent)
+{
+	int ret;
+
+	if (old_parent) {
+		ret = clk_enable(old_parent);
+		if (ret)
+			return ret;
+	}
+
+	ret = clk_enable(parent);
+	if (ret && old_parent)
+		clk_disable(old_parent);
+
+	return ret;
+}
+
+static void clk_parents_disable(struct clk *old_parent, struct clk *parent)
+{
+	clk_disable(parent);
+	if (old_parent)
+		clk_disable(old_parent);
 }
 
 int clk_set_parent(struct clk *clk, struct clk *parent)
@@ -634,6 +682,7 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	struct clk *old_parent = NULL;
 	struct clk *clkp;
 	bool parent_enabled = false;
+	bool parents_enable = false;
 	int ret;
 
 	debug("%s(clk=%p, parent=%p)\n", __func__, clk, parent);
@@ -653,6 +702,7 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 		return ops->set_parent(clk, parent);
 
 	if (CONFIG_IS_ENABLED(CLK_CCF)) {
+		parents_enable = clk->flags & CLK_OPS_PARENT_ENABLE;
 		old_parent = clk_get_parent(clk);
 		if (IS_ERR(old_parent))
 			old_parent = NULL;
@@ -668,21 +718,33 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 		parent_enabled = !ret;
 	}
 
+	if (parents_enable) {
+		ret = clk_parents_enable(old_parent, parent);
+		if (ret)
+			goto err;
+	}
+
 	ret = ops->set_parent(clk, parent);
 	if (!ret && CONFIG_IS_ENABLED(CLK_CCF))
 		ret = device_reparent(clk->dev, parent->dev);
 
-	if (ret) {
-		if (parent_enabled)
-			clk_disable(parent);
-		return ret;
-	}
+	if (parents_enable)
+		clk_parents_disable(old_parent, parent);
+
+	if (ret)
+		goto err;
 
 	/* The clock no longer keeps its old parent running */
 	if (clk->enable_count && old_parent)
 		clk_disable(old_parent);
 
 	return 0;
+
+err:
+	if (parent_enabled)
+		clk_disable(parent);
+
+	return ret;
 }
 
 int clk_enable(struct clk *clk)
diff --git a/drivers/clk/clk_sandbox_ccf.c b/drivers/clk/clk_sandbox_ccf.c
index 7565466068da..d4074e65cc04 100644
--- a/drivers/clk/clk_sandbox_ccf.c
+++ b/drivers/clk/clk_sandbox_ccf.c
@@ -221,6 +221,136 @@ fail:
 }
 
 /* --- Sandbox Gate --- */
+/* --- Sandbox clock which can't be enabled --- */
+static int clk_broken_enable(struct clk *clk)
+{
+	return -EBUSY;
+}
+
+static const struct clk_ops clk_broken_ops = {
+	.enable = clk_broken_enable,
+	.get_rate = clk_generic_get_rate,
+};
+
+struct clk *sandbox_clk_broken(const char *name, const char *parent_name)
+{
+	struct clk *clk;
+	int ret;
+
+	clk = kzalloc(sizeof(*clk), GFP_KERNEL);
+	if (!clk)
+		return ERR_PTR(-ENOMEM);
+
+	ret = clk_register(clk, "sandbox_clk_broken", name, parent_name);
+	if (ret) {
+		kfree(clk);
+		return ERR_PTR(ret);
+	}
+
+	return clk;
+}
+
+U_BOOT_DRIVER(sandbox_clk_broken) = {
+	.name	= "sandbox_clk_broken",
+	.id	= UCLASS_CLK,
+	.ops	= &clk_broken_ops,
+};
+
+/* --- Sandbox clock which needs its parents running to be changed --- */
+struct clk_parent_enable {
+	struct clk clk;
+	const char * const *parent_names;
+	int num_parents;
+	ulong rate;
+};
+
+#define to_clk_parent_enable(_clk) \
+	container_of(_clk, struct clk_parent_enable, clk)
+
+static int clk_parent_enable_set_parent(struct clk *clk, struct clk *parent)
+{
+	struct clk_parent_enable *pe =
+		to_clk_parent_enable(dev_get_clk_ptr(clk->dev));
+	struct clk *old_parent = clk_get_parent(clk);
+	int i;
+
+	for (i = 0; i < pe->num_parents; i++) {
+		if (!strcmp(parent->dev->name, pe->parent_names[i]))
+			break;
+	}
+
+	if (i == pe->num_parents)
+		return -EINVAL;
+
+	if (IS_ERR_OR_NULL(old_parent) ||
+	    !sandbox_clk_enable_count(old_parent) ||
+	    !sandbox_clk_enable_count(parent))
+		return -EIO;
+
+	return 0;
+}
+
+static ulong clk_parent_enable_set_rate(struct clk *clk, ulong rate)
+{
+	struct clk_parent_enable *pe =
+		to_clk_parent_enable(dev_get_clk_ptr(clk->dev));
+	struct clk *parent = clk_get_parent(clk);
+
+	if (IS_ERR_OR_NULL(parent) || !sandbox_clk_enable_count(parent))
+		return -EIO;
+
+	pe->rate = rate;
+
+	return rate;
+}
+
+static ulong clk_parent_enable_get_rate(struct clk *clk)
+{
+	struct clk_parent_enable *pe =
+		to_clk_parent_enable(dev_get_clk_ptr(clk->dev));
+
+	return pe->rate;
+}
+
+static const struct clk_ops clk_parent_enable_ops = {
+	.set_parent = clk_parent_enable_set_parent,
+	.set_rate = clk_parent_enable_set_rate,
+	.get_rate = clk_parent_enable_get_rate,
+};
+
+struct clk *sandbox_clk_parent_enable(const char *name,
+				      const char * const *parent_names,
+				      int num_parents, unsigned long flags)
+{
+	struct clk_parent_enable *pe;
+	struct clk *clk;
+	int ret;
+
+	pe = kzalloc(sizeof(*pe), GFP_KERNEL);
+	if (!pe)
+		return ERR_PTR(-ENOMEM);
+
+	pe->parent_names = parent_names;
+	pe->num_parents = num_parents;
+	clk = &pe->clk;
+	clk->flags = flags;
+
+	ret = clk_register(clk, "sandbox_clk_parent_enable", name,
+			   parent_names[0]);
+	if (ret) {
+		kfree(pe);
+		return ERR_PTR(ret);
+	}
+
+	return clk;
+}
+
+U_BOOT_DRIVER(sandbox_clk_parent_enable) = {
+	.name	= "sandbox_clk_parent_enable",
+	.id	= UCLASS_CLK,
+	.ops	= &clk_parent_enable_ops,
+};
+
 /* The CCF core driver itself */
 static const struct udevice_id sandbox_clk_ccf_test_ids[] = {
 	{ .compatible = "sandbox,clk-ccf" },
@@ -229,6 +359,8 @@ static const struct udevice_id sandbox_clk_ccf_test_ids[] = {
 
 static const char *const usdhc_sels[] = { "pll3_60m", "pll3_80m", };
 static const char *const i2c_sels[] = { "pll3_60m", "pll3_80m", };
+static const char *const pe_sels[] = { "pe_gate0", "pe_gate1", };
+static const char *const pe_broken_sels[] = { "pe_broken", "pe_gate0", };
 
 static int sandbox_clk_ccf_probe(struct udevice *dev)
 {
@@ -282,6 +414,25 @@ static int sandbox_clk_ccf_probe(struct udevice *dev)
 					      CLK_IS_CRITICAL, base + 0x14, 0,
 					      0x3, 0));
 
+	dev_clk_dm(dev, SANDBOX_CLK_PE_GATE0,
+		   sandbox_clk_gate2("pe_gate0", "pll3_60m", base + 0x80, 0));
+
+	dev_clk_dm(dev, SANDBOX_CLK_PE_GATE1,
+		   sandbox_clk_gate2("pe_gate1", "pll3_60m", base + 0x84, 0));
+
+	dev_clk_dm(dev, SANDBOX_CLK_PE_BROKEN,
+		   sandbox_clk_broken("pe_broken", "osc"));
+
+	dev_clk_dm(dev, SANDBOX_CLK_PE_SEL,
+		   sandbox_clk_parent_enable("pe_sel", pe_sels,
+					     ARRAY_SIZE(pe_sels),
+					     CLK_OPS_PARENT_ENABLE));
+
+	dev_clk_dm(dev, SANDBOX_CLK_PE_BROKEN_SEL,
+		   sandbox_clk_parent_enable("pe_broken_sel", pe_broken_sels,
+					     ARRAY_SIZE(pe_broken_sels),
+					     CLK_OPS_PARENT_ENABLE));
+
 	return 0;
 }
 
diff --git a/include/sandbox-clk.h b/include/sandbox-clk.h
index 70f888d600b1..59d580c9e8e8 100644
--- a/include/sandbox-clk.h
+++ b/include/sandbox-clk.h
@@ -22,6 +22,11 @@ enum {
 	SANDBOX_CLK_I2C,
 	SANDBOX_CLK_I2C_ROOT,
 	SANDBOX_CLK_AXI,
+	SANDBOX_CLK_PE_GATE0,
+	SANDBOX_CLK_PE_GATE1,
+	SANDBOX_CLK_PE_BROKEN,
+	SANDBOX_CLK_PE_SEL,
+	SANDBOX_CLK_PE_BROKEN_SEL,
 };
 
 enum sandbox_pllv3_type {
@@ -84,6 +89,12 @@ static inline struct clk *sandbox_clk_mux(const char *name, void __iomem *reg,
 				width, 0);
 }
 
+struct clk *sandbox_clk_broken(const char *name, const char *parent_name);
+
+struct clk *sandbox_clk_parent_enable(const char *name,
+				      const char * const *parent_names,
+				      int num_parents, unsigned long flags);
+
 int sandbox_clk_enable_count(struct clk *clk);
 
 #endif /* __SANDBOX_CLK_H__ */
diff --git a/test/dm/clk_ccf.c b/test/dm/clk_ccf.c
index 435c265cb07b..feeb7059cb4a 100644
--- a/test/dm/clk_ccf.c
+++ b/test/dm/clk_ccf.c
@@ -350,4 +350,81 @@ static int dm_test_clk_ccf_set_parent(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_clk_ccf_set_parent, UTF_SCAN_FDT);
+
+/* The parents of a CLK_OPS_PARENT_ENABLE clock run while it is changed */
+static int dm_test_clk_ccf_parent_enable(struct unit_test_state *uts)
+{
+	struct clk *clk, *broken_clk, *g0, *g1, *broken, *p80;
+	struct udevice *dev;
+	int c80;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_CLK, "clk-ccf", &dev));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PE_SEL), &clk));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PE_BROKEN_SEL),
+				  &broken_clk));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PE_GATE0), &g0));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PE_GATE1), &g1));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PE_BROKEN),
+				  &broken));
+	ut_assertok(clk_get_by_id(CLK_ID(dev, SANDBOX_CLK_PLL3_80M), &p80));
+
+	c80 = sandbox_clk_enable_count(p80);
+	ut_asserteq_ptr(g0, clk_get_parent(clk));
+	ut_asserteq_ptr(broken, clk_get_parent(broken_clk));
+	ut_asserteq(0, sandbox_clk_enable_count(g0));
+	ut_asserteq(0, sandbox_clk_enable_count(g1));
+
+	/* Without the flag the clock can't be changed, its parents are off */
+	clk->flags &= ~CLK_OPS_PARENT_ENABLE;
+	ut_asserteq(-EIO, clk_set_parent(clk, g1));
+	ut_asserteq(-EIO, clk_set_rate(clk, 1000));
+	clk->flags |= CLK_OPS_PARENT_ENABLE;
+
+	ut_assertok(clk_set_parent(clk, g1));
+	ut_asserteq_ptr(g1, clk_get_parent(clk));
+	ut_asserteq(1000, clk_set_rate(clk, 1000));
+	ut_asserteq(1000, clk_get_rate(clk));
+	ut_asserteq(0, sandbox_clk_enable_count(g0));
+	ut_asserteq(0, sandbox_clk_enable_count(g1));
+
+	/* A parent the clock can't select */
+	ut_asserteq(-EINVAL, clk_set_parent(clk, p80));
+	ut_asserteq_ptr(g1, clk_get_parent(clk));
+	ut_asserteq(0, sandbox_clk_enable_count(g1));
+	ut_asserteq(c80, sandbox_clk_enable_count(p80));
+
+	/* A new parent which can't be enabled */
+	ut_asserteq(-EBUSY, clk_set_parent(clk, broken));
+	ut_asserteq_ptr(g1, clk_get_parent(clk));
+	ut_asserteq(0, sandbox_clk_enable_count(g1));
+	ut_asserteq(0, sandbox_clk_enable_count(broken));
+
+	/* An old parent which can't be enabled */
+	ut_asserteq(-EBUSY, clk_set_parent(broken_clk, g0));
+	ut_asserteq_ptr(broken, clk_get_parent(broken_clk));
+	ut_asserteq(-EBUSY, clk_set_rate(broken_clk, 1000));
+	ut_asserteq(0, sandbox_clk_enable_count(g0));
+	ut_asserteq(0, sandbox_clk_enable_count(broken));
+
+	/* An enabled clock keeps only the reference on its parent */
+	ut_assertok(clk_enable(clk));
+	ut_asserteq(1, sandbox_clk_enable_count(g1));
+
+	ut_assertok(clk_set_parent(clk, g0));
+	ut_asserteq_ptr(g0, clk_get_parent(clk));
+	ut_asserteq(2000, clk_set_rate(clk, 2000));
+	ut_asserteq(1, sandbox_clk_enable_count(g0));
+	ut_asserteq(0, sandbox_clk_enable_count(g1));
+
+	ut_asserteq(-EINVAL, clk_set_parent(clk, p80));
+	ut_asserteq_ptr(g0, clk_get_parent(clk));
+	ut_asserteq(1, sandbox_clk_enable_count(g0));
+	ut_asserteq(c80, sandbox_clk_enable_count(p80));
+
+	ut_assertok(clk_disable(clk));
+	ut_asserteq(0, sandbox_clk_enable_count(g0));
+
+	return 0;
+}
+DM_TEST(dm_test_clk_ccf_parent_enable, UTF_SCAN_FDT);
 #endif
-- 
2.43.0

