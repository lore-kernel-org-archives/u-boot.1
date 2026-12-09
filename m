Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BAB606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bLrUTlQh;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xmtNRHVp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4561382549;
	Wed,  9 Dec 2026 20:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Af1X4mbDclvU; Wed,  9 Dec 2026 20:23:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C9D1282A17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847830;
	b=UHZd9TMgCEVCklSPgGsfGvvoBYCImpKfSiBgGBbdWQV5BpSsxzr226pvwRBXA7f1snhi
	 YXFhGEerQeVt7N7jYNWuAVZHFS2KnowV65rRhWwP5IwCwrQEkRqOlSWKqrlCsJA5Pxe22
	 /Ef8Tk4++3JaEmVMpSGbWY6BQ+bsGFgNQQEqbVLTNgN8+f3BSZ5I9dU7kCu/irXPCsjyI
	 tN3uTSzA1bN3SVfzNgGmdfyPPG3H8l9JbKaoKp/H8gVBi+J16PJfuuuZaFuPoHl/RC5fS
	 xJT75m3VNAVipLdrHcACKiOV0X4LE02qr25ohz3mlMA05qUgNT+aUjPieszwomEaDpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847830;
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
	bh=K65zdFsSFVsimgTjMwbeKsTgFpkMclkEDDvbGF76hAU=;
	b=JrSKbNzmamwrZIDlQDUV/+2Po2ecjwoOFJR99FnyIiySziFwVlBj4dZpApwnTcG3OJ6G
	 qgH9009qgGxjMthw2PDikpKkmWVMPArohp4d6RVHJpyiUqeLVE3nADjBXMhylrI4Uu9nS
	 bQvonu0Oh39X0B2WP/12S+Tc6i1VFzVrlHGA1Z7Zll0XbRlnaClvdd6G7KoaLSOG5bmVh
	 JvZRSvWOWfvpN+iro7Qd4aqHnWY1JNG+7s2VtNa9YGpWHuerBpUCNklMYw6HFa1xMhHrH
	 QJvkzbxj7jQjpraWqFyZ5K2Rs4jnThcRggslC7tU080bpGKRIpMKRnrNI/Vat/Ys2Bg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847829;
	bh=K65zdFsSFVsimgTjMwbeKsTgFpkMclkEDDvbGF76hAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bLrUTlQh8FFufWcNnAb9sE7iy3bI8awaJUoq/JMWoh0aEwOhpkmmiphjsQmRZWJAj
	 pe8tYKOmA656umRj+vEod0uhMkXNZCgIDceW2poqaEux6a9xgoPpTpIDYASJNOc3H/
	 7gCHa8CNaSE+mcbEL9xwtZMUQ8VfY584gSAG6M4ZbdQNVqFf1waYSngpEIVSljToK7
	 spdJXWbmTwndruqjcc6CCMszD2vQElaM+VRunnAy6Zo+R0g/LDKFoZ4hAojnTceUXx
	 v4ulZ1hsyJSlFzArX8qGn/jHlzgBKWl276nH9IB4FumvyCdFLSDJywhH2pTadVGn77
	 UfwK815p6jkxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9D1282A17;
	Wed,  9 Dec 2026 20:23:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 279D925E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1924440112
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 17DBVnvZmHit for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 73771400F3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=xmtNRHVp
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 73771400F3
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:39 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso986906f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847817; x=1797452617;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K65zdFsSFVsimgTjMwbeKsTgFpkMclkEDDvbGF76hAU=;
 b=xmtNRHVp3XJzEHv7hxA+Rpi4dyKfxvu6S82o3MOXsObgQCK4GyEQ5hXVp7Jzmy5k4R
 5MoURlqsN4WvZcQVuPYXh/tfuf/OmyylYvG4sAljvqwKHdJYGN7nXTd6WbpjKEMv8Q70
 u/42BTzjUMHf9U3yP6+qvZo1yKv7lLVGBxlg0YbBMuOd62j1MCkO1yq0LouTayPKFyrn
 5K4faLes0ZFl3CsvTDCVfDlsXlos8a4jEpgiLut0OdKGBPsJK+h/5Y96CAWIyLrw85/q
 Qfw8bA/OltoGBCg3UqklBw+X3Hfsj0aaHLPNiZXtotdLMslqUEoZigOxV+MRAImph2OA
 r9xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847817; x=1797452617;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K65zdFsSFVsimgTjMwbeKsTgFpkMclkEDDvbGF76hAU=;
 b=rCj9BAYCfB7SZIDOUpwpSoAbHhWAAcP5H4wSK6bqQq8OzZhUERtffIM7LtVJBRDo/y
 PI2n/9R755Zf2BRTAxShmd4ux1f/tzc4Bgkj1bfK2j4RVEEhr6IZxK1nvIQI9HJeDQPp
 PCFaRHYrQ5dOWzX66UEz9hcmfabwd8FwXQtCmeRmCq1u/Kly+utBuL1LZ3AlLdOVMgkG
 0cmIC1PXNs0i0FjZrObKqZ3K9gt6VAMu9k/9sDTiXxMyZ/co1+TtwAEKOafzlzxmGSy2
 V6H1WhHgBsOw7p4UibB1IIjv3XW5kyXxKlrI4l8FzdLfdaIWZZWww9B2ijfwtDIo8ReS
 KqXA==
