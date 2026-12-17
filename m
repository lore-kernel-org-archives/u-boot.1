Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502B1606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nr+sR1Yj;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MNiinqrD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 231F640FBB;
	Thu, 17 Dec 2026 13:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jpr0R7OVv4ht; Thu, 17 Dec 2026 13:31:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 673BC40FCC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514273;
	b=VamUarEqVhxG9aut2tGj3a1tNmSSCZqbE/wCCNojPPRqjsnt3/7P+iVVnxOMsurJJXO1
	 3o9E4XxmoqkjI2cwbXWNIBMOCpf/DVq3Cj2RLRFmFANF9gqR984jlPVdSAfS/qw0y8ilV
	 4NU4FY4Yz9SLX6ReQUyV+0ll/eC1vtWQSOC8PUx83hOaj+C3owp9Xwva7PlP2Trdxb+WV
	 YBFwiCzJc/jn/dgQuIBCh+cm44Fk0fSclOVmbT87DLxahhb4DmL4Kom0U48LqmcvizRpj
	 zZU7tazK96wnSu1tpSAcZW12dbDMaC/3gdsApeDWPURAfJBWuWha8xNC80qA96hMeAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514273;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9KZnBS7FJ4ZAfGp6tUdYgFwTmKVOSFTSzZVojNbPJ6I=;
	b=ZEsk6Zfuv4SDm0LnPd75qE6YZKYw6+1NKSKPBw2F63RNSwSo47nY1Cf6i5JHTIhxBm0b
	 CqaEwZ6fmW01ZDXwg4k+btQX1Io4E/B/+XsfrWO02p8dmStGG1i8Bip/X/W3j7WXkoOa2
	 ebOZ3DA7WqocVqYV0TVXoAMwmuCmu8vy+ljLTV3rDqw/jB7NLw3KcSa2ix0vQYd02dQEe
	 HIEzykFii+rk1ttOcT/xlXUS2oHoqViPOktIBLl0EDc78S0cB2XERAFBLYLorY4TaoUuu
	 T6e7bA8UCJ8edKVQpBpPO02lXdZ2ikXtmlGyPF2MWuEAv96imxiVKPbc14saMs2XDZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514273;
	bh=9KZnBS7FJ4ZAfGp6tUdYgFwTmKVOSFTSzZVojNbPJ6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nr+sR1YjjN47WVW6fjbw/WGan0el5ZH2q2oC29pPRwQ3gG3YQZT0VlAOKa1GOneAk
	 7695Dzd3WkPp+eGBF40ICWpX8L8UhkwPn0NS4H4lLIADKp4q44rwSKcwRjnSd4QLK6
	 /iEzE9nq9wmz905vOCcsYTMA63XJwL8fahQc11xdSfIYccP9o43nXpxqwijgrMNVaC
	 POZsTv6LKzO+X7tjic3MDRjz6K0i0XV3O9IJyHuArfxPb2GOsw5abZk4ptzaVOezbP
	 mm5jIVO0v2DdmFVwkP6aaYn3UgYG2SJn3LSZ1esQwipOGrhAQFIY4+bxvd7RdpxVoV
	 Y3R9hUxB541ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 673BC40FCC;
	Thu, 17 Dec 2026 13:31:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D2FC4111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C55EF81F65
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 66AXiV3L5MxZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9FADC81EE9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=MNiinqrD
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9FADC81EE9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:13 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c565608821aso5710566b.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503831; x=1798108631;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9KZnBS7FJ4ZAfGp6tUdYgFwTmKVOSFTSzZVojNbPJ6I=;
 b=MNiinqrDS1HTYomcimS+v7fXIGPRzzdokKA+kIPYvQbf7P6ywEslW0DJryxn16Dwra
 2i///4mAaLHVwpy02GxCzr+tuuaS/adpzCcv4r4mcNg7BDWtuds7WtbaJ53tW26tUP63
 GrO//vXqpvZ+djct3aGyObjojmTXFVjS/U5GHgPdjK26CLn5hNcLmqzueyErcrbeF7dO
 uc84XIelN+NDaCa58C/nzqWsNXkXGRXkOQjw5CN6KHTozLCLQZJddAH+db7KqbcPRVEP
 FmEBUV81E9x2mjiJMEdau2BDzpmcYHfF5dwj8f3PtdJqkEwzhiAIcuKsvnmIlcEzQj4Z
 5lyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503831; x=1798108631;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9KZnBS7FJ4ZAfGp6tUdYgFwTmKVOSFTSzZVojNbPJ6I=;
 b=sf0JRDxeX9a1hfPOEpVCtuEe8K+RtXbPJ7FbLAwKQvyp0gZ4CNFtCHyDrxmcy8ZHWB
 eNEuaSzM4hpXyjasykEzqbVYYOLjydI250BbhOPRKGZI/vo7hMxn3mLlEUE1CHANNijs
 z6xKiGuTa3F+pzKQlN0fUhzNQ2Br8aUX2jiBBF+vy2NDrSS+L2kavsAhLR8SJMSwP0LE
 oDbngiA0ajDZFtlW6NCUsVdfsQaXkP1sGptbpJn5FviYeP3oh5CuHCAXFFQwSNa0efAf
 e1KAyHJ7Aazg/Y3pXouFxNucVZrNNJWcv+xjtZiUQPVP18gS4LzNR3n0dYOxDmcPMHaZ
 AUkQ==
