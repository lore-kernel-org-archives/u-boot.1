Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAB6606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fpwTq3Gg;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MQrYF4Sn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64BD140903;
	Wed,  2 Dec 2026 10:27:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jxJ8zyl8lsLu; Wed,  2 Dec 2026 10:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9029240919
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207257;
	b=EtP2aIFsxJFFF71ombtZ4JE928xMDKpEQm5/tQsfEPp3QkqVdQzqmFiTerG/2hjBcmQG
	 mqXOGfT62IXlfUCZFsLd4aK4Ucort06QqqyOye5iFzI2VE/1w6WHJEU5PGC2Zo+giqqPU
	 DPD8mvYLE+hzB683VPao9OWI8v9G1foEPeeq8+FoJ9vUY0UoOv/hxQbAIChaK3cFZO2mZ
	 Z0rYAQ3cURIF7sXsrzUjFy1tL0HcjUi2V89WnvijhTib3c6Ky/gaOviZn0+EToRHzd6Vo
	 ywmbY0oJu+DuGuWAgy+9SXCsyAMVq2mxFRWUJQpOoWILSKiUTAJNx5YNIQ8Wl2lRKSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mh8Rw5rAtLlOmhm5d3bmY/3CULOe7njGbL+pQVLJ1IU=;
	b=VOr18QTQTzau6rHSQn8MHfYJ2q8OgYRrMgxpJQ3HZrqKpSpF7r4ZVeUDIveU+PPgrZpx
	 vfAcJmpynZmsEYrxXUrKu35/qr1VJw5NNqoSZRSlpOqqVvev1HxIBtiMuckLnIaO1HOdw
	 Ha0mm7wn8ABOWgQ6NxPhvZrnFHc/w6f1onMM6xAGbvQTrYRPZUp/BxeHZVFj+4bhIuzic
	 D96L2xLmhsEdjVUEQZvdpDdY1RcXPzuixSR6MeqrXs89mzTtKqXuZy/EIgy/J/QkIJwK+
	 Hf9OWLE0p1otwk54ZW263ypMxJdrMaxCqDLjHNMIHPZUWGpKgUzhIhLdICX5Px8GjbA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207257;
	bh=mh8Rw5rAtLlOmhm5d3bmY/3CULOe7njGbL+pQVLJ1IU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fpwTq3Gg1dTds2Tx/bYRDevbTjO2QuB/byKZElImiEnRRahKMkqNOl6s+4V3Aaz5c
	 7as3esR3uFn0nxNwft2y7X+2sj3At+/Z5g/BQpLgqPKkby7HI71gKJUzbfYyXWrjF6
	 8odkWE/CmtPxCN4SVLvPOqhb4gZpkbRcsEdchbu7j3Zrkg+4coz4gtSeil00DukB4z
	 tLZzvGyj8w4HP1TIsbH2SyYasjkK/tj0qgjCi+GIULYiQoGyCyFODr3WfgC4hyUrKQ
	 a4xX7PUTbNQCQimIgCJltu8aGL6Xel7I6n73yFKxwhm34ZbVGYvO2Bg1/4baMtTpsS
	 1FOU1amxTTh3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9029240919;
	Wed,  2 Dec 2026 10:27:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E0F3C325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C68E7606F5
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id stAHbQuTdk7R for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:27:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD52E606F0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=MQrYF4Sn
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BD52E606F0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:33 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso113362415e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207251; x=1796812051;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mh8Rw5rAtLlOmhm5d3bmY/3CULOe7njGbL+pQVLJ1IU=;
 b=MQrYF4SnxmO4RaAb+w43zuohS8VpRBLuyjb5y9dnsfhSEKrwgKYBXGUlD9KlWL4pij
 vSgEg3OL45QGqZtsb44zIajUmlBNMCQmbDvmyb3rYZd/3jEeXNjph4jz/SffnpclDtdv
 eHmX8zd9SQDwO6SJAod3I6JU3Kn6G0lC1tUa0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207251; x=1796812051;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mh8Rw5rAtLlOmhm5d3bmY/3CULOe7njGbL+pQVLJ1IU=;
 b=N8IalRDPn4O6weVfKge2g0UhaEp2fATF0wE3y8X+V66mh0mIUYaWD0fQvpjVldOhvK
 W+kkjctsfZY8aZD0avky80ETJUWxdqmcYlBcgV/gcQLF0gsss2RmjkCgSX51EOukzI7H
 X5MeeF9StTGXkWy4XUlSGOzi6VrB7mPvQyk0uoJ2d0lI03n9ddBQ7Ge7a4Yqn3csUS0h
 d9Oig4Ha2PhPn1/y+oNFX08MP93mwb5/b31oYxdbaVZN1OWRwl85kNkmJYu0tNa80J08
 qr7WuqY4sUMJvkAKdjg8jIXMe+6w115QSCOoDqKsKhDq0qVY/OjBNPQI7iyFyIN3f5PJ
 RAbg==
X-Gm-Message-State: APuU4Z/e9ZUA0zZxJJ9qJAtQoSMtYXteZU/NFpvAJw+vVHEc8FsdPWz/
 xmC9QIyh7wN/jdkmMNgzXrqnvLIykmmAsGZ4qwukJ6mZxbLURp2wFPGOalBTWZL1Mpp+OevQ4g+
 6RVQR