X-Forwarded-Encrypted: i=1;
 AL+hErHt9jhaEk3jJGCQQaTFLYU6GoSUo0xw8qcPQCTAYY6NV9z8MkXH9r+uCxraGZbfWI/wFHVcE8A=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE4m1KbXPkexcfiZ5G6BfDcCLbVFPEZiwauFlRYJ0gDbFj7Noyv
 ReUDgRlN6sM/tvUwy3SIMxBScAXGKo1zcVi7OWL1PJZOBjgVbE6F3FqIEQK3p5/ycrk=
X-Gm-Gg: AZFdTZeNCTkgVq51L6FXknOn09gjEODds5sAeFOf4+yi2GVK0GsYYBBKP8QLG3cHFUH
 0fnYEzSilQTSeTvKBnincW4KxxOcrPw7EK5VNu5d7z+zIFUBDcP1Z0cdh07vJQt3hrKpzivrxGn
 i/B0gNrgUF2X6aYCtm9EDr3tJMHeDyF3tmZ7blXVFY5BbWeCslDwZfp4teeFnYt7NNWz9ERadr0
 5vvSvAkO9Ic0wi9cawid8+bWE3aEQPTRbmXgU9OVD9VpCLbsZ1QHS9r14XjKwEqP/MpFyfEsz0N
 QzVizhcL9asgxGo+nTZA/QMkGbyFCa1FSHAu6gXg6H+4WNQRSPMaxZN1Lqj/h1ZBFaURRtOucDv
 BE6qoKKfLvl5qyFvt7kpCbPQa1ibAV+q/eLRkJBQbeRdH//6oYTX95lq1Acl8GNkS9ILzCEwcAr
 wfMgYuEIeh0JWRF2uqN48Qm/p1/fQDZlXozin/0KfGIS2PViy2xE3wrhEWlm1rVTN+kEweLoH/B
 fomScsr0d6QCbVewuckVqOUrzrHbzJh3Y5yMEb1gPrUWyePMA6g6RQUdyIqQKn/VH73k2jyhnlT
 cQ1ZyMiI68lBQCt62m3+H8TAkxuS5raaSH2+6zcF5ixw/o5Jfdj41q/+Fe4KT86fyVwu7T8Wo+l
 jhA==
X-Received: by 2002:a05:6000:1aca:b0:4e1:afc5:f77 with SMTP id
 ffacd0b85a97d-4e1afc50fa6mr1224933f8f.8.1796847817330; 
 Wed, 09 Dec 2026 12:23:37 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:36 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:18 +0000
