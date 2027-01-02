Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231C0606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 17:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UyQOzqta;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RWD1D6vw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71CF340642;
	Sat,  2 Jan 2027 17:29:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vt7GNSOeIFgH; Sat,  2 Jan 2027 17:29:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6710A4058A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798910987;
	b=A9XdbYMxlwILDTvT22Gpn+b3NvnwVwvN93QcfDTsKav965QE0ZANYlvZsJnZVkmEZnZB
	 lYVWqRJG7xUA+39bUbWcR/+cSfJXjWY1rfcWceDP44xt5h1r8igXsoYx3A9vcDQNa4iQV
	 Wz/Ew2nhdLvM14+ewk1VAMT6y7snyEi6kUx/gZ+C3TCupk7h+SSOl24yX4pw//BPtV/VT
	 Wc95uZR38Pwmp6qi5vVdhapEFrXoM2AR8e0k/kA26TTityQHmRB9z0Mke73skyuRJP/ow
	 IKvrhEamAs8OqYxUJXpd51706s3zA9F+/+CBM7e4JLP4WSDCuXURxvQc7mcM6CWM18g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sWDlSRUTse2I6k+0dv41snAxu4661CztfWjFZH8Je14=;
	b=dm8LKO+xCPNZd5x5oWdzdYLvNDyaut/1q3ee+gsPl090UkA0rzHKAorJ6AiQpvUOGNXi
	 bVuUj8yBGifW7MexFcOdd33kmdPrjAT8iR0IwbWjH70kg1xSVIGlJ4BivKoyckoQ5fvCg
	 f5DN/3zJJ+2l/W/e+J9dP7gIXj6ACuIG+/JF+x0v7v0OYNjsHLEZitqJuQ6ZNgNmG15Yy
	 eIm5bdKOG9c5FXyO5NKXjWRq876Q8jYbjMyYhlNMGHFWfd4oljJLyOHLphRZ1iGzBLFO7
	 yHbTdgoitOgqndW2VkqVHj1aVka3KLyXpRkIhmC8oHcqHAJHxZBrf3sgNKr71NNeRQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798910987;
	bh=sWDlSRUTse2I6k+0dv41snAxu4661CztfWjFZH8Je14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UyQOzqta/JJyYSesWaHQYbeD6ooEyCga4tHQaVAPgFVgZV5rcckXPTDicFyIWxxGl
	 pvjYfXPXOQYbjTCeIpgdoekVseMWcW2/hozMJf5dPlQycx0hzc7QC4NxQxF6RqOcOG
	 5Fs+7GWBGjmNgUeYospqr5KJ/MMaUqH0e+WyprxUouUhKKqGBi4Pu6fWPCOtnviHct
	 4eAYTGitit9nzWO6llTly6ZVEqrnY8oNVh54vKFcCMDNuIRTSINwmcMTsmeBe9ANsD
	 kr7Bh5uCL8G6kw6xu82oNvBc5/4Xx0JSQiAP2Tct40VSFxiFhdkf78j5SZ0ulLUa7c
	 A91VfHf++IlEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6710A4058A;
	Sat,  2 Jan 2027 17:29:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F3083D5D
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D91A2400AA
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SaOHdPjmPWPW for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 17:29:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BA2D540073
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=RWD1D6vw
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BA2D540073
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:41 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so65503635e9.2
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 09:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798910979; x=1799515779;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sWDlSRUTse2I6k+0dv41snAxu4661CztfWjFZH8Je14=;
 b=RWD1D6vwkalUUubmsIWmViEsOfK7BAAMuw3eG/kB8nvv8LYRVRfOPdV+7+JCjmcDHA
 b4C7Z4+ZC/XMGNOawH4EmXoMiASf4cLLegDx5IqI6MwtGQTGi/sAyByoZm8e0YQoY9Wk
 hgdLotIaUiW0pNrFmQsqI6Y4nn0fZq/bxDaZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798910979; x=1799515779;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sWDlSRUTse2I6k+0dv41snAxu4661CztfWjFZH8Je14=;
 b=CpIEYarlwS7hoGgf2emNhSQuxTlDoVQHt4/lB2FJemwo/R4XPDE/ToZPabB8cWXprW
 tP42dNF//qyMHLP/10BscaB5yeSDGZB9ui1L1p9sUuh3Mzo/zzGKTewju9RuMcVHloY5
 bYtm08zWOewmeJzidVrmG8rCcxHp/G4ephzwFfCkaMvsqV5CbS9iu3HuIicJhLtiq6Ud
 Isuxv9E/C2c2V9voDngiGfLTbbU4c4nfU5PeSBEZs3vfZcQGC5o5lSMfAqViHNFERMRr
 VhvtWyp+VWaoAcp4tkec4PajuLvUOuRz7o3EvpOHDkLNCXE+QiVKrgFbcNP6gkUPG/kC
 /kow==
