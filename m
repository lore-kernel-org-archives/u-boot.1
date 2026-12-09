Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC52606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GQUfFgA/;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q96wIgw3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 25D9B820BD;
	Wed,  9 Dec 2026 20:23:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V4UH1kYEqZ45; Wed,  9 Dec 2026 20:23:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E12E0826FF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847822;
	b=ULk3OIJ5HMjFf16lzAYRgd6w/lBcsMruCq3V8WAAEmFQwiXppg6wgbsB/5JnWKIxZnIv
	 Ld4cBcu1mcr7NrN3m1hpg/eZIh9JgV4cSTCuMsN69hWy+cAMtN4AZMeCfeezDwAjv2yAR
	 qscnGBePQq37ZBl1zp6e1+/Ag9VsIz01qr6YjDX0IAi1hXMti74PHduTTfcv9An1X3CnI
	 2B4Pq5lbh4yOcEImhpvZjPpZAZ6GTTdY0sQBB5vEchx/nDWeOhgxVIabBAqpTLxZ//Kh0
	 9p2uCwYPy0rthI1RUUqnr8DM7m2832hOBYaZptJMQX/7qRgbCNPguE01biXSwfzUTpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847822;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=wxHHP69/qFfrW8TimHdTb0M6fq+FAGsfhPIuJhT9wfc=;
	b=mv+zzgm3x2PM048qt14KxvhB0sZT3DYqBIU/QEL1y+l4KxETHTtq6+bHwY2H4y89yB+K
	 Vo3XYnwl7uY+WYKYXb4bcAGTL+W5af9SjeNGezIiwMfZVU69ppiBl7HD0R69nd1vwRTup
	 qw12K1lYTpr+gD6oCvooJe2CMqJLXD+0mrlXhw+16Wgz0ho0RzQ5huIuiVtanPV/IgGZ7
	 EJx5HeqsQOOBLIdnLkmBZ9rORobpmd9iPMyNXxKXyYL6tmXoYm6+Wjc99C6PxnJq9NMph
	 RQVBQQRh5Dn4bZg5YELGeqj52WXIAm9SmZR3PKmXNJ8xJ+rSCRKKkILpOQyYj8x3Ppw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847822;
	bh=wxHHP69/qFfrW8TimHdTb0M6fq+FAGsfhPIuJhT9wfc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GQUfFgA/vdzVSpGSq70OGKANMbzuFMJeUk3xJW0krF45P+0GUKWEFJI6aa7qrUngH
	 D+uTDkj6KH+fLnFinggbMm7bVSSkjQ3AzefnBHWyLgroXR8Mz2qmVJaf0bHFg8DDQd
	 5XXJFtikUWN3tvKWbE7ds9Iit8EMhrs7Oo5xmODfNmgxMAk43RsE0b3df0riE3W274
	 j5+PWHPQKtzipr1LPYGrhSq7yR8/CCvwfgKoRXDu6JqEIVp1SFG5clbpXtAil7uZHG
	 VXUrpmcO37xxdWUO+QXsvT2Ba7UWGaaMsJZ9BaubUkuPKQ2bS6lx9af7+G5OqAu+ie
	 vTLXUXnhmAEfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E12E0826FF;
	Wed,  9 Dec 2026 20:23:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E5DC1BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7B74140112
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hV-p48qV3KdV for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 164B7400F3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=q96wIgw3
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 164B7400F3
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:35 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so937348f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847814; x=1797452614;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wxHHP69/qFfrW8TimHdTb0M6fq+FAGsfhPIuJhT9wfc=;
 b=q96wIgw3XAAG4uIEK8ZGi52Gpx9V+evNoBFezDy/Gxs/Ed0QdjWHRkBOaAt/llzszO
 X5sKzbTMlCdv/lqexHJGP5JCGWSpZicZXG/r68mYJOfLywmEhX+dWzWaBo9zekJSZ6Ma
 7c48OMXlac2sBxlY0KkfvT7pHvPPWAoEtdwv/FrZX8OsPR9f28VNqImCahVuTn8FwDx9
 CworpDE02UmpSCrYuE38guVbQiLPFOlKmBxcn1zojLvObNyxqDWUooqIwDQ8VAuFRE9r
 pSPahOLoOxS0t7NbgXkkHWBjZwnyvCbE56A7iRklIcKeODROFaBjto01HCAofQlo22iC
 Q2bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847814; x=1797452614;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wxHHP69/qFfrW8TimHdTb0M6fq+FAGsfhPIuJhT9wfc=;
 b=BiOFfF2VNEyJWEHfvgdfX0xnWf7d+7ZlSwP+N6p1tOi2Qt8Wa80dESBiSxuYX9C7BI
 LMdEaT2mhVyaIiRVTEgsOfc5OZHpxAM/VVbDWOCZzUmZPBOJkhaasED2vWn8xkWgiorr
 sF8MwvW/6UmiXDeFNkdnCkV39nVcuoJl/rBM+97zBoiUNlMsziqXQx6L0Sh3T82sO8qm
 uLLssr7iX1iH6rbCk/HeeRR+5qNEI/Q+iEReHawl+NmDCmr9iKeModjE/4tbGSsbLVrZ
 ggF1HYK0ckm966XDJ/9f20f7sGGov4Bu+J6Xv9HQSGZMOwoGYf29BFsFqM41B+MQwvlp
 hd8g==