Subject: [PATCH v3 10/11] clk: move the uCCF provider header to
 clk-provider-uccf.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-10-ed8c4cf6fe1f@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=19651;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=f+0xJQmPzP+XaPJt38hInOnP9S5fKfz/KWggTXf+V38=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi439ldQJ5ufvWpEKmZj/GyVmoRJZfeDnasJ
 v1ht9Qbxz6JAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4uBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLbeJw//azlTz8hzrCIgPzN4yzNVftirMEMHv6U
 vhuhSXuhXZvRvZ/HYr01ifJuiWHA/RAspEOP6mg9A3LrTGRUH6zGjA1H3x41Pt/PgIVpUoJEmW3
 8uZOcIB5jfzlPlmuAsTr/r5tPy/mw8rrvhr1SbUKhPLfUGwK10/f6g64E4RmhVCaV+UzyKJ+s0R
 macrKuWKGTtAqg9gV3lxeajHe/xO66oRfRaNTdKHvSmDZ08EhJ6AQYyQeN07dZuCc43jh+6Zs8i
 kJgvFvohIfiQFJ/UJd0XWzhbv58zpaeJxFY4lahB5CQDlPPYHTrGhDHgxxhF/l/bA2GkjTGPdeO
 /pqbUgv2WY8v1WwXUh2kGNVUU8T/9tqHmXXDQcympx6YTHYxWOXzyTDgQHQv72w6pjtckszeiL2
 bx7O/UWEtJ4CBeYfr9JWLKl2ChJfIuXHwLB2C+6AzTsSZ5Wf5AddTyUDJV50XLfjRA1Y+Twn5Ds
 Z7rrFxc5oH0FM5Y8kdZwVm78QYa9HkvVx+2aaeQyAb5Oywe1aMTuzjnFrU7fN3ICiaYl/ertWqS
 NxnpsWKaz3oojCz3dHx6q1IxXUR8qD4QDDYCbdzo1L6lfm83GjrEQ+GHkFrJOfbSeeG2uVWUwwH
 fiyrTrUg4amFhvzdXfcwukf1Gz70SH7GKzpY89qq95a6u7S49N+Q=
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

Rename include/linux/clk-provider.h to clk-provider-uccf.h, since it
describes the U-Boot CCF ("uCCF") provider API only, and add a small
clk-provider.h wrapper which includes it. Drivers keep including
<linux/clk-provider.h>, so no driver changes are needed. This makes room
for the Linux version of the header to be added alongside it.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 include/linux/clk-provider-uccf.h | 280 ++++++++++++++++++++++++++++++++++++++
 include/linux/clk-provider.h      | 268 +-----------------------------------
 2 files changed, 283 insertions(+), 265 deletions(-)

