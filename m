Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7019C606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YkyCw8I5;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZOh/err1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 48BD040C87;
	Wed,  9 Dec 2026 20:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WkAcxfml27-e; Wed,  9 Dec 2026 20:23:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EC7BD40CF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847819;
	b=Gmk+v/ayALaetNFlxU5dXubY2VdCLlkYNgO8gMwraFP/7rqLJtfQ2bewYin+x9ABjfVu
	 NlcmBAZaCwkQEwZ0yq7mIxIV+TlfMw/377kEEmXdNekTzOAwl5Dv0XQFNJwOZmy3eH7LA
	 kk8tyMk/zFfsYknxsn6vsqY0FowYPZN6eHZtKhAWYw5nVW9rbtPLbclOlArUtX7lIWac8
	 KywvSRtu0oebxF3DMPlfhOPctNnJYxA+p+3ECGXYZQSKiA4loYFsEAiL2lMl6vqXqmrHw
	 XDsKmXwTF6ZZriSTDU1TL7E1Hu1T/uTt+BuJnWczJvsdrH4Ul2SI9igy60TflxWoGRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847819;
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
	bh=Wa6iy0ims5NHkxnw1hohz6loE97U/zZY5T5dQiMqPl0=;
	b=micSRGeHT8Vv6PVSXeNICB3EUdicyh3Hpom9VBTMoy0YRS5yikSnTEbfBdqjkuuF0NK9
	 s9IvPUDPZGXpvmjoe0pUTssWCEC9A26HZRxEc842/zIJL4OFkTjyphh1pRZB+6QlUVbrV
	 wv6Bdd+H4QHCUh7VM6vTzR8FsAjNeCOMH0vcWdKb3SNjy3W85eleqTcPdDVhG3ioi1rVK
	 Gn6OeNUCc6WFuVCfbNc1KBmCN4cu15513PKtnbaFsXw79hj8v/B8oJebHjmpdKL+Nen00
	 s99ECqJ4Wv3w5rVP9S6FeM/6aAvf73eb7eI5WpjDt5cmCwwBrxhTuUkkbd/fnQm5Ttw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847819;
	bh=Wa6iy0ims5NHkxnw1hohz6loE97U/zZY5T5dQiMqPl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YkyCw8I5x+sQsyuL+yI9OYX9iStHo2zeEU51XxniFmRHErR9qX81tDTAin52+bYC2
	 FqCUphZz8ubrllDHQ8R36SriHQYAdan+Tusk7eKUjXoqFrjq5NO6sfmMkLRyLa2YL2
	 L+Wj54x8DTLHPibdG3Jb+fSS88zTtCc8Utt4r5c0AuvknPaqHy1L2mUZwTqMV/0pMY
	 dt1dsQmieOWU19e+i5mL4VMAJnszoiJ9Mz1UZCuATQzTDvD1pHbkl5OwLKA2ABeNvP
	 odBRu1iLiTzSd9KuU5iY22p7V07yzuWTVG0EoCwULMkYcP6NsG5129qYZ/Y4g2BSZB
	 a8ZqoN+OccJrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC7BD40CF9;
	Wed,  9 Dec 2026 20:23:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 096FA25E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E3F5860DCE
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aB9UC6psXWuS for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0E5E660ACD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=ZOh/err1
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0E5E660ACD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:30 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so956929f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847809; x=1797452609;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wa6iy0ims5NHkxnw1hohz6loE97U/zZY5T5dQiMqPl0=;
 b=ZOh/err1hd8UcPbmAl9TteWq/eTta7KUE3Fn5hSJ8j2JpKhxBg4fAFw0//Bcfzt0E8
 etE+x8fW1RxwJR2Om7bB110IMvz/qUg6OQRVdpkNRE7FlC3WXu0F0NkaR0wMu6dj0w81
 nA7eV+toNIATQviM38yt3xYPlCt2pHMz4lsXAv4S9bazMcqo4BJO0Qq/m5R68yw48w0d
 Ta+XqqrHtebt0M5RWU3hO9BpqaaKLwANhwVfYU1ZiHsoLU83JlAohNUOHflZv2VRzqga
 G+anz4K+bhWbIDm65h6Pjz9Q9EQydBTbCYxuxRxKCHMrbpQbc6VN3l9qITvZrO2yHdTf
 nKUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847809; x=1797452609;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wa6iy0ims5NHkxnw1hohz6loE97U/zZY5T5dQiMqPl0=;
 b=If4sg3FcsUaD3ecNYT2O0sYpK3J+KELfEj1Vf+hrS8ez80/sSb0SUZwMgbYJy0nrFx
 fbrU0aJuexSqYTPM5h9I+6J+BateqewE1CEYHfffcbuX8rBiuKn8gPLYq5i8m73abH9B
 HV7Jd16jDfeynF44wcmRvs19zon6FR9FvxjrBCdgC9nGqpZLml+zO6TVkTYtAgCFScH3
 o+KYnQilCKKA+l+9773zOWeGs6aHWEozQ7BMkgbx4CZr/ECFBq1xKXWQa8PPv1QKgpq0
 H+jMrpCy2yxp3+u1RYgoTZ+N1VgtW+ieBIO4zGWl328cELWnLm5oBua2L3nkWI2YexHC
 pTiA==