X-Forwarded-Encrypted: i=1;
 AL+hErFtKs0Iw8kQV48RjruhTYLlTqwrt4uGZzAsOJp9gtLlrEZIrgr72ln0FeWapvvwQr4OpqXchUo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uET9Y7o4EKIG8FzbEXw6pPDmclOROSDCHTxJPtF1hZrrOdtu3wR
 shTPBSm/4l8qpQeBeDlzwxMfB7iA0TXGApMejBVQbUdjnpOqcpUczvPByaHuGgdX0yE=
X-Gm-Gg: AZFdTZeW7BoFGxY24dsOvJ10FVlNFJ1SSOkiOiPKb3f79k3IskO7S8wEL6iHGatnN/i
 iZ09qGCeeVQBWzWoDaznSzqcaA9lrH50aLr8KF+ZTovPuji+FzG92NlN+aHWo8xahqSYekb/YCO
 KYfzSjpOi705cBulnkxuSHHFh3V+zqsG4Afp0kV0tXrDG3vzZU8jDRafEZSf1g5LRBHa9/y91q4
 Z+QHXFO7ZwyZI4Ss7fy5BcXIr6k3As3iq2lp2l0OW65TjY6Lxvm3y2VznLFK+KKtCUB+T9+VoLv
 VgfsgY9OKpJsKtguRtZf63Lq9icLxLdGiQ/dih+4j2h1BRR1UfYZONSPX4PJ6GaK6GR5y7BZxnX
 CSWotCd7+dXMyGdVrs6eVoCaG51HtIlXmBjcR1VLJsDgvpM+cJq22wqqE2S/Pc9r7RWeeCn3F3v
 ChPM8xkd5Q4wIkaij4/QiT8glDUufKnD7Vi7wOZMZkORzYn1A1y8uRKj3paiJLfFDWObGHpxfr8
 m4foBKPM760Nmy2NVCLS6D3zXilz1OQuV1TcI36WFkG0vTRjjMefRzKeNxDSjjS4x2RFow31Nhv
 GJVRMh4Jxwttadl3fVoVNP7fWsCsvIgZAS+gvSM+4T2NJt7EoTodIHJf
X-Received: by 2002:a05:6000:2997:10b0:48e:7508:bc12 with SMTP id
 ffacd0b85a97d-4e045b74daamr5646303f8f.10.1796847813657; 
 Wed, 09 Dec 2026 12:23:33 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:32 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:16 +0000
Subject: [PATCH v3 08/11] clk: split clk-uclass.c into clk-common.c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-8-ed8c4cf6fe1f@linaro.org>
References: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
In-Reply-To: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
To: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, u-boot-amlogic@groups.io, 
 u-boot-qcom@groups.io
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=13391;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=xI6Pio8Z4Scu7wq1qrRjTw8UREhcUYMgrUn2PyL3nrk=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi4/lr5ifjn9nkTr4gNrtdNB72aKzjjnnWIT
 eBGz/ly87CJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4uBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLZhlQ/9GFr3txMzI5BZ9uQMscI97ZuJLKxP0FQ
 xCelNL/GqVwR6Uskuwx+I0QsxL8jaHpkIggafYGw0x/h1UvIzYHNRBGdDTINlsoI+qnA7qoABFz
 jMA/lfrThBSn9SvxwydWJ/nf6qaVwjS3Q/nMvtXBDt6nkL/qKBYMj4Z+xpPX15DFokSkJYZjTnM
 Z4NdYgbPP2Xss60lkphSy8Y0fYb7lM9/VlQwQqttWM5uBDPBbY6pUE689n2lVn2KLFEcowLJ1c8
 z56PA5KYGzRz0X4TRFDdENEj9vZMKeU8jziminGSvMwU3/F4Ksylggg7wMNnBdeLAix3rw04+Kk
 I0Mg5Qa6+397/Dmx2Og7ENTBP0i2krme4f7CFDXvbPAgci8cDk4pF1k8GbVAykB17HoDzhKCMbs
 lzt5wLPLIjR8u3gVY09Otv/haX+YfMrXnBrGU1epN9dgw5lyrvBuWI3ZKkWSFRmrXFcv2AuE6bX
 W5pns9J3jTH6fX9xjc++WBK5GvEWKiqhC3LmxZkXua7sSadrEh6dCatNOJPaM9gIyq1emLiQ8UY
 wbfeK4WCNFY9x4/JenhUAnChvDrMrnDkAnISM5tsqh7P0G/Xn8pOCFtgcSK5sLQUaZ5LrCowBWf
 Q5mQot+Qf71fOqbnKeJpD/g69KtSbL3mTfE8Kg8BqOVeiC1BdXXs=
