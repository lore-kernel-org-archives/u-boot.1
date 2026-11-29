Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0D1606A331
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 12:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=myNl3WUP;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A3sJ+nUp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6768D405B3;
	Sun, 29 Nov 2026 12:22:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eQbCPWUwYZSy; Sun, 29 Nov 2026 12:22:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B1035405C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795954929;
	b=ZViednbvDTei7rp53rYMmUBEpTmXBiBdjfuFk6ZS+F5no9z3EKC5+74TolHUhT0iKCiS
	 x3uzkbki3ODGbrjOgHbx+X9eUH9kq55NJp9++rE/TLGN2g277wbfhkHsb7ISZ2Yiks5cv
	 cakJGxm/NMl1sxgQIB8cyVkYDtFf/RZNCnS2GQbS2bAdX4iKk5SG3oegQpDY3wERFVTB4
	 Rgz/eRtMaoRy5Yjeoa1uGCRaKZhgOsXADuQS1Upv8WRdI4oXAqYK2bjYpDtYRhPMV4E34
	 7b1OzJlE7xhWLg3r9bv6P39KmE4/aISSPIIals/ItXr1IXZStePoKR4tDgcUD8pcj9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795954929;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Sbby9D+YOUDkEWWIn3KJ5k/vXxh733cKeYHMheyoVXo=;
	b=dzBtdTJi2aw1wemLATNhPCxcfEB37S6VCjXrnXNbsO0lEMo/qE5tH+uUtFuB4SjMMTUH
	 p/D5TCLCekV21BG9Y/rU+vM5JiaMG7rPQzZCquGZqk/KxgQhpEDBdaHLJLru6zLyfb7jz
	 P/zL75dOpg8YCMdoDN6ZP6Xl6ILp8xnvejFzEzqBw+IOUlYGXN05jfNbVXYYc3+dJCWtR
	 Rm3Mhf+7L6Xqb3kz23+1dEiIHaoE3DtFhI4N7BnC6JPAxU89tOnZ65+t7+FFUYI2GeAMx
	 C66jUZFWNrcEvksDgQMODAin7MewpMFLXaBVomCZVo8OzAbnLR2G8ESk5EHbdI7Dldw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A3sJ+nUp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795954929;
	bh=Sbby9D+YOUDkEWWIn3KJ5k/vXxh733cKeYHMheyoVXo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=myNl3WUPKTuab5qWtc66Sc5ITStIsMFSCVC2NVSx6ZNhKkLGVAXBXB6OpTLuD0AlB
	 aU/I+/q8KPE3yaKVAreLB6MJJbyO8RME9eOgq/i2at/Hi9a4j08LI+5SCB27mprdYK
	 SmpdmoS1w+nXfPBhegucUEpoZwNRE8SoZUhwNxTvAQKFbi/yIWnxK/7o+0/3OcMkev
	 z/esLSFENK1QOAHtGXTOacHdE20vqKXO2tmDQSIHlzHqz2I+l1jdO6ACNzbeJdpEcU
	 gq4RGUWzKyyxV8pCUowhnuLFOhuhh5JK4wWNfld4dlseS4za8Uwplqa0GYVTrgf2+P
	 4ZUO9dZAb0g5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1035405C0;
	Sun, 29 Nov 2026 12:22:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 07481373
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:22:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 04ED0405B3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:22:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m-3o_H2fodJb for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 12:22:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2AE56404C9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=A3sJ+nUp
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2AE56404C9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:22:06 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so76947865e9.3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1795954925; x=1796559725;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Sbby9D+YOUDkEWWIn3KJ5k/vXxh733cKeYHMheyoVXo=;
 b=A3sJ+nUpJsYLGm3S8b5v7WXtEHnO8m6+eSBRECK1amCFSHNHRIOGtHpewoaI82e9hl
 3654tT5PC7rWTQrd0vfs93FEZ2qExMTR4ykHTmgBb92XD/s4PPAIYLMC5d1lgWqkOFwB
 qMiqUi9L3SogbVNss+fgxioLA+X5SMxgF0y5Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795954925; x=1796559725;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sbby9D+YOUDkEWWIn3KJ5k/vXxh733cKeYHMheyoVXo=;
 b=i+qRf4Te+F4a4gUHSoFR/BVIUElyp6T1yoOyiotjpAlDKMVhmIwldL4omE+Q2FpRlZ
 hj+Skmy8i8hGo7OgONOE4yT8G3LdR8zLhWEQAB0sP4w6/RQseoyvAV57fDoslOuJjbwh
 +9NesJhWmyoMqnQXgFmZJT+YFOw03oEATd30vMTX3V33ll2Xy7QCwe/86vt1J6eiyyyW
 hQpbhg487tFXw3GdiYN0d2C1/XwGqDEv/g3as+HX43lUDKakFwUucICnUJkAbZB7rHgY
 8xRcj8Ufy0K3hcxhOJhGzPuwQ9ygfX9afHwETYS2xieEvUURgo2KWzLbA7We5RlvAbDJ
 c10w==