X-Gm-Message-State: AB4q+uFQGg2wo7BDyWbs2GKQg6EyblOlw1suvbw6Uk8FH8hNig8zKsL4
 6HjMTZ2RevJvGg3ObqnOm5egv4LZX3BCbr0eBYABhNgIteI60XOzjnuu3oDeABes2JL9Z5caa0E
 caXMZPk4=
X-Gm-Gg: AZFdTZeSQnDE6QZ6l29fBfdj379Q3/GvGsPpl3bKy/+DbgPRVLca55pLIx9pcDOu1Kp
 2L5vlJXBfYX/X6yaNGg/dGxAw6gMBBrD/bEfKm4zAhhqSbPuwU0oN8GVZnNjrtKTL4bldS/rDpa
 UZmGDNfnRq/ILO5iKd9HXSZmjV4H0DC0Hd0npRD3jj9jTTxjBL5LQA9NJaW/tAwDoWoViEAfmIF
 VdJ0/8rArQ9LoBo9vXB3T7fA6z13ZWbNAE+HTaWvBaIbnhdppK56NlZV8LKRGbeYviD1h61E11Q
 0kBJE2yMzoK1MVKj1ffD8wHLphOdCCpqetOfdgWy5IoBOtLyt5RTOiDDskbdeIVliQo3BU50OEr
 T9VytNPb8qvG2K+rvoh7Jdoir9fgXvtgunJNmvJnlhcXdYbHFzgbDWvYl2Sc7vNM3xy1TwzG7/9
 NevptE29V+7jZxN7P8AZyF53WXcjeywF+rc7e2l5cfC63jdRNCIeJ6tkmVHbII6WsnQE19LbI93
 s8BVDN3Rpwn+lJ5ZOcb7nAlYehVk3yaTQ7b7luKN1iIyjIOQAsUe9Yhq+Kh0okpvvmKAmUSYZSA
 MpAlGLqWQxFLyVx2amaSZpOevZW5fHPaO7Vn5KqXiYMuYij/Z1A+qfhJomJgYdE8NHhmM6TJWXb
 Uy3wB87rh50D960aOw5Xx+DYd/T3y8t7D7R8snvu8LMSdKLn93azgiBquTkkxohDeCOVbyqIu7l
 aSRULuePi6Goy1LQjaYo+UZMMVYKxOzhWPBI98pkNU3wiDk9s=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id
 5b1f17b1804b1-4bdcf8d62e6mr548628855e9.24.1798910979485; 
 Sat, 02 Jan 2027 09:29:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-95-237-97-23.retail.telecomitalia.it. [95.237.97.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f2020aadb4sm5587347f8f.16.2027.01.02.09.29.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 09:29:39 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v6 3/7] clk: clk-uclass: fix parent reference counting in
 clk_set_parent()
Date: Sat,  2 Jan 2027 18:29:15 +0100
Message-ID: <20270102172923.907086-4-dario.binacchi@amarulasolutions.com>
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

Changes in v6:
- Disable the new parent on failure only if clk_enable() returned 0

Changes in v5:
- Add sandbox tests

Changes in v2:
- Add patch

 drivers/clk/clk-uclass.c | 26 ++++++++++-----
 test/dm/clk_ccf.c        | 72 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 90 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 97228e5411e2..54466e241c38 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -631,7 +631,9 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
 int clk_set_parent(struct clk *clk, struct clk *parent)
 {
 	const struct clk_ops *ops;
+	struct clk *old_parent = NULL;
 	struct clk *clkp;
+	bool parent_enabled = false;
 	int ret;
 
 	debug("%s(clk=%p, parent=%p)\n", __func__, clk, parent);
@@ -650,27 +652,35 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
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
 			printf("Cannot enable parent %s\n", parent->dev->name);
 			return ret;
 		}
+
+		parent_enabled = !ret;
 	}
 
 	ret = ops->set_parent(clk, parent);
+	if (!ret && CONFIG_IS_ENABLED(CLK_CCF))
+		ret = device_reparent(clk->dev, parent->dev);
+
 	if (ret) {
-		clk_disable(parent);
+		if (parent_enabled)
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