X-Developer-Key: i=casey.connolly@linaro.org; a=openpgp;
 fpr=83B24DA7FE145076BC38BB250CD904EB673A7C47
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

clk-uclass.c contains all of the UCLASS_CLK specific code but it also
contains common clk functionality which is generic between UCLASS_CLK
and CCF.

Split this functionality out so that we can reuse it with CCF and avoid
building clk-uclass.c entirely. This is a pure code move, the only
changes are that clk_get_by_index_tail(), clk_set_default_parents() and
clk_set_default_rates() are used by the moved code so they are made
non-static and declared in a new clk-common.h.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 drivers/clk/Makefile     |   1 +
 drivers/clk/clk-common.c | 195 +++++++++++++++++++++++++++++++++++++++++++++++
 drivers/clk/clk-common.h |  23 ++++++
 drivers/clk/clk-uclass.c | 183 +++-----------------------------------------
 4 files changed, 229 insertions(+), 173 deletions(-)

diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 072b36cf9f95..2cdbaf25e3aa 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -4,8 +4,9 @@
 # Wolfgang Denk, DENX Software Engineering, wd@denx.de.
 #
 
 obj-$(CONFIG_$(PHASE_)CLK) += clk-uclass.o
+obj-$(CONFIG_$(PHASE_)CLK) += clk-common.o
 obj-$(CONFIG_$(PHASE_)CLK_GPIO) += clk-gpio.o
 obj-$(CONFIG_$(PHASE_)CLK_STUB) += clk-stub.o
 
 # U-Boot/IMX "micro" CCF port