X-Forwarded-Encrypted: i=1;
 AL+hErEZ78S+4YNzYgiXFGcdkzy9kVFH0gegDKkNxRmDYGPeqN10JJxsSvXSlhe/JlPEGSkE1UEnQZI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/pxZkI5jnEFKVmX3gDpcMzvp/I93qyfsJbGRelpHX+aPQWlDsB
 kSameaFnM2whGHCuUoXDIeRoZhk0iWMcptz0veMd+WbOeZPgCDdJVxtOMM02fLz7YXA=
X-Gm-Gg: AZFdTZfvzJRvjB1Jujdgv/LZHF7lYHvHRog/s50rnsF5N5Ti+uA8esMOQgklT88ZCct
 Se51UmeOck9ZEYfG5x3HNzHgLBjIepvgNX7wwyKP2cDXs6Qz8yuhGgeXh23j0unpZ+7Ykjwy6Vk
 BeC5DS68y+56zmn6tOg/lswVAXJN2XR0bAfN6M0QerL1rUg0TAvExui0vgbrik9QTkMu409WMqA
 qCQ3rE2CDqnR3gkZThRzSe+nOFJC7l5MXekeOg2KX8qFDl8T1po+3Wpy2pR8eJCxRPa84GrzKgL
 FVTSDP+A9+rN2XdYKXG7PcmCmqBd003FUSZ9wT3KcmnQeyKFzqr7k21RbCYL7iyCE86aQjvGclL
 3dNenZFhQiy3aK4Z3y7yUWiiVrIaA0kG84WYog/zHRqVusJ7A6o9kiLsomnH3oLyornTAhtegXw
 NoGYYIw1m0/X9lvecRXbfBZM52GgAW0UvrfjYhICwYFln5pXTBCXgTXdEUtnUiDeI6wUv/kIRIl
 7LaHEwujgRqFlKoMlq+qRZs2fY6qI7k+Xa3sOzWCL7dcHSQr3XrK9FNFRSKd7f77hjGICkYIvAa
 7HD666Ot7jhC5jexSJoaG/+KikUT6Ch3dxVHwe8zonkZwvNHz9dyFUcjQLpbsGdQEnYKht64+n/
 Ik6KQKx0kZiJYF00INhkpnQXWmMt9J5N22hBvbW3JCnQDr9ajYKX6p6fLxv5z7qE4jgMUy3sX4q
 vb8x+58S9dDvr8U47BO7MGWXFjfA==
X-Received: by 2002:a05:600c:6218:b0:4a0:1b14:e283 with SMTP id
 5b1f17b1804b1-4bb887c341dmr611207245e9.1.1795954924988; 
 Sun, 29 Nov 2026 04:22:04 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1527308395e9.4.2026.11.29.04.22.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 04:22:04 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Fabio Estevam <festevam@gmail.com>,
	Stefano Babic <sbabic@nabladev.com>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH next] arm64: dts: imx8mp-icore-mx8mp-edimm2.2: merge
 reg_usdhc2_vmmc nodes
Date: Sun, 29 Nov 2026 13:21:54 +0100
Message-ID: <20261129122200.2496973-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Merge the two consecutive reg_usdhc2_vmmc nodes into one and fix a
typo in the copyright notice. No functional change.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi b/arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi
index 13e1070c28e9..664bb1e94a06 100644
--- a/arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi
+++ b/arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 /*
  * Copyright 2019 NXP
- * Copyright (c) 2020 Amarula Solutons(India)
+ * Copyright (c) 2020 Amarula Solutions(India)
  */
 
 #include "imx8mp-u-boot.dtsi"
@@ -14,12 +14,9 @@
 	};
 };
 
-&reg_usdhc2_vmmc {
-	u-boot,off-on-delay-us = <20000>;
-};
-
 &reg_usdhc2_vmmc {
 	bootph-pre-ram;
+	u-boot,off-on-delay-us = <20000>;
 };
 
 &pca9450 {
---
base-commit: 8e939402ab242b02e50cea8b98c51cb4c51546fc
branch: imx8mp-icore-edimm2.2-u-boot-dtsi-cleanup

-- 
2.43.0

