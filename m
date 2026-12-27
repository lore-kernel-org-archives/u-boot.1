Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24AB606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KqbfVURN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5HeZ07Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA7154065D;
	Sun, 27 Dec 2026 00:18:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cz0i32DCLO82; Sun, 27 Dec 2026 00:18:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 001E4405C2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330705;
	b=sw+8RXnVQS/BSY4dwDDtanVEEP/Fp4LUc4sTa6fBww27hmAkY6HYxefwvdrsgWn6jzi7
	 QEcMi3ZkjS7cyjAidm0a+KBAoeXp3B9gvopmdrGZHs9Da26gAnETBrFnUn0fghbXtEABK
	 0mM+7s0oTkXvWN6PpOsSPRl2d8Masp74xSR0N1PG1uTX9ldaaTKAPaO0vfwAW/IT0fRvy
	 wSLiS46eBzy1lV6R6rSvZDTLbFXVULxtpkBTc3RhEAw7MvuqaxJm7zJGKhn/FUgrvqLEH
	 +kt/msOO2qFCV6nOfbHIiXdq758TMAvOIWd4oadU40ibDcL+mPxgLsrf88PVq/ebsTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ALJHhJukV5BCdshKERlwGg2PiynvQC+5aidPbDeNNLg=;
	b=jwbeYOc6sgUGgapYGBjy+tNWJR3R23OU77PUV95MbvyJvKvKbsNA9adJ414797OAp6qp
	 MOg01AI9OqBhxnBuWt93o2pgxZGXyVthbBwPa+dLpJf3Tn8+JCFTNcl8VNsrjd2gBNYBv
	 n0tg8FuWKPl7XnAx5oSYsbsZxgVCWyB9+QO1dSwKXqORNNtUZj3dT/EglLlabt1jl9AEh
	 vjZ8F+Gyx6Yi8SSDAQMK0pGOSUWqVJVxw+cItR/KlBaJhz/5Ax45nAFIs9bH1Q5izaIc/
	 Au5mpPApGqvgqPBcMns8YzDZoWw1zZ+MjTpu05Tc52GgGvtDNyr/dkx+poCjSuZdlVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330705;
	bh=ALJHhJukV5BCdshKERlwGg2PiynvQC+5aidPbDeNNLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KqbfVURN48tgjc7ebMPOTjECaDz8cWkd/8t/XSYQDQ3+e0l8GtrFfeVZeiWlRwQ35
	 bDNrRmbe+LvF1HiDnDVCXatGMVJPfGEci7Rt/yRDSR2wxeTW50oat7ooe9TNWonQ6n
	 OoT9B5XDOrTWnMgzXVQi90scnq05vlv8KqLAOnUpKWtCGRcGaya+XLIwNkBVlo2RGY
	 /6+KnX5EK+Vr6Fa27rB96O4d9lGq4zbFPGs0423HEc93Av8ToInQXYRW6efRmTF1WM
	 EX90qvAblz/7vaPE64tlv7KDm7xOorPOum+mqXQ6ZKeWoNwNejcqAujFBE7SVg1zV3
	 fKTG1FIAfjmNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 001E4405C2;
	Sun, 27 Dec 2026 00:18:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DFD0266
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9B32F6062D
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X6mWwC9HWSrc for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:18:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3FC20605EF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=I5HeZ07Q
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3FC20605EF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:10 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-865be8e64d5so2775081a34.0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330690; x=1798935490;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ALJHhJukV5BCdshKERlwGg2PiynvQC+5aidPbDeNNLg=;
 b=I5HeZ07QC1FZrt+R59Sfcs119aAI+uY/i7qwpi/qnQl1FiNrAhnQeIoZveqUMatIpR
 3Y+tBWmKgCW73H9/eO2khR7jUVQqZrsEjz1bPk0QxrCFMvoooXIhb7pIYu3+y4ut7+ZU
 FifRHiWWu8APbmkvW2urtOai4t60RhBLSxYyPERmTcq64TYT54AcmzTQZT3r71NhrkWI
 zCbtoAgRbCYH2ytURUe6rem5STNqQrc+TG4mrmXqiueOUNCDNJCvKz35YTNa+F6vaIAI
 +1z8+Y1O8ILQ9Pd0nn+wqyH74miuybFAf+clE91WyLarUyMJ2HtR+wPJJJAX+jJgUGQe
 5uYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330690; x=1798935490;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ALJHhJukV5BCdshKERlwGg2PiynvQC+5aidPbDeNNLg=;
 b=L1O8RkkccVS5fAvhCAxNsZXeGAEv1JuVPb9BL8DUbACJgqFIpTLXFQFhvG+BzVij1m
 c29tN2t+9ngYnXwZyGVOxZcZLZaO0QPPSvCRQJd8uFC3U2P5Cisi2YL+QNqPBDRl++eQ
 BTPXb7ITFNzimvVNRrdphk0fsCvaePoU+ElqMYEr87xcErSmuYcozlIIjooRPcDCA3wc
 Woh7dZ/WVjS8dwdAbFcf6tadXsBvKHR7atlspAe3Kfd1+aXnkE6m8eJY4RC8EueXjm3Y
 zZSozZ71bdZbX5CM3cRO2RdVTJzcVaCMSp5x3qS28jamlaXpRsqV+SIEvMd0LeoD4iBU
 1Ejw==
