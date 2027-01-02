Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B189606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 17:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fD4kqcxs;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QSNAktHG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F648605E7;
	Sat,  2 Jan 2027 17:29:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z6WvnOz8dE7f; Sat,  2 Jan 2027 17:29:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5DCA2605DF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798910985;
	b=EAKHWczXPp8UP4wJ6yKDUmBGcGXJ/PBwi3Jly5AUuo+pNBNuHUIgbG4sNXH2J9v0J+dc
	 0rWBAan9w0hCWhGVv6/HDVeOIe9USjz/l+UmTQMa6eimhTgSElUmIe+gtBiLOuPOHDK8T
	 wNzyaK8c5O5+snsKezLZDU2T7avhqe80UTzzp882JHEFXP5tXzw5aMjICpfHXpf1dP1Mj
	 LNXRYpolFz8CjppRlgZ5Q6js/u3f1SwqWE2RKN1/fDnLnYKkFXAlTwqwzNM18UzsMKmBI
	 jzihbE0NiqOd60b6cRlH357bjlEWpaS2yJkrNTCq0EbroqIclIxLBy8X0nHlYusLK6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=16rhlfKcXUxNvRiifg6bBB4arK1M9dumtKAWbR2f2ec=;
	b=g/qGd8yRfT+O0SCLH7KV8r99LQ0kpMqlhJ5MZ+wUCqZD+Qx5Ek118Vvv932KP3NWk9yp
	 xXXAUbmSl8lqBPSRvxccrbMes4Ah/dJoGkynwN9NC8dnT9mzf1NHsUfInfl2v6IS5IW4b
	 IE27E3doKMSL02/mJLLRrJAyYAHxTXMAYE840TfRxjLHh8ynpmw9cwpNFyfh9o5S51PiR
	 BpGcDA9H39Go9LrmavotWGO8gIOc6jiYycNGgD/AtNd0OfHh42AEzYEObfmFX0STtFWI8
	 JKCz7+p2Eq8kE7+KED7VHHthzMCbhPv7KwQ/D0PTjgX7PvRkszua1ptUfqmbU4tbtyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798910985;
	bh=16rhlfKcXUxNvRiifg6bBB4arK1M9dumtKAWbR2f2ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fD4kqcxsZnUqdfescCw5wAsc74m0ipVU1AkrEQxJ39IFe1cbxI/tlvRoo1uvR4dKs
	 BggsAnHbLcFIUZUO0eXb6Y1bBhhArXOXBblCrPMiYVmaaFUJPpw9g3/xmbPYcDgsy1
	 eRRA/IFolGb8snxy/Z6X+8PEHB+AeCLTywriaNq/GtJBLs2PwHLkcH1PuK0H2sGA6E
	 zN/TAvdIIZo2BpkFGY0OJ94bg0RNnrvdibf78+b1NDhUSUX09f1VGTFu9r1eUVGTIb
	 Op86JhAYr5G2Gze7Xv6qQMpPN/oFVNMNvaJgWV+n1E+f9sXR644NCqg9tcvDJenAXh
	 +jljsI8hDkIXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DCA2605DF;
	Sat,  2 Jan 2027 17:29:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 289C51A6
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0F35B8082F
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mjkLS2wWkgDB for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 17:29:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1BC128083A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=QSNAktHG
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1BC128083A
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:39 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso4161116f8f.3
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 09:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798910978; x=1799515778;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=16rhlfKcXUxNvRiifg6bBB4arK1M9dumtKAWbR2f2ec=;
 b=QSNAktHG9WLTPdOqBwtqoJG/DfIfjLVHsM+33GuU7XgwyHhF12JdZPKTRRlNwAT25d
 Bx8BI4CtSCXjmyWIq+Yk5InviI3Z37rVzxQjhR6ZWO4yG/8geRxxLsIA7Cnp67ykiONP
 9i/5gTXwbCCR70dZwsbyEu4Ig6Roasw9lJ24E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798910978; x=1799515778;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=16rhlfKcXUxNvRiifg6bBB4arK1M9dumtKAWbR2f2ec=;
 b=2gnDQS2nmJZ5v2XxNilDuFvvTvAH/jzNdvoXkk97j+flRjjUGJkyi6+5I2OALSvr2a
 k0MAQW6OJXnRIqHGciMmo7LvjZh3wUSSNW3eRKAApUZ5j7iiyAuXlszK7Hohug8qSppW
 aJTvy+yJec5fe1QcF3GAUY7E1nouh8QjoeEZIL3eZt6Zi6ixxt68kxc9mP+NadRBd/I2
 S7NV90slK6VMUNyIcPc1YI/z3GcUP5oid9jOsVykD/5RP1clADKDIHb9hEIcH+LWeHK4
 keuLjDxqfuqq72nLBYgXyFetDnADAE5fxnOT+KNsd2lE03sJZ6C5dsIHplns0Rv4/BWj
 AODA==