X-Forwarded-Encrypted: i=1;
 AL+hErEiSGWLaED7MI2MrpBeYn6jUR9Yhf6nCQUWU51dgX86yH9Mzfxd8o8suDya+uV9LWrK1iWRJ7Y=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z92+9FGth+GtViN/3aXQPTnCAnRmhO7ClRq5vmG10NUIKMeFe2G
 a+kvQHjOQDn8yOCpr8MdmYRTQDpqj3Yph+wJc+6rdx8OImfDhZ4ET6pvee48XsFo+uxmVt9Zvse
 ytiDc0XgfXg==
X-Gm-Gg: AZFdTZdm77BEjnD6N08AGB8aru2QhBtcvVp1VN2qpzqgYlyJKdECQ4QXuwqQUk1RJbi
 Kfke2nw8SPbG6JYvOhPmN6qF7p5ZSSPEKCaiFuwdN8mWVdiOu1nm8pwCOIkIrNwLnSCplYUuRTD
 Nqc26jkZ/hpX1pa2kEvLk6O+jqzYDlgY/jeC77NeAWGZx5QS7ThMp1U2TPYqgwFv0IEwsTpFdiw
 nKljao9dxHCoOfHfjeMBj+nKS8enGbL36QKr+DhiWSyUnslpyeoe+fB92Jf1nQXa8LM2bWkjrwJ
 G5HCqDro+NT/f1YhcL6KfUFdkEA5T3hnVZXpRDjkCnTxWi5yTdQU/GQYUbVzEXfYYZrITJyRELJ
 UdR/5InD5sFsb2ukZL7N5U9e/L1JifL1SGutr+0ELmt6D647DAU74txRXtm6ccBZaTKpq4eUrbp
 351BVO1pRkYyOa3QZH3IphE+fsmyIIUlGuyTlhSqEuc//XbW6+MgIqDbHWcGPMaAP7FeRhRronP
 dF9s/IU4T4PnAtf3/UPjDsg8nCzVj8Bn32IfbePt0fJjBB9wnqLxE8gi//oTgZx5FqYpnrJ+nEl
 n62JyM8NTCvFbncAi+TprV5tma1XR18Zw2v8e1ZXTxM12M8vVZ9+IylW
X-Received: by 2002:a05:600c:8184:b0:4bb:d46d:a400 with SMTP id
 5b1f17b1804b1-4bc0ed277d4mr69207665e9.25.1796847809139; 
 Wed, 09 Dec 2026 12:23:29 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:28 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:13 +0000