X-Forwarded-Encrypted: i=1;
 AL+hErHkbrFVVNNrLJBdU0BxMsERr6J8JYDLeWuT4SaEP7nTHoFwhvxx5MW8qbTqsGmNRv0QLKb8Lvw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEDDfUva8FTy/Qja85TjNw2xW4OdvB+EE5a+O8f3sd1pFRY0KcQ
 z0WcyQupQp+d5U4X7y7PCx8AOMjFjzA22KTowBmnKDAI0wm0z450iybZ
X-Gm-Gg: AZFdTZfvIBQCoB7T8bv2YUFTMpKS/3tBcIgf1FkQe0J+UhWktdmozINmMaaT67Fk7ds
 mOdfamtUuRe3dHX9t9rRMM24S73XZsEVJX5RJbcXUGm8ClM1e9OHfjl1Ffl9bPGYbOvh5xwCVkE
 dPI457VlPin9jf8y8/sI/VLBVN1mWHmko7+ss4FZwbxK/OqTul20jEnic3GMKRxGf4PzHpDVfG1
 MKARNGXXPs9xLPeOkz622FCHisXJr9KAqdB3WEXlECQL1x6xDGAIRHNYK2TV9FcKlsb0Hu+eKep
 mDmbXsdkjpPAcO3E2eFkwwnmExPuJ5LxPVtqptphpRTQYl9q7iuWdSDAkmljXCzYXoTH43Z6YZs
 kpfxa54emu4tVx+RAN0Zbyg7CNpF1vVjXDbtt2zyTr8qSAdWVH+VtBBEDbKgn5QDXVJhlFwZXf6
 LPmA3ScdjYGX7CM/YSk5XEKJpCJZeIOBPGD1UBl0mIiDy/FpVc88xoF9q15GanmgZZbZnTzy3xx
 Q5uaWpE6z5BRXj4EW1Rg7VzuJU3d9zWqoY2IniPEvYege7R0r53nymPcVYN71BbtE8ffuBHPsnT
 /vj0tCpg5QnPmQ9Zr7M9+15LiUDX/2QYx8bftwTOuAR2eb8WMPiCL+pXpsJGr2nRhCsA+Nezj2C
 mxbHQNPuNNlJnNaWYQtPOPEylvJ8GNTtXo9MTxfax6c5c39PZxqNyBq4YpFQF5vDICNo2pxlyk/
 3O2YU02vYex43MC2vnTZoTM6ZpqflYLdT22PpFfu7/2WHewmfxGjdwmdhUp8mSk9+/MzmguIrjB
 VZDHxqKWvbI3UJ3nD1z1W+MVA==
X-Received: by 2002:a05:6830:449e:b0:866:6873:cb46 with SMTP id
 46e09a7af769-866840034femr14141134a34.13.1798330690006; 
 Sat, 26 Dec 2026 16:18:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.18.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:18:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:36 -0700
Subject: [PATCH v10 17/17] crypto: allwinner: add sun8i-ce hash driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-17-923fb363742a@gmail.com>
References: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
In-Reply-To: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Ion Agorria <ion@agorria.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 u-boot@lists.u-boot-project.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Thierry Reding <treding@nvidia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Allwinner sun8i Crypto Engine includes hardware hash methods. Add a
UCLASS_HASH child for the sun8i-ce parent so FIT hash verification can use
the accelerator from U-Boot proper and SPL.

