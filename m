Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3186606A335
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hucapTbV;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=g2hX+M+B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 348A580B6D;
	Tue, 29 Dec 2026 20:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d50MXxm2lAzD; Tue, 29 Dec 2026 20:10:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E942C80B42
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575024;
	b=AG67VNRt4bMDUCPsqsm+KiKNzkekT0zEN99LtvyKyFJKuRjnyAFAGV2BcypFP3qn/KF/
	 sXV3usEw9jQma52PrLPVvVwvlaHtx9M6CPQJnBuDxDc7AuIEuBFXziDnreddVlRWptZOH
	 SQ8w5cyfagJPV/FQgaLialu/Iu/lkyhZ7SB+cApaCM2S2B6Wox6FWQyzR07djWS3yAXAc
	 es7QW6oAxyx6ffSDNIt6q5XlIGJzsPhsuWw7UOfUPo0kGYJEP+3RJU6fHFn9kkpGR1sFY
	 4zkSbVdxYDxoDOp1OiQN2w/pFF8RLfHGf9dJCtlGb/UBOSsMZbzC6CVlECjK+eiVagw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575024;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J5LKrGDKp9dqwEAjvPLNLET7/9dnycwmX26KZcvNvRo=;
	b=foboK6V/faL6792B8cQaghBw5lZCs+ZeyfP5Dzgl6wyRI++uvnbH0sBbFUDe7/psEqyQ
	 tsZK5M97azDgrBZL9H8cJOn7D26tvwNQtL0dU8aQWPTdkbQCoH8/VAvO77/awbnsKEbKz
	 xjPEizDuyG4l0yX+Vx5n5TFjF4bjy2cfy20PzfKsZkb7ZgtDP8rr3avuB/RG2N4LUZz+X
	 ejO/E12EZirXxXWFhVVTCSWScDPxnwGaobigGl48ZqZr1VmN380XpXF5ItDY9R8Tv4dTL
	 gwrDOTy7bdzXmonEJId5hBCp8MNitJrtjd6UJLXmwnZ5zNSEzjNN7rr2fGR/UmkMNtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=g2hX+M+B;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575024;
	bh=J5LKrGDKp9dqwEAjvPLNLET7/9dnycwmX26KZcvNvRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hucapTbV7TwxJXtnxXGcmQTiq3SQnXQmFBi5sZyhFPl5vU1uQVq9yi4bXg9FBuT9r
	 DOsO9R2fucSKWHAvR2bou4vboSkoZdWzBy8KD0b3LPjsHLvgw3ykAXzxfzt+XjkAy1
	 cGVfqZrbv5tCkqLsRVAtQNeD9wX44FunFRkREKEows55gzcQ1yZTIWmNNevNY5cC/u
	 eYFdqrn5Wt64At286z9mWghD3iNiPWSheyzpyyNGjimsYVxALaTS1AtIL2WbGJAZPF
	 k0vOIY4quX7HAD0zemxAkhp1i6se4qwbnS+0L/v0XhJ1lsKDR6nmLV7EbVU4dVVh7p
	 R1udv/AINYb0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E942C80B42;
	Tue, 29 Dec 2026 20:10:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B0E0C296
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 94DA980B3C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KWB2T2KS2ZJu for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:10:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3000C80A86
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=g2hX+M+B
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3000C80A86
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:17 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so45496565e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575016; x=1799179816;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J5LKrGDKp9dqwEAjvPLNLET7/9dnycwmX26KZcvNvRo=;
 b=g2hX+M+BP3KqSRcesXosFX8f/nCtJYygYafFfqgxjJCifsLpff8MHQ0aa1xzeHEjDb
 W7PE4IfeJrUtktscroOmMWigKab7A0cHw5YjJHlB8pzVedfqTigxBoR90MVGUjguNb5r
 JPRxK4pGewxgUBxrRzbP9QrdTOuuyDPGPYxNA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575016; x=1799179816;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J5LKrGDKp9dqwEAjvPLNLET7/9dnycwmX26KZcvNvRo=;
 b=hmwngBqrxAM5Ww7FqKIE38RFOFhVpzc+YmGRkcAw9eC+nmNSEDgYOq2m77KDg4VtwZ
 TrdiaS4G5e3udNuaAk+Hn3fZBzdX0RtnAJ2nYE6FeG3iBWEix137/7/n/F07lz/9a3YF
 oTYCrLJIpdXcjgVXPxYsYoyj8YAurrOmwUjXmXPLMWE5/ALsm/I/wJizEt4uoeUrw1Rh
 jqnX6FWvq4bMg0WtMfdawOGTgnZY6liI6OiU+pDq1TqC2pybt/wakeNdIOlRXZyQgyAA
 ibBhhtQpw9z510vzX49LvLf98CH881qCEbpORfOk4TW0Rpu/PfRDp8q4Lwm1tbYU0SQN
 +DvQ==