Subject: [PATCH v3 05/11] clk: move fixed clocks to clk/basic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-5-ed8c4cf6fe1f@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2077;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=993fmAjtWkh7wGK9+BZgCHHVmBir5BbTSrka8d7wsvw=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi3HeJCF81iqVzw8mSj/kW01l++zx7nRPQV5
 EoQObm26E6JAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4txsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLZkvA/+PPbz43m0A+IjUItXvzd5nrIQVjXWUja
 9DtcHHoHZwuynSuZ/abPqqzEUuaA943Ey/mlf0VoBHrWTWEWjJzhF8G/cW5dU4PerisLMSpZZv0
 dWkU+lOYd/R2StBwH13hOebmTfsGymfLM5w1CCAV5aazt2GQk/TMtin4xIYG6YoU2EuWlglGXuK
 2frUHGS/bBJfUWr4VLkjAhIVPNtRwaiQVRnYP7LtzqySRqiC1S001muq/daOWpwN0E8sps3ecBT
 m3E9Nf1aay7LEJEqiBnrfuDN1QRSb0evdv/s3tjypIxKL7Kha3IgLyJqY9H54RkepzG2EzvUzCt
 r5Dy5E/E1x2Yor5bHXxwjxCr0Ug61PoRHG7Q7Pk5+1yvxTDtOe6Uv1+XJYHKJH9grDfAvH6iL/d
 OjRiqp7P0P1ckd6VUl4zVuDd99MPlf/kBYXsaHfRUhSoiRrhYRe2LZoQ4jV3C456UaSxyBWtuK8
 ViDWEwcSCUORvCluhEeioWbJv2AGQz2N+LZMpJ0u3QHAr4GnyAv8gRsYtcLI+76MiqCEB8wSsyA
 YvJxqMtSEQqrzeKGjuKK4HcODajwv2LKCBystJ97loTUv4hH4LfuczdOfW3/EnkUQIp0ZVvBPqs
 GE92UXpV3z9khbRqB+3H0e7CHiEaG4tiLbsMHO/da87V97wW3WMg=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux CCF has incompatible implementations of fixed-rate/fixed-factor
clocks, move the U-Boot versions of these drivers to clk/basic so that
they can be skipped when building the full CCF. There is no functional
change, they are still built exactly as before.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 drivers/clk/Makefile                       | 5 +++--
 drivers/clk/basic/Makefile                 | 7 +++++++
 drivers/clk/{ => basic}/clk_fixed_factor.c | 0
 drivers/clk/{ => basic}/clk_fixed_rate.c   | 0
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 0f00177c3299..30a51b1cf116 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -4,16 +4,17 @@
 # Wolfgang Denk, DENX Software Engineering, wd@denx.de.
 #
 
 obj-$(CONFIG_$(PHASE_)CLK) += clk-uclass.o
-obj-$(CONFIG_$(PHASE_)CLK) += clk_fixed_rate.o
-obj-$(CONFIG_$(PHASE_)CLK) += clk_fixed_factor.o
 obj-$(CONFIG_$(PHASE_)CLK_GPIO) += clk-gpio.o
 obj-$(CONFIG_$(PHASE_)CLK_STUB) += clk-stub.o
 
 # U-Boot/IMX "micro" CCF port
 obj-$(CONFIG_$(PHASE_)CLK_CCF) += uccf/
 
+# U-Boot basic fixed clocks
+obj-y += basic/
+
 obj-y += adi/
 obj-y += airoha/
 obj-y += analogbits/
 obj-$(CONFIG_MACH_IMX) += imx/
diff --git a/drivers/clk/basic/Makefile b/drivers/clk/basic/Makefile
new file mode 100644
index 000000000000..4cf9469d2312
--- /dev/null
+++ b/drivers/clk/basic/Makefile
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright (c) 2026 Linaro Ltd.
+#
+
+obj-$(CONFIG_$(PHASE_)CLK) += clk_fixed_rate.o
+obj-$(CONFIG_$(PHASE_)CLK) += clk_fixed_factor.o
diff --git a/drivers/clk/clk_fixed_factor.c b/drivers/clk/basic/clk_fixed_factor.c
similarity index 100%
rename from drivers/clk/clk_fixed_factor.c
rename to drivers/clk/basic/clk_fixed_factor.c
diff --git a/drivers/clk/clk_fixed_rate.c b/drivers/clk/basic/clk_fixed_rate.c
similarity index 100%
rename from drivers/clk/clk_fixed_rate.c
rename to drivers/clk/basic/clk_fixed_rate.c

-- 
2.56.1