Support MD5, SHA1, SHA256, SHA384 and SHA512 with both one-shot and
progressive operations. Progressive updates buffer partial blocks, submit
complete blocks, feed each intermediate state back through hash input-IV
mode and retain the total message length for final padding. Keep the full
64-byte SHA384 internal state while returning its 48-byte digest. This
allows discontiguous FIT configuration regions to be hashed without a
software fallback.

Build the final hash padding in the driver. Process word-aligned input
in zero-copy tasks of up to 64 MiB, even at a cacheline offset. For
unaligned one-shot input, request a repack buffer sized to the data
before padding, capped at 128 KiB.

SPL's simple allocator does not reclaim freed storage. Reuse the idle
padding buffer for small unaligned progressive updates. Allocate one
128 KiB repack buffer on the first larger unaligned update and reuse it
for subsequent large updates. Keep the task, padding and result storage
in each progressive context.

Map input, padding, optional state and a cacheline-rounded private output
through the parent DMA objects. Keep the descriptor output length limited
to the algorithm state, then submit hash work on the dedicated completion
channel through the shared task-session API. Keep the session open
across chunks and release each task's DMA mappings in reverse order
once the task completes.

H6 and H616 use bit-sized hash task lengths, so keep each submitted chunk
within the 32-bit task descriptor field. Feed the watchdog from the shared
CE polling path while waiting for hardware completion.

In SPL, only advertise hash algorithms selected for that phase so
SRAM-constrained builds do not accept wider algorithms unless requested.

Progressive updates complete or abort their CE sessions before returning.
The abort operation can therefore release the idle context directly after
an update error.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/Kconfig         |  26 ++
 drivers/crypto/allwinner/sun8i-ce/Makefile        |   1 +
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c |   6 +
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 501 ++++++++++++++++++++++
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |   5 +
 5 files changed, 539 insertions(+)

diff --git a/drivers/crypto/allwinner/sun8i-ce/Kconfig b/drivers/crypto/allwinner/sun8i-ce/Kconfig
index 01d58ac32fa..616f1a55c63 100644
--- a/drivers/crypto/allwinner/sun8i-ce/Kconfig
+++ b/drivers/crypto/allwinner/sun8i-ce/Kconfig
@@ -42,6 +42,32 @@ config SPL_SUNXI_CE_AES
 	  Engine found in Allwinner H6 and H616 compatible SoCs. This can be
 	  used to decrypt FIT images before loading U-Boot proper.
 
+config SUNXI_CE_HASH
+	bool "Allwinner sunxi CE hash"
+	depends on ARCH_SUNXI
+	depends on DM_HASH
+	depends on CLK && DM_RESET
+	select SUNXI_CE
+	help
+	  Select this option to enable hash calculation using the Crypto Engine
+	  found in Allwinner sunxi SoCs. The driver supports MD5, SHA1,
+	  SHA256, SHA384 and SHA512.
+
+config SPL_SUNXI_CE_HASH
+	bool "Allwinner sunxi CE hash in SPL"
+	depends on ARCH_SUNXI
+	depends on MACH_SUN50I_H6 || MACH_SUN50I_H616
+	depends on SPL_DM
+	depends on SPL_OF_CONTROL
+	select SPL_DM_HASH
+	select SPL_CRYPTO
+	select SPL_SUNXI_CE
+	help
+	  Select this option to enable hash calculation in SPL using the Crypto
+	  Engine found in Allwinner H6 and H616 compatible SoCs. FIT image
+	  hashes can then be calculated by the hardware accelerator before
+	  U-Boot proper is loaded.
+
 config SUNXI_CE_ECDSA
 	bool "Allwinner sunxi CE ECDSA verifier"
 	depends on ARCH_SUNXI
diff --git a/drivers/crypto/allwinner/sun8i-ce/Makefile b/drivers/crypto/allwinner/sun8i-ce/Makefile
index 753ea827a0d..5baf65e40ec 100644
--- a/drivers/crypto/allwinner/sun8i-ce/Makefile
+++ b/drivers/crypto/allwinner/sun8i-ce/Makefile
@@ -2,4 +2,5 @@
 
 obj-$(CONFIG_$(PHASE_)SUNXI_CE) += sun8i-ce-core.o
 obj-$(CONFIG_$(PHASE_)SUNXI_CE_AES) += sun8i-ce-aes.o