diff --git a/include/linux/clk-provider-uccf.h b/include/linux/clk-provider-uccf.h
new file mode 100644
index 000000000000..739dd23ebea3
--- /dev/null
+++ b/include/linux/clk-provider-uccf.h
@@ -0,0 +1,280 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2019 DENX Software Engineering
+ * Lukasz Majewski, DENX Software Engineering, lukma@denx.de
+ *
+ * Copyright (c) 2010-2011 Jeremy Kerr <jeremy.kerr@canonical.com>
+ * Copyright (C) 2011-2012 Linaro Ltd <mturquette@linaro.org>
+ */
+#ifndef __LINUX_CLK_PROVIDER_UCCF_H
+#define __LINUX_CLK_PROVIDER_UCCF_H
+
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <clk-uclass.h>
+
+struct udevice;
+
+/* update clock ID for the dev = clock provider, compatible with CLK_AUTO_ID */
+static inline void dev_clk_dm(const struct udevice *dev, ulong id, struct clk *clk)
+{
+	if (!IS_ERR(clk))
+		clk->id = CLK_ID(dev, id);
+}
+
+static inline void clk_dm(ulong id, struct clk *clk)
+{
+	if (!IS_ERR(clk))
+		clk->id = CLK_ID(clk->dev, id);
+}
+
+/*
+ * flags used across common struct clk.  these flags should only affect the
+ * top-level framework.  custom flags for dealing with hardware specifics
+ * belong in struct clk_foo
+ *
+ * Please update clk_flags[] in drivers/clk/clk.c when making changes here!
+ */
+#define CLK_SET_RATE_GATE	BIT(0) /* must be gated across rate change */
+#define CLK_SET_PARENT_GATE	BIT(1) /* must be gated across re-parent */
+#define CLK_SET_RATE_PARENT	BIT(2) /* propagate rate change up one level */
+#define CLK_IGNORE_UNUSED	BIT(3) /* do not gate even if unused */
+				/* unused */
+#define CLK_IS_BASIC		BIT(5) /* Basic clk, can't do a to_clk_foo() */
+#define CLK_GET_RATE_NOCACHE	BIT(6) /* do not use the cached clk rate */
+#define CLK_SET_RATE_NO_REPARENT BIT(7) /* don't re-parent on rate change */
+#define CLK_GET_ACCURACY_NOCACHE BIT(8) /* do not use the cached clk accuracy */
+#define CLK_RECALC_NEW_RATES	BIT(9) /* recalc rates after notifications */
+#define CLK_SET_RATE_UNGATE	BIT(10) /* clock needs to run to set rate */
+#define CLK_IS_CRITICAL		BIT(11) /* do not gate, ever */
+/* parents need enable during gate/ungate, set rate and re-parent */
+#define CLK_OPS_PARENT_ENABLE	BIT(12)
+/* duty cycle call may be forwarded to the parent clock */
+#define CLK_DUTY_CYCLE_PARENT	BIT(13)
+
+#define CLK_MUX_INDEX_ONE		BIT(0)
+#define CLK_MUX_INDEX_BIT		BIT(1)
+#define CLK_MUX_HIWORD_MASK		BIT(2)
+#define CLK_MUX_READ_ONLY		BIT(3) /* mux can't be changed */
+#define CLK_MUX_ROUND_CLOSEST		BIT(4)
+
+struct clk_mux {
+	struct clk	clk;
+	void __iomem	*reg;
+	u32		*table;
+	u32		mask;
+	u8		shift;
+	u8		flags;
+
+	/*
+	 * Fields from struct clk_init_data - this struct has been
+	 * omitted to avoid too deep level of CCF for bootloader
+	 */
+	const char	* const *parent_names;
+	u8		num_parents;
+#if IS_ENABLED(CONFIG_SANDBOX_CLK_CCF)
+	u32             io_mux_val;
+#endif
+
+};
+
+#define to_clk_mux(_clk) container_of(_clk, struct clk_mux, clk)
+extern const struct clk_ops_uboot clk_mux_ops;
+u8 clk_mux_get_parent(struct clk *clk);
+int clk_mux_fetch_parent_index(struct clk *clk, struct clk *parent);
+
+/**
+ * clk_mux_index_to_val() - Convert the parent index to the register value
+ *
+ * It returns the value to write in the hardware register to output the selected
+ * input clock parent.
+ *
+ * @table: array of register values corresponding to the parent index (optional)
+ * @flags: hardware-specific flags
+ * @index: parent clock index
+ * Return: the register value
+ */
+unsigned int clk_mux_index_to_val(u32 *table, unsigned int flags, u8 index);
+
+struct clk_gate {
+	struct clk	clk;
+	void __iomem	*reg;
+	u8		bit_idx;
+	u8		flags;
+#if IS_ENABLED(CONFIG_SANDBOX_CLK_CCF)
+	u32		io_gate_val;
+#endif
+};
+
+#define to_clk_gate(_clk) container_of(_clk, struct clk_gate, clk)
+
+#define CLK_GATE_SET_TO_DISABLE		BIT(0)
+#define CLK_GATE_HIWORD_MASK		BIT(1)
+
+extern const struct clk_ops_uboot clk_gate_ops;
+struct clk *clk_register_gate(struct udevice *dev, const char *name,
+			      const char *parent_name, unsigned long flags,
+			      void __iomem *reg, u8 bit_idx,
+			      u8 clk_gate_flags, spinlock_t *lock);
+
+struct clk_div_table {
+	unsigned int	val;
+	unsigned int	div;
+};
+
+struct clk_divider {
+	struct clk	clk;
+	void __iomem	*reg;
+	u8		shift;
+	u8		width;
+	u8		flags;
+	const struct clk_div_table	*table;
+#if IS_ENABLED(CONFIG_SANDBOX_CLK_CCF)
+	u32             io_divider_val;
+#endif
+};
+
+#define clk_div_mask(width)	((1 << (width)) - 1)
+#define to_clk_divider(_clk) container_of(_clk, struct clk_divider, clk)
+
+#define CLK_DIVIDER_ONE_BASED		BIT(0)
+#define CLK_DIVIDER_POWER_OF_TWO	BIT(1)
+#define CLK_DIVIDER_ALLOW_ZERO		BIT(2)
+#define CLK_DIVIDER_HIWORD_MASK		BIT(3)
+#define CLK_DIVIDER_ROUND_CLOSEST	BIT(4)
+#define CLK_DIVIDER_READ_ONLY		BIT(5)
+#define CLK_DIVIDER_MAX_AT_ZERO		BIT(6)
+extern const struct clk_ops_uboot clk_divider_ops;
+
+/**
+ * clk_divider_get_table_div() - convert the register value to the divider
+ *
+ * @table:  array of register values corresponding to valid dividers
+ * @val: value to convert
+ * Return: the divider
+ */
+unsigned int clk_divider_get_table_div(const struct clk_div_table *table,
+				       unsigned int val);
+
+/**
+ * clk_divider_get_table_val() - convert the divider to the register value
+ *
+ * It returns the value to write in the hardware register to divide the input
+ * clock rate by @div.
+ *
+ * @table: array of register values corresponding to valid dividers
+ * @div: requested divider
+ * Return: the register value
+ */
+unsigned int clk_divider_get_table_val(const struct clk_div_table *table,
+				       unsigned int div);
+
+/**
+ * clk_divider_is_valid_div() - check if the divider is valid
+ *
+ * @table: array of valid dividers (optional)
+ * @div: divider to check
+ * @flags: hardware-specific flags
+ * Return: true if the divider is valid, false otherwise
+ */
+bool clk_divider_is_valid_div(const struct clk_div_table *table,
+			      unsigned int div, unsigned long flags);
+
+/**
+ * clk_divider_is_valid_table_div - check if the divider is in the @table array
+ *
+ * @table: array of valid dividers
+ * @div: divider to check
+ * Return: true if the divider is found in the @table array, false otherwise
+ */
+bool clk_divider_is_valid_table_div(const struct clk_div_table *table,
+				    unsigned int div);
+unsigned long divider_recalc_rate(struct clk *hw, unsigned long parent_rate,
+				  unsigned int val,
+				  const struct clk_div_table *table,
+				  unsigned long flags, unsigned long width);
+
+struct clk_fixed_factor {
+	struct clk	clk;
+	unsigned int	mult;
+	unsigned int	div;
+};
+
+extern const struct clk_ops_uboot clk_fixed_rate_ops;
+
+#define to_clk_fixed_factor(_clk) container_of(_clk, struct clk_fixed_factor,\
+					       clk)
+
+struct clk_fixed_rate {
+	struct clk clk;
+	unsigned long fixed_rate;
+};
+
+#define to_clk_fixed_rate(dev)	((struct clk_fixed_rate *)dev_get_plat(dev))
+
+void clk_fixed_rate_ofdata_to_plat_(struct udevice *dev,
+				    struct clk_fixed_rate *plat);
+
+struct clk_composite {
+	struct clk	clk;
+	struct clk_ops_uboot	ops;
+
+	struct clk	*mux;
+	struct clk	*rate;
+	struct clk	*gate;
+
+	const struct clk_ops_uboot	*mux_ops;
+	const struct clk_ops_uboot	*rate_ops;
+	const struct clk_ops_uboot	*gate_ops;
+
+	struct udevice *dev;
+};
+
+#define to_clk_composite(_clk) container_of(_clk, struct clk_composite, clk)
+
+struct clk *clk_register_composite(struct udevice *dev, const char *name,
+		const char * const *parent_names, int num_parents,
+		struct clk *mux_clk, const struct clk_ops_uboot *mux_ops,
+		struct clk *rate_clk, const struct clk_ops_uboot *rate_ops,
+		struct clk *gate_clk, const struct clk_ops_uboot *gate_ops,
+		unsigned long flags);
+
+int clk_register(struct clk *clk, const char *drv_name, const char *name,
+		 const char *parent_name);
+
+struct clk *clk_register_fixed_factor(struct udevice *dev, const char *name,
+		const char *parent_name, unsigned long flags,
+		unsigned int mult, unsigned int div);
+
+struct clk *clk_register_divider_table(struct udevice *dev, const char *name,
+		const char *parent_name, unsigned long flags,
+		void __iomem *reg, u8 shift, u8 width,
+		u8 clk_divider_flags, const struct clk_div_table *table);
+
+struct clk *clk_register_divider(struct udevice *dev, const char *name,
+		const char *parent_name, unsigned long flags,
+		void __iomem *reg, u8 shift, u8 width,
+		u8 clk_divider_flags);
+
+struct clk *clk_register_mux(struct udevice *dev, const char *name,
+		const char * const *parent_names, u8 num_parents,
+		unsigned long flags,
+		void __iomem *reg, u8 shift, u8 width,
+		u8 clk_mux_flags);
+
+struct clk *clk_register_fixed_rate(struct device *dev, const char *name,
+				    ulong rate);
+
+const char *clk_hw_get_name(const struct clk *hw);
+ulong clk_generic_get_rate(struct clk *clk);
+
+struct clk *dev_get_clk_ptr(struct udevice *dev);
+
+ulong ccf_clk_get_rate(struct clk *clk);
+long ccf_clk_set_rate(struct clk *clk, unsigned long rate);
+int ccf_clk_set_parent(struct clk *clk, struct clk *parent);
+int ccf_clk_enable(struct clk *clk);
+int ccf_clk_disable(struct clk *clk);
+extern const struct clk_ops_uboot ccf_clk_ops;
+
+#endif /* __LINUX_CLK_PROVIDER_UCCF_H */
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index c3026124bc37..5dadd0176276 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -8,273 +8,11 @@
  */
 #ifndef __LINUX_CLK_PROVIDER_H
 #define __LINUX_CLK_PROVIDER_H
 