X-Gm-Message-State: AB4q+uEz/75FeDO06kbS9Tw8MzBrgbpxfFl9rP700HorCVLzl5avmSeS
 KOrgmQp+04eQ4QR1juyTWojiisKNxhPTUoVR2Re56/4mjNvIDAgwOvn/za1+zV5MwG+qYO6TTWf
 Du0Q1ISo=
X-Gm-Gg: AZFdTZfA8zZ2xqhqt9irOj/2uICA7x3KhjVLlxkq3oTq+SBpWX6oxSMsUAhXNqnEKad
 ZGSvXdj8ezw3fp/XgFs0tKAnkm40Np9W8YCmG9b76Bgj+1Q1zRx3D2imUABNlRB+LcKB3QN8Vt3
 khUCsxTKep4JeskUo2hu1IjZsG2EHDNMECZQ+LizkdKbuN4P8BqrbTIVjd8eBAZTIMTR63bSKl+
 bsN447kZ0mOGXV84U3UpCna7+fTivuvpGAd4Rj7fJ8XHx0RaIBha2fEbQ4siOJC/A/AFPBMCPi0
 37doffOufnuoVY7GtVB0lbxnW4SZwIKBVXHcyDGU5Lzf02upU6BJ5m/YqXxdSdMrv6wlGX106ND
 7K0qeid29vj7mMR3R/gfMF8MmLbjc9qAthtRRhza43gzGpaWqPOiI1bs3VbnZYu68Ql0C6A7V1h
 bClO/wN3khZjSW+2YO1c1s36RsLw4eWZjNPoH7NHtWbBXxaWNRTCGoyNldttZi5SZme3pGoNDZV
 0NmHUyXaHLR+1mahIncNFA70z2HFlRmQSYM+BLzEHKOcJsM6o8220UxDNjtAJede3pdyKZiw78C
 BWzyE0+1XD3qi+yMbsD0zEqumtUwR4WlEzNzlxzfPqjQyefo+PP1xbt3mspTpbY8KOuw4hZg/OR
 43IVSQf9Kp1QqIN+O5qrFxKyZdDB22ZCgeinfMIphqz6vmnHK/6PJqBoh0R+Hd/BGDLB4FhE1ZA
 QvHm92mz5CWsH/TH0udUbWsLbfaMkFRYJ0b9O1VRMdZkVQI+g=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id
 ffacd0b85a97d-4effe8c3a0amr58263230f8f.15.1798910977965; 
 Sat, 02 Jan 2027 09:29:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-95-237-97-23.retail.telecomitalia.it. [95.237.97.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f2020aadb4sm5587347f8f.16.2027.01.02.09.29.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 09:29:37 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Claudiu Beznea <claudiu.beznea@microchip.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v6 2/7] clk: clk-uclass: fix clk_set_parent() on consumer
 clock handles
Date: Sat,  2 Jan 2027 18:29:14 +0100
Message-ID: <20270102172923.907086-3-dario.binacchi@amarulasolutions.com>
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

With the CCF, the provider of a consumer clock handle looks up the
registered clocks and calls clk_set_parent() again with them. Back in
the first call, the handle and its parent still refer to the device of
the provider, which is then reparented to itself.

Pass the consumer handle to its provider and do nothing else, as the
registered clock is already bound to its new parent.

Fixes: 4d139f3838b4 ("clk: bind clk to new parent device")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Fabio Estevam <festevam@gmail.com>
---

(no changes since v5)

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