X-Gm-Message-State: AB4q+uFOKKeG1uGnVs2ZnLnpmFJsIUAVRBi+9Im6fALG4+DFBskuZyNi
 WjYFXxLiWeE13EDoyFL7nrNmM+HYGW8V12FaTmknGT4HSMGJC618L4wKdBGOb6Pcyq1f2zMbfsW
 kwTU1qlY=
X-Gm-Gg: AZFdTZdMciww6/SCTLo3mvRRfjj4b5E1/kM3onYOFgy7KSabElU2ymloGTuRAWVmoyh
 7VkrkQeGXS8mC7U3uoIskZPgm7jRW+l57zjlj186IIPbpzxObTaZjJ/OgLcyE+2q/JUylmXTXtj
 nQx9AAIDe5FCiVDwxGYZlA8TNsN5aUc+FyzoPJ0umdTg16o6WaDS3ZnvNwSy0lfN+MX1hqWhF5/
 lAYvqYby/cHYDPyHuOBKXSSyZRcZfeuTjazdtgNqgJQ58yhy20HcfgxhduGpAN6WB0MbUWJhZV6
 cZMPnbeGVb59FXOYNx1v+XBJ+XXt5oPq5G8qRB6P+6AYm0/SkMGiI+uabQLab1+llmervfYwmbb
 aZW47X9tUMYoGeTwCalAuasUNE6JomSrmPfyRa6Gxt+2Qx331hfL2nBTzw0GwDOyT6eiqOBL32/
 ZwT2vOm+zFUUV3H2MkXKazGnf2Z9Ere7yiWRstoKg9Dqt5t7qP59IzeN7LQnmZo3kMC5rAygK0p
 Q5Qas3gBxek6DYjonDAtzSOyhMKuUxqmdIvAH8vVyL5+lrjnPiBLQ4p5jgK61LsKkEkj9OptkJu
 paGzYVj/FTh4S6aWLOeoItVm2k4aoOk+eFuLAvx0RwFvGYi7bXaZyC3iVMkBvpFQeD+BEs+LQYf
 dsBqccWIsE1HK9ZT2ZnpnEgWHNfU5ciV4eRFAHK+56mCura2y2x5tylvwcJuHms7zG/3WmaKIZc
 4nUw/OFztgZ7PNbOAH/7LfN2R09t715UXbNdKjdmXDc+tHA/8WI5r+yKWyNfUhrZS54w==
X-Received: by 2002:a05:600c:4e02:b0:4bc:3399:c9a6 with SMTP id
 5b1f17b1804b1-4bdcf8bfbb0mr410750905e9.16.1798575016057; 
 Tue, 29 Dec 2026 12:10:16 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm495423445e9.10.2026.12.29.12.10.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:10:15 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 4/7] clk: implement CLK_OPS_PARENT_ENABLE
Date: Tue, 29 Dec 2026 21:09:46 +0100
Message-ID: <20261229201006.465386-5-dario.binacchi@amarulasolutions.com>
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

From: Michael Trimarchi <michael@amarulasolutions.com>

In Linux, CLK_OPS_PARENT_ENABLE marks the clocks whose parents must be
running while they are reparented or their rate is changed, such as the
i.MX8M composite clocks.

Support the flag in clk_set_rate() and clk_set_parent(), reading it
from the private clock like the other CCF flags.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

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

 drivers/clk/clk-uclass.c | 74 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 68 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index d0e9204c9acc..f8d85cd3973d 100644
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
@@ -633,6 +681,7 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	const struct clk_ops *ops;
 	struct clk *old_parent = NULL;
 	struct clk *clkp;
+	bool parents_enable = false;
 	int ret;
 
 	debug("%s(clk=%p, parent=%p)\n", __func__, clk, parent);
@@ -652,6 +701,7 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 		return ops->set_parent(clk, parent);
 
 	if (CONFIG_IS_ENABLED(CLK_CCF)) {
+		parents_enable = clk->flags & CLK_OPS_PARENT_ENABLE;
 		old_parent = clk_get_parent(clk);
 		if (IS_ERR(old_parent))
 			old_parent = NULL;
@@ -665,21 +715,33 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 		}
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
-		if (clk->enable_count)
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
+	if (clk->enable_count)
+		clk_disable(parent);
+
+	return ret;
 }
 
 int clk_enable(struct clk *clk)
-- 
2.43.0

