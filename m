Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A11606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gjB7F6YL;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=xJTt+d0Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06586405FB;
	Tue, 29 Dec 2026 22:39:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KahS-55LNveH; Tue, 29 Dec 2026 22:39:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 76817405EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583986;
	b=AH4cTEx4AOOESEi9PnLIJtNfakigNan1uhk2yzCxDmrjUSMgmTNOcAauaaAfwxJw5a9G
	 fLCKVpKDuPvV7X4cNSX90qkaFL67CFKGHVBRVimIGbibmbBE7ECxLgFBlHtwo4ouENP9y
	 sHGCxfSPA0XOERU5pjgAi8N1oD6GxI5VKa3+82YUacS6Gro0Tuze5rOljg/kCjZ+NrldE
	 4oc4iaTRC9ZaRrBBf3NjL43dMWDr8MyPHvRJ6Uv/H2gbN+lsWPM8jyvBE6BwHFMABZa97
	 EpIRdPBtgT2gH4cpoDIZ/Gne9AIqYxGLxV7J2oaTrMdBR5E9MgQEdtAtQvaV4O+MDlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583986;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=V13pxRJP7zfBU+Qg178wqLOMGPPu6kAVnUYYfz1OXH0=;
	b=rkwrZNFCh9t1YaGNxI6bOWanA8OpgGPzFAi+uCXYTsnzKImRsev12oHAKn3lNR3FCJ3f
	 WaHH79R4IRKi19TKqej63QIgcGYmp4kDgTU2Ri9E23KdgMymXBZIkgei+MkH+U1cedCxj
	 moWyzf5DOTsRH7WT4CsJs6RNSPwnBDXTC5/91zo2kgE2Y+UP0gXMML1JmCrU723ddZNkp
	 Ip6HNa3PLjjBOiv0cmrRBc52tUij7liJeHICx5t8qQ/8piKGvzRsspUTW3Ww5cwsiLkhz
	 Tu4/G0qjNx36RXfVWkaQV2EKz1JB93ZvWqyBH+f06xPpsZwO54OnuBsM+k2h7jSU2xw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583986;
	bh=V13pxRJP7zfBU+Qg178wqLOMGPPu6kAVnUYYfz1OXH0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gjB7F6YLobJdoT2UVArH+vDv8pG46SzEep5RzNFnPqnILM1G1I1XrcoI/UEt6OZy9
	 DdRuh77JRxKqZG+bWaOaSQxCJABYY2G8B5UXkJJGzuAPMC/ieswj4mOja/eHlBMoaI
	 nbVxOTRHmiPZr2HUfk/uvxs2xIbRWoRlMFUDA825DwiKan6NMysJwri/XJSH1BzRA8
	 fHFeB2wlaqR1OlAiqCz+AQWUU5vyawNVrvItIQ5LwnQoo3w+oJFx65cPdSi1eKYzK1
	 iroVdNjpMpfdseGE3gaWB3EvJxUHgvCihgvwfLAOZwnlewsW+s6Zjl+c2c8Ryqbthn
	 0UR35p+xpAk8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76817405EF;
	Tue, 29 Dec 2026 22:39:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B5DBDA4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 017CD80A84
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zmDbOfSxM9iL for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4411280882
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=xJTt+d0Z
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com
 [IPv6:2607:f8b0:4864:20::52e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4411280882
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:40 +0000 (UTC)
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-ce150734d53so3169850a12.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583980; x=1799188780;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V13pxRJP7zfBU+Qg178wqLOMGPPu6kAVnUYYfz1OXH0=;
 b=xJTt+d0ZjWVm4u2IWKaKKuUMP+VO3CiwpmyTIkkMpiJ5PYIQ1pCkI0UMSBu+iQRS63
 dvs6IIr6BDpxinkchHEfxJW4ZHT2T4FOykNyUZzEwurALA1aM7e9Yup1WelkBigIie+Z
 BrRUVwgIYyGOnnvRabq1PjKXEvX9f9quvQSQHnlhn4q5tTGfB98KhsmKDFoECVHvkxTT
 uAMxqZV/D7Kjy/HVq/HmP8wdU2beIWzdYZQ+MBocUrvN8RGtvQGS+gpd/tkHOQX5BWbR
 H6oMzIHTeXgJKdoUtXr7o2tibZSMt6BLN/Zk50/zWIXUHAp9L4UZuYLgZA+d3Cjfp5p4
 YYzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583980; x=1799188780;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V13pxRJP7zfBU+Qg178wqLOMGPPu6kAVnUYYfz1OXH0=;
 b=W3naAdHtTNEkCVY8tUXo5MiZYEy6MWpKmiZAACdfhBIwkie5UOismeggAzwNyWM5ZX
 CUxw8ji/+pEOJdZ+fgtYHL2H5H2W9qmlICGWlajrXThuju+N8LKxkxUG8s2F0UW4OO1A
 A/19OBqNpMyAPUtcchhOr6+7nBWoXztvROw/4Ou3g+JXc/Uc3sP7+6glL1HK820J0I1S
 aVXHo9vc2VKaWTrPM81yjeAUZiWGJ8JXAE5gBlAY61aOsbGBkiRxf0ae2YEkz1QoLFhk
 5Choicf+hA3cvD+1q7sm9+SG/wR8etBBtlaoWwcByh8XetaRiZeLmizDdToMPq+Wulwj
 +9AA==
X-Gm-Message-State: AB4q+uGuZ1QLRb4cmN6yPKqTnnfWuXh0dX0e0qkBySETn/Y2poycAfdb
 GqzJoIKDqZBA0J/TPwVGGLhGX0L8z8KzPnha0I136yQNZ6wkCc/jG3bIJN5hCB3oE0Q=
X-Gm-Gg: AZFdTZcl8wzxLgVoZlayqoQTs0Jk8FKcmIbJBhma1mLx1+3S9RS/31DCrwbJwwMKLRv
 JErFTotYnkybeeV3xQtWhBsTyBkwK0EgIdF4lqwORHSICmWYER1WmAxfWlngmpso6yZ/KA6HtVy
 6kUKG0UaCXg1DpM1AmHc6tq/xvS+Ty8yklOi3gWLI/RL48c3kNRjnU1iOIMWMbQkEnKeEMqyyGK
 En4qOnZg+ojb4l5DvCpMVOs/vmKL5fAAZHXEafEBaYn80kPn0GScsePtKduZyxAu5FHET74IUlG
 Aoijk4cfJCpF7hKr57VgL75LstM/2IYFvStAwd7NYfDOTzyi/azMJG/jGoPux+FrM7o3Uya9qKl
 ZzZXIH8wX1TNLtGvB6OYHwMcqt0AmSc+4gEsEXaPbKfWlZXD7wJBGXx9cutqK6SZb4BrZSdGhZI
 TNJrdkUU8sjJDHLw9+hq82XS5kwcM+hNnjnuISZaaNDB609A/Y1pjjUlDgI8D1TfldSfFOtSkRv
 BqbqzFAMzUY9eF41Ee5YygSN/5insN/eOoKjO9UveA0FXd7CFEYhguVX4FUutVbr0HZ5ZZIBj+X
 wNA5SNMM/k5oy4oEOlnUt2dewTUGbqMbEFJOLVK1nX3j39Vj7rxMt7gWsRRAlgZggddOfa6RRSh
 OWeeLp/CY6RzyH+h0kV7inNa7N2zcA4Y=
X-Received: by 2002:a17:90b:3f0d:b0:3bb:ae46:1294 with SMTP id
 98e67ed59e1d1-3bbbb7c6b6cmr20478178a91.39.1798583980149; 
 Tue, 29 Dec 2026 14:39:40 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:39 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:33 -0800
Subject: [PATCH RFC next 03/10] net: eth-uclass: guard eth_start_udev() and
 eth_halt_udev() against re-entrancy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-3-14ff35b30222@wkennington.com>
References: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
In-Reply-To: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>, 
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>, 
 Yuxiao Zhang <yuxiaozhang@google.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Peng Fan <peng.fan@nxp.com>, 
 Vincent Jardin <vjardin@free.fr>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Denis Mukhin <dmukhin@ford.com>, Alexander Koch <akoch@initse.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.15.2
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

Driver start() and stop() callbacks can yield cooperatively while
polling link state. Without a per-device guard, a second call on the
same device can re-enter start() or invoke stop() before the first
transition finishes and updates priv->running. Unlike eth_init() and
eth_halt(), which share a global in_init_halt flag, concurrent
multi-port bring-up needs this guard tracked per device so separate
ports do not block each other.

Add a per-device busy flag in struct eth_device_priv so overlapping
eth_start_udev() calls return -EBUSY and overlapping eth_halt_udev()
calls are ignored while start() or stop() is running on that device.

Add dm_test_eth_start_reentry in test/dm/eth.c.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 net/eth-uclass.c | 10 +++++++++-
 test/dm/eth.c    | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+), 1 deletion(-)