diff --git a/drivers/clk/clk-common.c b/drivers/clk/clk-common.c
new file mode 100644
index 000000000000..fe0003ed10d4
--- /dev/null
+++ b/drivers/clk/clk-common.c
@@ -0,0 +1,195 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2015 Google, Inc
+ * Written by Simon Glass <sjg@chromium.org>
+ * Copyright (c) 2016, NVIDIA CORPORATION.
+ * Copyright (c) 2018, Theobroma Systems Design und Consulting GmbH
+ *
+ * Common clock support code, independent of the clock provider implementation
+ */
+
+#include <clk.h>
+#include <clk-uclass.h>
+#include <dm.h>
+#include <dt-structs.h>
+#include <log.h>
+#include <malloc.h>
+#include <asm/global_data.h>
+#include <dm/device_compat.h>
+#include <dm/device-internal.h>
+#include <dm/devres.h>
+#include <dm/read.h>
+#include <linux/bug.h>
+#include <linux/clk-provider.h>
+#include <linux/err.h>
+
+#include "clk-common.h"
+
+#if CONFIG_IS_ENABLED(OF_REAL)
+int clk_get_by_index(struct udevice *dev, int index, struct clk *clk)
+{
+	return clk_get_by_index_nodev(dev_ofnode(dev), index, clk);
+}
+
+int clk_get_by_index_nodev(ofnode node, int index, struct clk *clk)
+{
+	struct ofnode_phandle_args args;
+	int ret;
+
+	ret = ofnode_parse_phandle_with_args(node, "clocks", "#clock-cells", 0,
+					     index, &args);
+
+	return clk_get_by_index_tail(ret, node, &args, "clocks",
+				     index, clk);
+}
+
+int clk_get_bulk(struct udevice *dev, struct clk_bulk *bulk)
+{
+	int i, ret, err, count;
+
+	bulk->count = 0;
+
+	count = dev_count_phandle_with_args(dev, "clocks", "#clock-cells", 0);
+	if (count < 1)
+		return count;
+
+	bulk->clks = devm_kcalloc(dev, count, sizeof(struct clk), GFP_KERNEL);
+	if (!bulk->clks)
+		return -ENOMEM;
+
+	for (i = 0; i < count; i++) {
+		ret = clk_get_by_index(dev, i, &bulk->clks[i]);
+		if (ret < 0)
+			goto bulk_get_err;
+
+		++bulk->count;
+	}
+
+	return 0;
+
+bulk_get_err:
+	err = clk_release_all(bulk->clks, bulk->count);
+	if (err)
+		debug("%s: could not release all clocks for %s\n",
+		      __func__, dev_read_name(dev));
+
+	return ret;
+}
+
+int clk_get_by_name(struct udevice *dev, const char *name, struct clk *clk)
+{
+	return clk_get_by_name_nodev(dev_ofnode(dev), name, clk);
+}
+#endif /* OF_REAL */
+
+int clk_get_by_name_nodev(ofnode node, const char *name, struct clk *clk)
+{
+	int index = 0;
+
+	debug("%s(node=%s, name=%s, clk=%p)\n", __func__,
+		ofnode_get_name(node), name, clk);
+	clk->dev = NULL;
+
+	if (name) {
+		index = ofnode_stringlist_search(node, "clock-names", name);
+		if (index < 0) {
+			debug("fdt_stringlist_search() failed: %d\n", index);
+			return index;
+		}
+	}
+
+	return clk_get_by_index_nodev(node, index, clk);
+}
+
+int clk_release_all(struct clk *clk, unsigned int count)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < count; i++) {
+		debug("%s(clk[%u]=%p)\n", __func__, i, &clk[i]);
+
+		/* check if clock has been previously requested */
+		if (!clk[i].dev)
+			continue;
+
+		ret = clk_disable(&clk[i]);
+		if (ret && ret != -ENOSYS)
+			return ret;
+	}
+
+	return 0;
+}
+
+#if CONFIG_IS_ENABLED(OF_REAL)
+int clk_set_defaults(struct udevice *dev, enum clk_defaults_stage stage)
+{
+	int ret;
+
+	if (!dev_has_ofnode(dev))
+		return 0;
+
+	/*
+	 * To avoid setting defaults twice, don't set them before relocation.
+	 * However, still set them for SPL. And still set them if explicitly
+	 * asked.
+	 */
+	if (!(IS_ENABLED(CONFIG_XPL_BUILD) || (gd->flags & GD_FLG_RELOC)))
+		if (stage != CLK_DEFAULTS_POST_FORCE)
+			return 0;
+
+	debug("%s(%s)\n", __func__, dev_read_name(dev));
+
+	ret = clk_set_default_parents(dev, stage);
+	if (ret)
+		return ret;
+
+	ret = clk_set_default_rates(dev, stage);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+#endif /* OF_REAL */
+
+struct clk *devm_clk_get(struct udevice *dev, const char *id)
+{
+	int rc;
+	struct clk *clk;
+
+	clk = devm_kzalloc(dev, sizeof(*clk), GFP_KERNEL);
+	if (unlikely(!clk))
+		return ERR_PTR(-ENOMEM);
+
+	rc = clk_get_by_name(dev, id, clk);
+	if (rc)
+		return ERR_PTR(rc);
+
+	return clk;
+}
+
+int clk_enable_bulk(struct clk_bulk *bulk)
+{
+	int i, ret;
+
+	for (i = 0; i < bulk->count; i++) {
+		ret = clk_enable(&bulk->clks[i]);
+		if (ret < 0 && ret != -ENOSYS)
+			return ret;
+	}
+
+	return 0;
+}
+
+int clk_disable_bulk(struct clk_bulk *bulk)
+{
+	int i, ret;
+
+	for (i = 0; i < bulk->count; i++) {
+		ret = clk_disable(&bulk->clks[i]);
+		if (ret < 0 && ret != -ENOSYS)
+			return ret;
+	}
+
+	return 0;
+}
diff --git a/drivers/clk/clk-common.h b/drivers/clk/clk-common.h
new file mode 100644
index 000000000000..24d3112a2152
--- /dev/null
+++ b/drivers/clk/clk-common.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Declarations shared between clk-uclass.c and clk-common.c
+ */
+
+#ifndef __CLK_COMMON_H__
+#define __CLK_COMMON_H__
+
+#include <clk.h>
+#include <dm/ofnode.h>
+
+int clk_get_by_index_tail(int ret, ofnode node,
+			  struct ofnode_phandle_args *args,
+			  const char *list_name, int index,
+			  struct clk *clk);
+
+int clk_set_default_parents(struct udevice *dev,
+			    enum clk_defaults_stage stage);
+
+int clk_set_default_rates(struct udevice *dev,
+			  enum clk_defaults_stage stage);
+
+#endif /* __CLK_COMMON_H__ */
diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 56430862c8c7..41b7562e731c 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -23,8 +23,10 @@
 #include <linux/bug.h>
 #include <linux/clk-provider.h>
 #include <linux/err.h>
 
+#include "clk-common.h"
+
 static inline const struct clk_ops_uboot *clk_dev_ops(struct udevice *dev)
 {
 	return (const struct clk_ops_uboot *)dev->driver->ops;
 }
@@ -74,12 +76,12 @@ static int clk_of_xlate_default(struct clk *clk,
 
 	return 0;
 }
 
-static int clk_get_by_index_tail(int ret, ofnode node,
-				 struct ofnode_phandle_args *args,
-				 const char *list_name, int index,
-				 struct clk *clk)
+int clk_get_by_index_tail(int ret, ofnode node,
+			  struct ofnode_phandle_args *args,
+			  const char *list_name, int index,
+			  struct clk *clk)
 {
 	struct udevice *dev_clk;
 	const struct clk_ops_uboot *ops;
 
@@ -139,58 +141,8 @@ static int clk_get_by_indexed_prop(struct udevice *dev, const char *prop_name,
 	return clk_get_by_index_tail(ret, dev_ofnode(dev), &args, "clocks",
 				     index, clk);
 }
 
-int clk_get_by_index(struct udevice *dev, int index, struct clk *clk)
-{
-	return clk_get_by_index_nodev(dev_ofnode(dev), index, clk);
-}
-
-int clk_get_by_index_nodev(ofnode node, int index, struct clk *clk)
-{
-	struct ofnode_phandle_args args;
-	int ret;
-
-	ret = ofnode_parse_phandle_with_args(node, "clocks", "#clock-cells", 0,
-					     index, &args);
-
-	return clk_get_by_index_tail(ret, node, &args, "clocks",
-				     index, clk);
-}
-
-int clk_get_bulk(struct udevice *dev, struct clk_bulk *bulk)
-{
-	int i, ret, err, count;
-
-	bulk->count = 0;
-
-	count = dev_count_phandle_with_args(dev, "clocks", "#clock-cells", 0);
-	if (count < 1)
-		return count;
-
-	bulk->clks = devm_kcalloc(dev, count, sizeof(struct clk), GFP_KERNEL);
-	if (!bulk->clks)
-		return -ENOMEM;
-
-	for (i = 0; i < count; i++) {
-		ret = clk_get_by_index(dev, i, &bulk->clks[i]);
-		if (ret < 0)
-			goto bulk_get_err;
-
-		++bulk->count;
-	}
-
-	return 0;
-
-bulk_get_err:
-	err = clk_release_all(bulk->clks, bulk->count);
-	if (err)
-		debug("%s: could not release all clocks for %s\n",
-		      __func__, dev_read_name(dev));
-
-	return ret;
-}
-
 static struct clk *clk_set_default_get_by_id(struct clk *clk)
 {
 	struct clk *c = clk;
 
@@ -206,10 +158,10 @@ static struct clk *clk_set_default_get_by_id(struct clk *clk)
 
 	return c;
 }
 
-static int clk_set_default_parents(struct udevice *dev,
-				   enum clk_defaults_stage stage)
+int clk_set_default_parents(struct udevice *dev,
+			    enum clk_defaults_stage stage)
 {
 	struct clk clk, parent_clk, *c, *p;
 	int index;
 	int num_parents;
@@ -289,10 +241,10 @@ static int clk_set_default_parents(struct udevice *dev,
 
 	return 0;
 }
 
-static int clk_set_default_rates(struct udevice *dev,
-				 enum clk_defaults_stage stage)
+int clk_set_default_rates(struct udevice *dev,
+			  enum clk_defaults_stage stage)
 {
 	struct clk clk, *c;
 	int index;
 	int num_rates;
@@ -379,63 +331,10 @@ static int clk_set_default_rates(struct udevice *dev,
 fail:
 	free(rates);
 	return ret;
 }
-
-int clk_set_defaults(struct udevice *dev, enum clk_defaults_stage stage)
-{
-	int ret;
-
-	if (!dev_has_ofnode(dev))
-		return 0;
-
-	/*
-	 * To avoid setting defaults twice, don't set them before relocation.
-	 * However, still set them for SPL. And still set them if explicitly
-	 * asked.
-	 */
-	if (!(IS_ENABLED(CONFIG_XPL_BUILD) || (gd->flags & GD_FLG_RELOC)))
-		if (stage != CLK_DEFAULTS_POST_FORCE)
-			return 0;
-
-	debug("%s(%s)\n", __func__, dev_read_name(dev));
-
-	ret = clk_set_default_parents(dev, stage);
-	if (ret)
-		return ret;
-
-	ret = clk_set_default_rates(dev, stage);
-	if (ret < 0)
-		return ret;
-
-	return 0;
-}
-
-int clk_get_by_name(struct udevice *dev, const char *name, struct clk *clk)
-{
-	return clk_get_by_name_nodev(dev_ofnode(dev), name, clk);
-}
 #endif /* OF_REAL */
 
-int clk_get_by_name_nodev(ofnode node, const char *name, struct clk *clk)
-{
-	int index = 0;
-
-	debug("%s(node=%s, name=%s, clk=%p)\n", __func__,
-		ofnode_get_name(node), name, clk);
-	clk->dev = NULL;
-
-	if (name) {
-		index = ofnode_stringlist_search(node, "clock-names", name);
-		if (index < 0) {
-			debug("fdt_stringlist_search() failed: %d\n", index);
-			return index;
-		}
-	}
-
-	return clk_get_by_index_nodev(node, index, clk);
-}
-
 const char *
 clk_resolve_parent_clk(struct udevice *dev, const char *name)
 {
 	struct udevice *parent;
@@ -452,28 +351,8 @@ clk_resolve_parent_clk(struct udevice *dev, const char *name)
 
 	return clk.dev->name;
 }
 
-int clk_release_all(struct clk *clk, unsigned int count)
-{
-	unsigned int i;
-	int ret;
-
-	for (i = 0; i < count; i++) {
-		debug("%s(clk[%u]=%p)\n", __func__, i, &clk[i]);
-
-		/* check if clock has been previously requested */
-		if (!clk[i].dev)
-			continue;
-
-		ret = clk_disable(&clk[i]);
-		if (ret && ret != -ENOSYS)
-			return ret;
-	}
-
-	return 0;
-}
-
 int clk_request(struct udevice *dev, struct clk *clk)
 {
 	const struct clk_ops_uboot *ops;
 
@@ -713,21 +592,8 @@ int clk_enable(struct clk *clk)
 
 	return 0;
 }
 
-int clk_enable_bulk(struct clk_bulk *bulk)
-{
-	int i, ret;
-
-	for (i = 0; i < bulk->count; i++) {
-		ret = clk_enable(&bulk->clks[i]);
-		if (ret < 0 && ret != -ENOSYS)
-			return ret;
-	}
-
-	return 0;
-}
-
 int clk_disable(struct clk *clk)
 {
 	const struct clk_ops_uboot *ops;
 	struct clk *clkp = NULL;
@@ -778,21 +644,8 @@ int clk_disable(struct clk *clk)
 
 	return 0;
 }
 
-int clk_disable_bulk(struct clk_bulk *bulk)
-{
-	int i, ret;
-
-	for (i = 0; i < bulk->count; i++) {
-		ret = clk_disable(&bulk->clks[i]);
-		if (ret < 0 && ret != -ENOSYS)
-			return ret;
-	}
-
-	return 0;
-}
-
 int clk_get_by_id(ulong id, struct clk **clkp)
 {
 	struct udevice *dev;
 	struct uclass *uc;
@@ -830,24 +683,8 @@ bool clk_is_match(const struct clk *p, const struct clk *q)
 
 	return false;
 }
 
-struct clk *devm_clk_get(struct udevice *dev, const char *id)
-{
-	int rc;
-	struct clk *clk;
-
-	clk = devm_kzalloc(dev, sizeof(*clk), GFP_KERNEL);
-	if (unlikely(!clk))
-		return ERR_PTR(-ENOMEM);
-
-	rc = clk_get_by_name(dev, id, clk);
-	if (rc)
-		return ERR_PTR(rc);
-
-	return clk;
-}
-
 int clk_uclass_post_probe(struct udevice *dev)
 {
 	/*
 	 * when a clock provider is probed. Call clk_set_defaults()

-- 
2.56.1