X-Gm-Gg: AZFdTZdH8AeOUSbzrZdpfd/EACz5Mv2pc1z1Gu8QTo1Bn5HhxGXFEvvs5F1Kpco7q49
 gorVd3WmBsLv0wnqjcrhX80rIKHinY1JDxlk+sOdKcEUSH8x3xg5qi3uICT6BMvuFTcxuHZzufB
 f0EcOTKMYlXSMgEWPeVZQH9pMrslifVDhCXsfJmyHqoFAQnvO2u/k4TDUiKnGG2Ej9KAItb1bGd
 iKQ7Le9al/E/qTmGHHRCX1XfSizP6SWI7JA8edrFWo+8of5j3PfsUDvcoWQrJc/kn1QNSZyJobH
 JwL/a7PG+SICb7mAgcYzMXtXpQpRpHwpuUcyxFlMbUsIKb0Hj6eJm5lnoTszs767jaWoiMcelSE
 2DMYG9DdI3/XOSvgaKXIgNl4U57fjXE2DAQkPR4s2uvK6mZy2XMPLWkI04aAU3aL4rTpvKa9K8b
 zEIkeYQCE8x6HToG7PdHXSoC8hAQuZx3QFDwYqgUC+pe1h/Y/tzRu52zXURX0E9Z4OsaOhVv+7H
 cHnh9hYahZYTTQNyaVVviG6iObxnxaUbltqXKpznuqGcANnA91ry78tPMxOi2XFriPAiJA4xIFi
 kcCrlGMcTkzv94125wpbMsN73n6QI32Ijaxo7CRHDSni4ZmyhH1M4MKRPns32UTEiJCiMV0Whlb
 /h+EfOBcsQ+I6UCsS6ZGoJSEoqxIcTRV3to+66vakoA==
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bb88804c5fmr983697345e9.11.1796207251284; 
 Wed, 02 Dec 2026 02:27:31 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:30 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 04/26] clk: implement CLK_OPS_PARENT_ENABLE and
 CLK_SET_RATE_UNGATE
Date: Wed,  2 Dec 2026 11:26:15 +0100
Message-ID: <20261202102716.572884-5-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

In Linux, CLK_OPS_PARENT_ENABLE marks the clocks whose parents must be
running while they are reparented or their rate is changed, such as the
i.MX8M composite clocks, and CLK_SET_RATE_UNGATE the clocks which must
be enabled while their rate is changed.

Support both flags in clk_set_rate() and clk_set_parent(), reading them
from the private clock like the other CCF flags.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v2)

Changes in v2:
- Rebase on top of the parent enabling now done by clk_set_parent()
- Read the flags from the private clock
- Add CLK_SET_RATE_UNGATE support
- Treat an error pointer returned by clk_get_parent() as no parent
- Reword subject and commit message

 drivers/clk/clk-uclass.c | 49 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index c503f6733907..4f7830a5c9c8 100644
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
@@ -625,13 +627,42 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
 	/* Clean up cached rates for us and all child clocks */
 	clk_clean_rate_cache(clkp);
 
-	return ops->set_rate(clk, rate);
+	if (clkp->flags & CLK_SET_RATE_UNGATE) {
+		ret = clk_enable(clk);
+		if (ret)
+			return ret;
+	}
+
+	if (clkp->flags & CLK_OPS_PARENT_ENABLE) {
+		pclk = clk_get_parent(clk);
+		if (IS_ERR(pclk))
+			pclk = NULL;
+
+		if (pclk) {
+			ret = clk_enable(pclk);
+			if (ret)
+				goto out;
+		}
+	}
+
+	ret = ops->set_rate(clk, rate);
+
+	if (pclk)
+		clk_disable(pclk);
+
+out:
+	if (clkp->flags & CLK_SET_RATE_UNGATE)
+		clk_disable(clk);
+
+	return ret;
 }
 
 int clk_set_parent(struct clk *clk, struct clk *parent)
 {
 	const struct clk_ops *ops;
 	struct clk *old_parent = NULL;
+	struct clk *clkp;
+	bool parents_enable;
 	int ret;
 
 	debug("%s(clk=%p, parent=%p)\n", __func__, clk, parent);
@@ -642,6 +673,9 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (!ops->set_parent)
 		return -ENOSYS;
 
+	clk_get_priv(clk, &clkp);
+	parents_enable = clkp->flags & CLK_OPS_PARENT_ENABLE;
+
 	if (CONFIG_IS_ENABLED(CLK_CCF)) {
 		old_parent = clk_get_parent(clk);
 		if (IS_ERR(old_parent))
@@ -656,10 +690,23 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 		}
 	}
 
+	/* Both the old and the new parent must be running while switching */
+	if (parents_enable) {
+		if (old_parent)
+			clk_enable(old_parent);
+		clk_enable(parent);
+	}
+
 	ret = ops->set_parent(clk, parent);
 	if (!ret && CONFIG_IS_ENABLED(CLK_CCF))
 		ret = device_reparent(clk->dev, parent->dev);
 
+	if (parents_enable) {
+		clk_disable(parent);
+		if (old_parent)
+			clk_disable(old_parent);
+	}
+
 	if (ret) {
 		if (clk->enable_count)
 			clk_disable(parent);
-- 
2.43.0