diff --git a/net/eth-uclass.c b/net/eth-uclass.c
index 2df24f5a51a..88a8034237e 100644
--- a/net/eth-uclass.c
+++ b/net/eth-uclass.c
@@ -28,6 +28,7 @@
 struct eth_device_priv {
 	enum eth_state_t state;
 	bool running;
+	bool busy;
 };
 
 /**
@@ -286,6 +287,9 @@ int eth_start_udev(struct udevice *dev)
 	struct eth_device_priv *priv = dev_get_uclass_priv(dev);
 	int ret;
 
+	if (priv->busy)
+		return -EBUSY;
+
 	if (priv->running)
 		return 0;
 
@@ -294,7 +298,9 @@ int eth_start_udev(struct udevice *dev)
 		return -EINVAL;
 	}
 
+	priv->busy = true;
 	ret = eth_get_ops(dev)->start(dev);
+	priv->busy = false;
 	if (ret < 0)
 		return ret;
 
@@ -379,12 +385,14 @@ void eth_halt_udev(struct udevice *dev)
 		return;
 
 	priv = dev_get_uclass_priv(dev);
-	if (!priv || !priv->running)
+	if (!priv || priv->busy || !priv->running)
 		return;
 
+	priv->busy = true;
 	eth_get_ops(dev)->stop(dev);
 	priv->state = ETH_STATE_PASSIVE;
 	priv->running = false;
+	priv->busy = false;
 }
 
 void eth_halt(void)
diff --git a/test/dm/eth.c b/test/dm/eth.c
index 11cec6019f6..bbd2eccba72 100644
--- a/test/dm/eth.c
+++ b/test/dm/eth.c
@@ -280,6 +280,64 @@ static int dm_test_eth_halt_udev(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_eth_halt_udev, UTF_SCAN_FDT);
 
+struct eth_reentry_ctx {
+	struct udevice *other;
+	int nested_start;
+	int other_start;
+	unsigned int stop_before;
+	unsigned int stop_after;
+};
+
+static int eth_reentry_start_handler(struct udevice *dev)
+{
+	struct eth_sandbox_priv *priv = dev_get_priv(dev);
+	struct eth_reentry_ctx *ctx = priv->priv;
+
+	ctx->nested_start = eth_start_udev(dev);
+	ctx->stop_before = priv->stop_count;
+	eth_halt_udev(dev);
+	ctx->stop_after = priv->stop_count;
+
+	/* Another device is not blocked while this one is busy */
+	ctx->other_start = eth_start_udev(ctx->other);
+	eth_halt_udev(ctx->other);
+
+	return 0;
+}
+
+/* Check per-device re-entrancy protection in eth_start_udev/eth_halt_udev */
+static int dm_test_eth_start_reentry(struct unit_test_state *uts)
+{
+	struct eth_reentry_ctx ctx = {};
+	struct udevice *dev0, *dev1;
+	int ret;
+
+	ut_assertok(uclass_get_device(UCLASS_ETH, 0, &dev0));
+	ut_assertok(uclass_get_device(UCLASS_ETH, 1, &dev1));
+	eth_halt_udev(dev0);
+	eth_halt_udev(dev1);
+
+	ctx.other = dev0;
+	sandbox_eth_set_priv(1, &ctx);
+	sandbox_eth_set_start_handler(1, eth_reentry_start_handler);
+	ret = eth_start_udev(dev1);
+	sandbox_eth_set_start_handler(1, NULL);
+	sandbox_eth_set_priv(1, NULL);
+
+	ut_assertok(ret);
+	ut_asserteq(-EBUSY, ctx.nested_start);
+	ut_asserteq(ctx.stop_before, ctx.stop_after);
+	ut_assertok(ctx.other_start);
+	ut_assert(eth_is_active(dev1));
+	ut_assert(!eth_is_active(dev0));
+
+	eth_halt_udev(dev1);
+	ut_assert(!eth_is_active(dev1));
+
+	return 0;
+}
+DM_TEST(dm_test_eth_start_reentry, UTF_SCAN_FDT);
+
 /**
  * This test case is trying to test the following scenario:
  *	- All ethernet devices are not probed

-- 
2.98.0.rc2.307.g244b56dba8-goog