+obj-$(CONFIG_$(PHASE_)SUNXI_CE_HASH) += sun8i-ce-hash.o
 obj-$(CONFIG_$(PHASE_)SUNXI_CE_ECDSA) += sun8i-ce-ecdsa.o
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 0e5c6bf2c13..93f42c5d9b9 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -687,6 +687,12 @@ static int sunxi_ce_bind(struct udevice *dev)
 			return ret;
 	}
 
+	if (CONFIG_IS_ENABLED(SUNXI_CE_HASH)) {
+		ret = sunxi_ce_bind_child(dev, "sun8i-ce-hash");
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
 
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
new file mode 100644
index 00000000000..5dfa47c3636
--- /dev/null
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -0,0 +1,501 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 James Hilliard
+ */
+
+#define LOG_CATEGORY UCLASS_HASH
+
+#include <dm.h>
+#include <limits.h>
+#include <malloc.h>
+#include <memalign.h>
+#include <u-boot/hash.h>
+#include <u-boot/md5.h>
+#include <u-boot/sha1.h>
+#include <u-boot/sha256.h>
+#include <u-boot/sha512.h>
+#include <linux/kernel.h>
+#include "sun8i-ce.h"
+
+#define SUNXI_CE_HASH_MAX_BLOCK_SIZE	SHA512_BLOCK_SIZE
+#define SUNXI_CE_HASH_MAX_DIGEST_SIZE	SHA512_SUM_LEN
+#define SUNXI_CE_HASH_RESULT_SIZE	ALIGN(SUNXI_CE_HASH_MAX_DIGEST_SIZE, \
+					      ARCH_DMA_MINALIGN)
+#define SUNXI_CE_HASH_MAX_PAD_SIZE	(2 * SUNXI_CE_HASH_MAX_BLOCK_SIZE)
+#define SUNXI_CE_HASH_REPACK_SIZE	(128 * 1024)
+#define SUNXI_CE_HASH_DIRECT_SIZE	(64 * 1024 * 1024)
+#define SUNXI_CE_HASH_IV_INPUT		BIT(16)
+#define SUNXI_CE_HASH_BLOCK_SIZE		64
+
+static_assert(IS_ALIGNED(SUNXI_CE_HASH_REPACK_SIZE,
+			 SUNXI_CE_HASH_MAX_BLOCK_SIZE));
+static_assert(IS_ALIGNED(SUNXI_CE_HASH_DIRECT_SIZE,
+			 SUNXI_CE_HASH_MAX_BLOCK_SIZE));
+
+struct sunxi_hash_job {
+	struct sunxi_ce_task task __aligned(ARCH_DMA_MINALIGN);
+	u8 pad[SUNXI_CE_HASH_MAX_PAD_SIZE] __aligned(ARCH_DMA_MINALIGN);
+	u8 result[SUNXI_CE_HASH_RESULT_SIZE] __aligned(ARCH_DMA_MINALIGN);
+	u8 state[SUNXI_CE_HASH_MAX_DIGEST_SIZE] __aligned(ARCH_DMA_MINALIGN);
+	u8 *repack;
+};
+
+struct sunxi_hash_alg {
+	u8 method;
+	u8 block_size;
+	u8 digest_size;
+	u8 state_size;
+	bool little_endian_len;
+	bool available;
+};
+
+struct sunxi_hash_ctx {
+	struct udevice *dev;
+	const struct sunxi_hash_alg *alg;
+	u64 total_len;
+	u8 tail[SUNXI_CE_HASH_MAX_BLOCK_SIZE] __aligned(ARCH_DMA_MINALIGN);
+	u8 state[SUNXI_CE_HASH_MAX_DIGEST_SIZE] __aligned(ARCH_DMA_MINALIGN);
+	struct sunxi_hash_job job;
+	size_t tail_len;
+	bool state_valid;
+};
+
+static const struct sunxi_hash_alg sunxi_hash_algs[HASH_ALGO_NUM] = {
+	[HASH_ALGO_MD5] = {
+		.method = SUNXI_CE_METHOD_MD5,
+		.block_size = SUNXI_CE_HASH_BLOCK_SIZE,
+		.digest_size = MD5_SUM_LEN,
+		.state_size = MD5_SUM_LEN,
+		.little_endian_len = true,
+		.available = !IS_ENABLED(CONFIG_XPL_BUILD) ||
+			     CONFIG_IS_ENABLED(MD5),
+	},
+	[HASH_ALGO_SHA1] = {
+		.method = SUNXI_CE_METHOD_SHA1,
+		.block_size = SUNXI_CE_HASH_BLOCK_SIZE,
+		.digest_size = SHA1_SUM_LEN,
+		.state_size = SHA1_SUM_LEN,
+		.available = !IS_ENABLED(CONFIG_XPL_BUILD) ||
+			     CONFIG_IS_ENABLED(SHA1),
+	},
+	[HASH_ALGO_SHA256] = {
+		.method = SUNXI_CE_METHOD_SHA256,
+		.block_size = SUNXI_CE_HASH_BLOCK_SIZE,
+		.digest_size = SHA256_SUM_LEN,
+		.state_size = SHA256_SUM_LEN,
+		.available = !IS_ENABLED(CONFIG_XPL_BUILD) ||
+			     CONFIG_IS_ENABLED(SHA256),
+	},
+	[HASH_ALGO_SHA384] = {
+		.method = SUNXI_CE_METHOD_SHA384,
+		.block_size = SHA512_BLOCK_SIZE,
+		.digest_size = SHA384_SUM_LEN,
+		.state_size = SHA512_SUM_LEN,
+		.available = !IS_ENABLED(CONFIG_XPL_BUILD) ||
+			     CONFIG_IS_ENABLED(SHA384),
+	},
+	[HASH_ALGO_SHA512] = {
+		.method = SUNXI_CE_METHOD_SHA512,
+		.block_size = SHA512_BLOCK_SIZE,
+		.digest_size = SHA512_SUM_LEN,
+		.state_size = SHA512_SUM_LEN,
+		.available = !IS_ENABLED(CONFIG_XPL_BUILD) ||
+			     CONFIG_IS_ENABLED(SHA512),
+	},
+};
+
+static const struct sunxi_hash_alg *sunxi_hash_get_alg(enum HASH_ALGO algo)
+{
+	if ((u32)algo >= ARRAY_SIZE(sunxi_hash_algs) ||
+	    !sunxi_hash_algs[algo].available)
+		return NULL;
+
+	return &sunxi_hash_algs[algo];
+}
+
+static size_t sunxi_hash_pad(const struct sunxi_hash_alg *alg, u8 *pad,
+			     const u8 *tail, size_t tail_len, size_t len)
+{
+	size_t block_size = alg->block_size;
+	size_t rem = len % block_size;
+	size_t len_size = block_size == SHA512_BLOCK_SIZE ? 16 : 8;
+	size_t pad_len, len_off;
+	u64 bits;
+
+	pad_len = tail_len + (rem < block_size - len_size ?
+			       block_size - rem : 2 * block_size - rem);
+
+	memset(pad, 0, pad_len);
+	if (tail_len)
+		memcpy(pad, tail, tail_len);
+	pad[tail_len] = 0x80;
+
+	bits = (u64)len << 3;
+	len_off = pad_len - 8;
+	if (alg->little_endian_len) {
+		bits = cpu_to_le64(bits);
+		memcpy(pad + len_off, &bits, sizeof(bits));
+	} else {
+		bits = cpu_to_be64(bits);
+		memcpy(pad + len_off, &bits, sizeof(bits));
+	}
+
+	return pad_len;
+}
+
+static void sunxi_hash_fill_task(struct sunxi_ce_priv *ce,
+				 struct sunxi_hash_job *job,
+				 dma_addr_t iv,
+				 dma_addr_t src, size_t src_len,
+				 dma_addr_t pad, size_t pad_len,
+				 dma_addr_t result, size_t state_len)
+{
+	struct sunxi_ce_task *task = &job->task;
+	u32 total_len = src_len + pad_len;
+	u32 sg = 0;
+
+	memset(task, 0, sizeof(*task));
+
+	task->t_common_ctl = iv ? SUNXI_CE_HASH_IV_INPUT : 0;
+	if (iv)
+		task->t_iv = sunxi_ce_desc_dma_addr(ce, iv);
+	task->t_dlen = total_len * 8;
+
+	if (src_len) {
+		task->t_src[sg].addr = sunxi_ce_desc_dma_addr(ce, src);
+		task->t_src[sg].len = src_len / sizeof(u32);
+		sg++;
+	}
+	if (pad_len) {
+		task->t_src[sg].addr = sunxi_ce_desc_dma_addr(ce, pad);
+		task->t_src[sg].len = pad_len / sizeof(u32);
+	}
+
+	task->t_dst[0].addr = sunxi_ce_desc_dma_addr(ce, result);
+	task->t_dst[0].len = state_len / sizeof(u32);
+}
+
+static int sunxi_hash_run_chunk(struct sunxi_ce_priv *ce,
+				struct sunxi_ce_session *session,
+				struct sunxi_hash_job *job,
+				u32 method,
+				const void *src, size_t src_len, size_t pad_len,
+				const void *iv, size_t state_len)
+{
+	struct sunxi_ce_dma_buf result_dma = { };
+	struct sunxi_ce_dma_buf src_dma = { };
+	struct sunxi_ce_dma_buf pad_dma = { };
+	struct sunxi_ce_dma_buf iv_dma = { };
+	int ret;
+
+	if (!IS_ALIGNED(src_len, sizeof(u32)) ||
+	    !IS_ALIGNED(pad_len, sizeof(u32)) ||
+	    src_len > U32_MAX / 8 || pad_len > U32_MAX / 8 - src_len)
+		return -EINVAL;
+
+	ret = sunxi_ce_dma_map(ce, &src_dma, (void *)src, src_len,
+			       DMA_TO_DEVICE);
+	if (ret)
+		goto out_unmap;
+	ret = sunxi_ce_dma_map(ce, &pad_dma, job->pad, pad_len,
+			       DMA_TO_DEVICE);
+	if (ret)
+		goto out_unmap;
+	ret = sunxi_ce_dma_map(ce, &iv_dma, (void *)iv, iv ? state_len : 0,
+			       DMA_TO_DEVICE);
+	if (ret)
+		goto out_unmap;
+	ret = sunxi_ce_dma_map(ce, &result_dma, job->result,
+			       sizeof(job->result),
+			       DMA_FROM_DEVICE);
+	if (ret)
+		goto out_unmap;
+
+	sunxi_hash_fill_task(ce, job, iv_dma.dma, src_dma.dma,
+			     src_len, pad_dma.dma, pad_len, result_dma.dma,
+			     state_len);
+
+	ret = sunxi_ce_session_run_chain_or_close(session,
+						  SUNXI_CE_CHANNEL_HASH, method,
+						  &job->task, 1);
+
+out_unmap:
+	sunxi_ce_dma_unmap(&result_dma);
+	sunxi_ce_dma_unmap(&iv_dma);
+	sunxi_ce_dma_unmap(&pad_dma);
+	sunxi_ce_dma_unmap(&src_dma);
+
+	return ret;
+}
+
+static int sunxi_hash_run_stream(struct sunxi_ce_priv *ce,
+				 struct sunxi_hash_job *job,
+				 u32 method,
+				 const u8 *src, size_t src_len,
+				 size_t pad_len, size_t state_len,
+				 const void *initial_iv)
+{
+	struct sunxi_ce_session session;
+	const void *iv = initial_iv;
+	const void *chunk;
+	size_t chunk_size = SUNXI_CE_HASH_DIRECT_SIZE;
+	u8 *repack = NULL;
+	int ret;
+
+	if (src_len && !IS_ALIGNED((uintptr_t)src, sizeof(u32))) {
+		/* The padding buffer is idle during progressive updates. */
+		if (!pad_len && src_len <= sizeof(job->pad)) {
+			repack = job->pad;
+		} else {
+			chunk_size = SUNXI_CE_HASH_REPACK_SIZE;
+			/* Only a one-shot digest knows its final input size. */
+			if (pad_len && src_len < chunk_size)
+				chunk_size = src_len;
+			if (!job->repack)
+				job->repack = malloc_cache_aligned(chunk_size);
+			if (!job->repack)
+				return -ENOMEM;
+			repack = job->repack;
+		}
+	}
+
+	ret = sunxi_ce_session_begin(ce,
+				     SUNXI_CE_CHAN_MASK(SUNXI_CE_CHANNEL_HASH),
+				     &session);
+	if (ret)
+		return ret;
+
+	while (src_len > chunk_size) {
+		chunk = src;
+		if (repack) {
+			memcpy(repack, src, chunk_size);
+			chunk = repack;
+		}
+		ret = sunxi_hash_run_chunk(ce, &session, job, method, chunk,
+					   chunk_size, 0, iv, state_len);
+		if (ret)
+			goto out_close;
+
+		memcpy(job->state, job->result, state_len);
+		iv = job->state;
+		src += chunk_size;
+		src_len -= chunk_size;
+	}
+
+	chunk = src;
+	if (repack) {
+		memcpy(repack, src, src_len);
+		chunk = repack;
+	}
+	ret = sunxi_hash_run_chunk(ce, &session, job, method, chunk, src_len,
+				   pad_len, iv, state_len);
+out_close:
+	return sunxi_ce_session_close(&session, ret);
+}
+
+static int sunxi_hash_digest(struct udevice *dev, enum HASH_ALGO hash_algo,
+			     const void *ibuf, const uint32_t ilen, void *obuf)
+{
+	struct sunxi_ce_priv *ce = dev_get_priv(dev_get_parent(dev));
+	const struct sunxi_hash_alg *alg;
+	size_t src_len = ALIGN_DOWN(ilen, sizeof(u32));
+	size_t tail_len = ilen - src_len;
+	struct sunxi_hash_job *job;
+	const u8 *tail = ibuf;
+	size_t pad_len;
+	u8 digest_size, state_size;
+	u32 method;
+	int ret;
+
+	alg = sunxi_hash_get_alg(hash_algo);
+	if (!alg)
+		return -EOPNOTSUPP;
+	if ((!ibuf && ilen) || !obuf)
+		return -EINVAL;
+	if (ilen > UINTPTR_MAX - (uintptr_t)ibuf)
+		return -EOVERFLOW;
+	method = alg->method;
+	digest_size = alg->digest_size;
+	state_size = alg->state_size;
+
+	job = malloc_cache_aligned(sizeof(*job));
+	if (!job)
+		return -ENOMEM;
+	job->repack = NULL;
+
+	if (tail_len)
+		tail += src_len;
+
+	pad_len = sunxi_hash_pad(alg, job->pad, tail, tail_len, ilen);
+	ret = sunxi_hash_run_stream(ce, job, method, ibuf, src_len, pad_len,
+				    state_size, NULL);
+	if (ret)
+		goto out;
+
+	memcpy(obuf, job->result, digest_size);
+
+out:
+	free(job->repack);
+	free(job);
+
+	return ret;
+}
+
+static int sunxi_hash_process_blocks(struct sunxi_hash_ctx *ctx,
+				     const void *src, size_t len)
+{
+	struct sunxi_ce_priv *ce = dev_get_priv(dev_get_parent(ctx->dev));
+	struct sunxi_hash_job *job = &ctx->job;
+	int ret;
+
+	if (!len)
+		return 0;
+	if (!IS_ALIGNED(len, ctx->alg->block_size))
+		return -EINVAL;
+
+	ret = sunxi_hash_run_stream(ce, job, ctx->alg->method, src, len, 0,
+				    ctx->alg->state_size,
+				    ctx->state_valid ? ctx->state : NULL);
+	if (!ret) {
+		memcpy(ctx->state, job->result, ctx->alg->state_size);
+		ctx->state_valid = true;
+	}
+
+	return ret;
+}
+
+static int sunxi_hash_init(struct udevice *dev, enum HASH_ALGO algo,
+			   void **ctxp)
+{
+	const struct sunxi_hash_alg *alg;
+	struct sunxi_hash_ctx *ctx;
+
+	alg = sunxi_hash_get_alg(algo);
+	if (!alg)
+		return -EOPNOTSUPP;
+
+	ctx = memalign(ARCH_DMA_MINALIGN, sizeof(*ctx));
+	if (!ctx)
+		return -ENOMEM;
+
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->dev = dev;
+	ctx->alg = alg;
+	*ctxp = ctx;
+
+	return 0;
+}
+
+static int sunxi_hash_update(struct udevice *dev, void *data,
+			     const void *ibuf, u32 ilen)
+{
+	struct sunxi_hash_ctx *ctx = data;
+	const u8 *src = ibuf;
+	size_t block_size = ctx->alg->block_size;
+	size_t process_len;
+	size_t fill;
+	u64 total_len;
+	int ret;
+
+	if ((!ibuf && ilen) || ctx->dev != dev)
+		return -EINVAL;
+	if (ctx->total_len > U64_MAX - ilen)
+		return -EOVERFLOW;
+	total_len = ctx->total_len + ilen;
+
+	if (ctx->tail_len) {
+		fill = block_size - ctx->tail_len;
+		if (ilen < fill) {
+			memcpy(ctx->tail + ctx->tail_len, src, ilen);
+			ctx->tail_len += ilen;
+			ctx->total_len = total_len;
+			return 0;
+		}
+
+		memcpy(ctx->tail + ctx->tail_len, src, fill);
+		ret = sunxi_hash_process_blocks(ctx, ctx->tail, block_size);
+		if (ret)
+			return ret;
+		ctx->tail_len = 0;
+		src += fill;
+		ilen -= fill;
+	}
+
+	process_len = ALIGN_DOWN(ilen, block_size);
+	if (process_len) {
+		ret = sunxi_hash_process_blocks(ctx, src, process_len);
+		if (ret)
+			return ret;
+		src += process_len;
+		ilen -= process_len;
+	}
+
+	if (ilen) {
+		memcpy(ctx->tail, src, ilen);
+		ctx->tail_len = ilen;
+	}
+	ctx->total_len = total_len;
+
+	return 0;
+}
+
+static int sunxi_hash_abort(struct udevice *dev, void *data)
+{
+	struct sunxi_hash_ctx *ctx = data;
+	int ret = ctx->dev == dev ? 0 : -EINVAL;
+
+	free(ctx->job.repack);
+	free(ctx);
+
+	return ret;
+}
+
+static int sunxi_hash_finish(struct udevice *dev, void *data, void *obuf)
+{
+	struct sunxi_hash_ctx *ctx = data;
+	struct sunxi_ce_priv *ce = dev_get_priv(dev_get_parent(dev));
+	struct sunxi_hash_job *job = &ctx->job;
+	size_t pad_len;
+	int ret;
+
+	if (!obuf || ctx->dev != dev) {
+		ret = -EINVAL;
+		goto out_free_ctx;
+	}
+
+	pad_len = sunxi_hash_pad(ctx->alg, job->pad, ctx->tail,
+				 ctx->tail_len, ctx->total_len);
+	ret = sunxi_hash_run_stream(ce, job, ctx->alg->method, NULL, 0,
+				    pad_len, ctx->alg->state_size,
+				    ctx->state_valid ? ctx->state : NULL);
+	if (!ret)
+		memcpy(obuf, job->result, ctx->alg->digest_size);
+
+out_free_ctx:
+	sunxi_hash_abort(dev, ctx);
+
+	return ret;
+}
+
+static int sunxi_hash_digest_wd(struct udevice *dev, enum HASH_ALGO algo,
+				const void *ibuf, const uint32_t ilen,
+				void *obuf, uint32_t chunk_sz)
+{
+	return sunxi_hash_digest(dev, algo, ibuf, ilen, obuf);
+}
+
+static const struct hash_ops sunxi_hash_ops = {
+	.hash_init = sunxi_hash_init,
+	.hash_update = sunxi_hash_update,
+	.hash_finish = sunxi_hash_finish,
+	.hash_abort = sunxi_hash_abort,
+	.hash_digest = sunxi_hash_digest,
+	.hash_digest_wd = sunxi_hash_digest_wd,
+};
+
+U_BOOT_DRIVER(sun8i_ce_hash) = {
+	.name = "sun8i-ce-hash",
+	.id = UCLASS_HASH,
+	.ops = &sunxi_hash_ops,
+	.flags = DM_FLAG_PRE_RELOC,
+};
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index d5b7edd357d..b7bb899c5f0 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -21,6 +21,11 @@
 #define SUNXI_CE_COMM_INT		BIT(31)
 #define SUNXI_CE_METHOD_AES		0
 #define SUNXI_CE_METHOD_RAES		0x30
+#define SUNXI_CE_METHOD_MD5		16
+#define SUNXI_CE_METHOD_SHA1		17
+#define SUNXI_CE_METHOD_SHA256		19
+#define SUNXI_CE_METHOD_SHA384		20
+#define SUNXI_CE_METHOD_SHA512		21
 #define SUNXI_CE_METHOD_ECC		33
 #define SUNXI_CE_ECC_OP_VERIFY		7
 #define SUNXI_CE_ECC_OP_SHIFT		16

-- 
2.53.0