-#include <linux/bitops.h>
-#include <linux/err.h>
-#include <clk-uclass.h>
-
-struct udevice;
-
-/* update clock ID for the dev = clock provider, compatible with CLK_AUTO_ID */
-static inline void dev_clk_dm(const struct udevice *dev, ulong id, struct clk *clk)
-{
-	if (!IS_ERR(clk))
-		clk->id = CLK_ID(dev, id);
-}
-
-static inline void clk_dm(ulong id, struct clk *clk)
-{
-	if (!IS_ERR(clk))
-		clk->id = CLK_ID(clk->dev, id);
-}
-
 /*
- * flags used across common struct clk.  these flags should only affect the
- * top-level framework.  custom flags for dealing with hardware specifics
- * belong in struct clk_foo
- *
- * Please update clk_flags[] in drivers/clk/clk.c when making changes here!
+ * U-Boot: the provider API is implemented by the uccf (U-Boot CCF) header,
+ * this wrapper keeps the Linux include path working.
  */
-#define CLK_SET_RATE_GATE	BIT(0) /* must be gated across rate change */
-#define CLK_SET_PARENT_GATE	BIT(1) /* must be gated across re-parent */
-#define CLK_SET_RATE_PARENT	BIT(2) /* propagate rate change up one level */
-#define CLK_IGNORE_UNUSED	BIT(3) /* do not gate even if unused */
-				/* unused */
-#define CLK_IS_BASIC		BIT(5) /* Basic clk, can't do a to_clk_foo() */
-#define CLK_GET_RATE_NOCACHE	BIT(6) /* do not use the cached clk rate */
-#define CLK_SET_RATE_NO_REPARENT BIT(7) /* don't re-parent on rate change */
-#define CLK_GET_ACCURACY_NOCACHE BIT(8) /* do not use the cached clk accuracy */
-#define CLK_RECALC_NEW_RATES	BIT(9) /* recalc rates after notifications */
-#define CLK_SET_RATE_UNGATE	BIT(10) /* clock needs to run to set rate */
-#define CLK_IS_CRITICAL		BIT(11) /* do not gate, ever */
-/* parents need enable during gate/ungate, set rate and re-parent */
-#define CLK_OPS_PARENT_ENABLE	BIT(12)
-/* duty cycle call may be forwarded to the parent clock */
-#define CLK_DUTY_CYCLE_PARENT	BIT(13)
-
-#define CLK_MUX_INDEX_ONE		BIT(0)
-#define CLK_MUX_INDEX_BIT		BIT(1)
-#define CLK_MUX_HIWORD_MASK		BIT(2)
-#define CLK_MUX_READ_ONLY		BIT(3) /* mux can't be changed */
-#define CLK_MUX_ROUND_CLOSEST		BIT(4)
-
-struct clk_mux {
-	struct clk	clk;
-	void __iomem	*reg;
-	u32		*table;
-	u32		mask;
-	u8		shift;
-	u8		flags;
-
-	/*
-	 * Fields from struct clk_init_data - this struct has been
-	 * omitted to avoid too deep level of CCF for bootloader
-	 */
-	const char	* const *parent_names;
-	u8		num_parents;
-#if IS_ENABLED(CONFIG_SANDBOX_CLK_CCF)
-	u32             io_mux_val;
-#endif
-
-};
-
-#define to_clk_mux(_clk) container_of(_clk, struct clk_mux, clk)
-extern const struct clk_ops_uboot clk_mux_ops;
-u8 clk_mux_get_parent(struct clk *clk);
-int clk_mux_fetch_parent_index(struct clk *clk, struct clk *parent);
-
-/**
- * clk_mux_index_to_val() - Convert the parent index to the register value
- *
- * It returns the value to write in the hardware register to output the selected
- * input clock parent.
- *
- * @table: array of register values corresponding to the parent index (optional)
- * @flags: hardware-specific flags
- * @index: parent clock index
- * Return: the register value
- */
-unsigned int clk_mux_index_to_val(u32 *table, unsigned int flags, u8 index);
-
-struct clk_gate {
-	struct clk	clk;
-	void __iomem	*reg;
-	u8		bit_idx;
-	u8		flags;
-#if IS_ENABLED(CONFIG_SANDBOX_CLK_CCF)
-	u32		io_gate_val;
-#endif
-};
-
-#define to_clk_gate(_clk) container_of(_clk, struct clk_gate, clk)
-
-#define CLK_GATE_SET_TO_DISABLE		BIT(0)
-#define CLK_GATE_HIWORD_MASK		BIT(1)
-
-extern const struct clk_ops_uboot clk_gate_ops;
-struct clk *clk_register_gate(struct udevice *dev, const char *name,
-			      const char *parent_name, unsigned long flags,
-			      void __iomem *reg, u8 bit_idx,
-			      u8 clk_gate_flags, spinlock_t *lock);
-
-struct clk_div_table {
-	unsigned int	val;
-	unsigned int	div;
-};
-
-struct clk_divider {
-	struct clk	clk;
-	void __iomem	*reg;
-	u8		shift;
-	u8		width;
-	u8		flags;
-	const struct clk_div_table	*table;
-#if IS_ENABLED(CONFIG_SANDBOX_CLK_CCF)
-	u32             io_divider_val;
-#endif
-};
-
-#define clk_div_mask(width)	((1 << (width)) - 1)
-#define to_clk_divider(_clk) container_of(_clk, struct clk_divider, clk)
-
-#define CLK_DIVIDER_ONE_BASED		BIT(0)
-#define CLK_DIVIDER_POWER_OF_TWO	BIT(1)
-#define CLK_DIVIDER_ALLOW_ZERO		BIT(2)
-#define CLK_DIVIDER_HIWORD_MASK		BIT(3)
-#define CLK_DIVIDER_ROUND_CLOSEST	BIT(4)
-#define CLK_DIVIDER_READ_ONLY		BIT(5)
-#define CLK_DIVIDER_MAX_AT_ZERO		BIT(6)
-extern const struct clk_ops_uboot clk_divider_ops;
-
-/**
- * clk_divider_get_table_div() - convert the register value to the divider
- *
- * @table:  array of register values corresponding to valid dividers
- * @val: value to convert
- * Return: the divider
- */
-unsigned int clk_divider_get_table_div(const struct clk_div_table *table,
-				       unsigned int val);
-
-/**
- * clk_divider_get_table_val() - convert the divider to the register value
- *
- * It returns the value to write in the hardware register to divide the input
- * clock rate by @div.
- *
- * @table: array of register values corresponding to valid dividers
- * @div: requested divider
- * Return: the register value
- */
-unsigned int clk_divider_get_table_val(const struct clk_div_table *table,
-				       unsigned int div);
-
-/**
- * clk_divider_is_valid_div() - check if the divider is valid
- *
- * @table: array of valid dividers (optional)
- * @div: divider to check
- * @flags: hardware-specific flags
- * Return: true if the divider is valid, false otherwise
- */
-bool clk_divider_is_valid_div(const struct clk_div_table *table,
-			      unsigned int div, unsigned long flags);
-
-/**
- * clk_divider_is_valid_table_div - check if the divider is in the @table array
- *
- * @table: array of valid dividers
- * @div: divider to check
- * Return: true if the divider is found in the @table array, false otherwise
- */
-bool clk_divider_is_valid_table_div(const struct clk_div_table *table,
-				    unsigned int div);
-unsigned long divider_recalc_rate(struct clk *hw, unsigned long parent_rate,
-				  unsigned int val,
-				  const struct clk_div_table *table,
-				  unsigned long flags, unsigned long width);
-
-struct clk_fixed_factor {
-	struct clk	clk;
-	unsigned int	mult;
-	unsigned int	div;
-};
-
-extern const struct clk_ops_uboot clk_fixed_rate_ops;
-
-#define to_clk_fixed_factor(_clk) container_of(_clk, struct clk_fixed_factor,\
-					       clk)
-
-struct clk_fixed_rate {
-	struct clk clk;
-	unsigned long fixed_rate;
-};
-
-#define to_clk_fixed_rate(dev)	((struct clk_fixed_rate *)dev_get_plat(dev))
-
-void clk_fixed_rate_ofdata_to_plat_(struct udevice *dev,
-				    struct clk_fixed_rate *plat);
-
-struct clk_composite {
-	struct clk	clk;
-	struct clk_ops_uboot	ops;
-
-	struct clk	*mux;
-	struct clk	*rate;
-	struct clk	*gate;
-
-	const struct clk_ops_uboot	*mux_ops;
-	const struct clk_ops_uboot	*rate_ops;
-	const struct clk_ops_uboot	*gate_ops;
-
-	struct udevice *dev;
-};
-
-#define to_clk_composite(_clk) container_of(_clk, struct clk_composite, clk)
-
-struct clk *clk_register_composite(struct udevice *dev, const char *name,
-		const char * const *parent_names, int num_parents,
-		struct clk *mux_clk, const struct clk_ops_uboot *mux_ops,
-		struct clk *rate_clk, const struct clk_ops_uboot *rate_ops,
-		struct clk *gate_clk, const struct clk_ops_uboot *gate_ops,
-		unsigned long flags);
-
-int clk_register(struct clk *clk, const char *drv_name, const char *name,
-		 const char *parent_name);
-
-struct clk *clk_register_fixed_factor(struct udevice *dev, const char *name,
-		const char *parent_name, unsigned long flags,
-		unsigned int mult, unsigned int div);
-
-struct clk *clk_register_divider_table(struct udevice *dev, const char *name,
-		const char *parent_name, unsigned long flags,
-		void __iomem *reg, u8 shift, u8 width,
-		u8 clk_divider_flags, const struct clk_div_table *table);
-
-struct clk *clk_register_divider(struct udevice *dev, const char *name,
-		const char *parent_name, unsigned long flags,
-		void __iomem *reg, u8 shift, u8 width,
-		u8 clk_divider_flags);
-
-struct clk *clk_register_mux(struct udevice *dev, const char *name,
-		const char * const *parent_names, u8 num_parents,
-		unsigned long flags,
-		void __iomem *reg, u8 shift, u8 width,
-		u8 clk_mux_flags);
-
-struct clk *clk_register_fixed_rate(struct device *dev, const char *name,
-				    ulong rate);
-
-const char *clk_hw_get_name(const struct clk *hw);
-ulong clk_generic_get_rate(struct clk *clk);
-
-struct clk *dev_get_clk_ptr(struct udevice *dev);
-
-ulong ccf_clk_get_rate(struct clk *clk);
-long ccf_clk_set_rate(struct clk *clk, unsigned long rate);
-int ccf_clk_set_parent(struct clk *clk, struct clk *parent);
-int ccf_clk_enable(struct clk *clk);
-int ccf_clk_disable(struct clk *clk);
-extern const struct clk_ops_uboot ccf_clk_ops;
+#include "clk-provider-uccf.h"
 
 #endif /* __LINUX_CLK_PROVIDER_H */

-- 
2.56.1