X-Gm-Message-State: AB4q+uEp1xqZ3af9frM3BIaTFOmlvuKQxJzRV7DOAuvJOfJNhYqPb5V/
 tehMIQTKCqLxZHe4zvSIMBN1EtMC54qwzTPab0mV64i3IYqSGghdI12gCyRbpPpPgM2b+Rd30vY
 E5Ymq
X-Gm-Gg: AZFdTZe8zDzebWodmoLkJe+jzSyMg+5N6jXuuWfEpekGQKLnum+Z2YCYGFSLzxm+jX3
 fxvMe7ID9LIkMcEnwvASWLPGgPSHRD6LWYWbfatqgiPHjGrkPZtQL2AAROryql8B9asJ7E5zb4e
 vOqlxSQSRbBB/j520BnF8U5wmeQHCKVt6bJUGYdiWG2xcNXNOdplW4d+IZBqhdurqdPyGyLI0Nu
 4K0ROV3min6f9FfM0puaDBAT5n7ug7/wSl5JOcTNMqqfmzJqZyocG1xOL6wgJAXr/0kTFdGGJxd
 YM09hTYLV5H0ypzPf3WThUx5Cvy1QyPKSLgbLA91dyScmsedMKdiWHZToa9ZWWqZYK4R6uh88Le
 Vjysd+dG9yPf0L0R/TnT06KiQ/MrIqllPuTVH34KUaKRpoDeqQF0uGoYbMu8Qq3sdfyadQeBiKW
 IirSxbVk6Tsiwp8CFGBVuxRaae0mjbLRw/DInHYSTsiWqYyJDPoj3hAKCyc0izis0LtM9NYnv71
 eW84/RT5hZb52yEkTfJhEGj22Kt53O9XcDSYvClULObw6XxLJROrWt+0FTBUspbOClZaUg1gH0B
 DUwFhwJ8I8+FUn80qgT14qijHVqojycX5LuF/gPLJZEh66LwM5pNsdbnGTV4VU2ope5biXwlZwy
 29p7dS2NoAA==
X-Received: by 2002:a17:906:b16:b0:c51:8bf:9f22 with SMTP id
 a640c23a62f3a-c56a3599c27mr96764666b.2.1797503831336; 
 Thu, 17 Dec 2026 02:37:11 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56a5ba4d3csm31856466b.58.2026.12.17.02.37.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:11 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>,
 Leo Liang <leo.liang@sifive.com>, Tim Ouyang <tim609@andestech.com>,
 Yao Zi <me@ziyao.cc>
Subject: [RFC PATCH 01/16] riscv: add __bswapsi2 and __bswapdi2 to the private
 libgcc
Date: Thu, 17 Dec 2026 11:36:38 +0100
Message-ID: <20261217103653.2814395-2-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:31:11 +0000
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

On RISC-V without Zbb, GCC can turn __builtin_bswap32() and
__builtin_bswap64() into calls to __bswapsi2() and __bswapdi2(). The
private libgcc does not have them.

TF-PSA-Crypto 1.3 uses these builtins in core/alignment.h, so after
the update to Mbed TLS 4.3 starfive_visionfive2 does not link:

  undefined reference to `__bswapsi2'
  undefined reference to `__bswapdi2'

Add both, with ___swab32() and ___swab64().

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 arch/riscv/lib/Makefile |  2 +-
 arch/riscv/lib/bswap.c  | 29 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 arch/riscv/lib/bswap.c

diff --git a/arch/riscv/lib/Makefile b/arch/riscv/lib/Makefile
index 54fa18a955ad..d600fdcd86bf 100644
--- a/arch/riscv/lib/Makefile
+++ b/arch/riscv/lib/Makefile
@@ -6,7 +6,7 @@
 # Copyright (C) 2017 Andes Technology Corporation
 # Rick Chen, Andes Technology Corporation <rick@andestech.com>
 
-lib-$(CONFIG_USE_PRIVATE_LIBGCC) += clz.o ctz.o
+lib-$(CONFIG_USE_PRIVATE_LIBGCC) += bswap.o clz.o ctz.o
 
 obj-$(CONFIG_$(PHASE_)LIB_BOOTM) += bootm.o
 obj-$(CONFIG_$(PHASE_)LIB_BOOTI) += image.o
diff --git a/arch/riscv/lib/bswap.c b/arch/riscv/lib/bswap.c
new file mode 100644
index 000000000000..969c0707df88
--- /dev/null
+++ b/arch/riscv/lib/bswap.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * libgcc replacement - byte swap
+ */
+
+#include <linux/types.h>
+#include <linux/byteorder/swab.h>
+
+/**
+ * __bswapsi2() - reverse the byte order of a 32-bit value
+ *
+ * @x:		value to swap
+ * Return:	value with the byte order reversed
+ */
+u32 __bswapsi2(u32 x)
+{
+	return ___swab32(x);
+}
+
+/**
+ * __bswapdi2() - reverse the byte order of a 64-bit value
+ *
+ * @x:		value to swap
+ * Return:	value with the byte order reversed
+ */
+u64 __bswapdi2(u64 x)
+{
+	return ___swab64(x);
+}
-- 
2.53.0

