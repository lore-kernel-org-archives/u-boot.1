Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1949F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lrkQfWf4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9qy/zKT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E537460B8C;
	Thu, 17 Dec 2026 22:25:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rRD7-hqLHJ59; Thu, 17 Dec 2026 22:25:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 186D660F92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546358;
	b=UcmxHvl9Fy+ZKF6QmMw4Py+GbUfjffytbct3bDyne1DdB1Jc4YkFApmIGGo4SWoqn2Mx
	 We5A4u+2A6AS3CfXaA/9Gzpad7Xj0zCnK/uZz/68XK404/m9Y8BAeRDa/cnLAIyrVaMjI
	 Jl79VfE21SnqMypgNyI2y6NPGarS+crXrK97L68JcWxUb2XFztvKon399tlnBOkGdUJuk
	 JoqKuW9Q7mVHbuHtx9cU6bH8VNOP9DwkPSsnmAQpzS9M/pjxg7BF/W857mAEVGwYU3XNK
	 w1B/hqLYd9nAK+8MqOsdLJQykYMSALWIwNeVAJJSOeX/d/9sr3roM6nmpWwCnne+sBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nO6nNGveYe0z5pXHHbUjP3xHz90McGqur30xmY6RhJw=;
	b=tWTWukxPowZx+MxJE3eCWEG/IkCrgh+uobWiBdLI37BVFxxcRaWf6acxmOuTJi11K3hF
	 Cq/PYeSXLIZ1iEpECxsgBJAl0CHwySmSSgfEhXQBqWKgIcaSV/1JhXWlmlBFG5fpGjjTh
	 6OInL7uCd3zawk1KP5GyOr6lRfhlXHGmpLCdUdka4NuapMEbuhaFoGLZUzvLjAbujNgHs
	 o/V+jtO6EZQ9eJewuwwMq4ZShRRQtAGwudKb6K0ykS8SaTCInD5wMkFEUav9GL3g1srmb
	 5mcIPXQx6sx+1uBzRpndrx+fOG1rQPJLopzxvPtIcbdwIf6lwo2JpGm6Cq5/3eSFxHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546358;
	bh=nO6nNGveYe0z5pXHHbUjP3xHz90McGqur30xmY6RhJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lrkQfWf4t0IAr3MbALzbKvES7eRyvctStHV7hlEltO3lmpBzU5nUSyLtfYI45/4k1
	 xnfMfWgW0yvV8f1WS1iBuBaSd8tcjjBUPjkccOwarOxp7CaU4lVpSH0pl+NIeHwEaD
	 BUC5aAKno5vXpq58ERmjBZIcnXFwqyES4C2d9jI7kbtPhdaZDay2WXS0cLVHEbVT/O
	 fVkxdD3FUqUIQx1v/joarNUJgiO5mcUvEieOtz1RftnTxLxUFgybxlLZxcv+Ub6AyT
	 zsOStrAgUWFYc+2De372/qyriYWyyI0yCAVXgx21VPqNm5FsrrfxxdMeQHMQpBlIl2
	 OrZNbrVRnW5og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 186D660F92;
	Thu, 17 Dec 2026 22:25:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A11802B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 83E1582259
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aNjGYT5i9Aq2 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:25:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C51BE82252
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72f; helo=mail-qk1-x72f.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=X9qy/zKT
Received: from mail-qk1-x72f.google.com (mail-qk1-x72f.google.com
 [IPv6:2607:f8b0:4864:20::72f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C51BE82252
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:55 +0000 (UTC)
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-94c71ef500aso95434085a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546354; x=1798151154;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nO6nNGveYe0z5pXHHbUjP3xHz90McGqur30xmY6RhJw=;
 b=X9qy/zKT2zGHSzOBi+oZvosGzHVm2gtAWI0dLz8YoSy1dN0DU9y6CdNRZ/qHhhOA9J
 bSFfSP6BtBgDlCku6tKYBEx2vaL8ESRft0WvJLE4diDqwjJjgKt5wfaUoQfXBWwO9v21
 nI1GNMau4j018Vpb250WsnKaBOgx7ya/5KJea+4dpsT7IqTQfW5HXvl8CQlzBXT2n/XL
 d9xGmw5S+/YeDf6sS5Z+/LSGnAIujFn1MfQdkKMzHnPIjCDcG0Z5U6gAePfiDrlrRbb3
 ZxN4hGiReVYK/hRnOMHSOMXaBrzRSGBt0oenLI5GpbgLS0K/vWHAZ39SBJ9YgauFQT6k
 CBAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546354; x=1798151154;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nO6nNGveYe0z5pXHHbUjP3xHz90McGqur30xmY6RhJw=;
 b=KILuRvtWL0sYnDzo/eQ/XZd2D+AwCs+imE21RnU7h2LCMqfzxAFUM4UhjX5mA1xBUr
 c01ahHG3M7XlJ07sdZSyXP7dE6NlBO1cKy8S6MfYpNqtj64kqKXtuYJMm/jW8r5c5k67
 a5IDFkJiLX/cz2c68tM4abvtAs5UWvKbS449Z6jaLkXLrsNXzYgSZog2nAXgCopst+Ud
 FYs/d72B0pND7r73iMDfHTPoOYy8Xkm7RLNmbihIsjd5a9TZ5zBg7yNkrvs19xBlyGNj
 Z2x5rMjIImTObmm3AvcyjV+RwKAIOBUT6R6ZuepaxDLa3KOiibumQu1/UWsBp9gAbY+/
 0juQ==
X-Gm-Message-State: AB4q+uGMi+P7Nlchy5CxVadKyXwBIa6JWT96U9lMJFKiZJ1wrpWeq4WI
 L4wjfcJX8xCVcqn99QLxpS0rWaNIUIGt+ITNcYQRXcKN5vSrIeZi7Od5y8Eftw==
X-Gm-Gg: AZFdTZeno4AJWtEElobouBMsbfV9k5t63M+URSWjr/SmShcLbthv7tOJ5Qu7lfXkTKg
 gt9rTUYhbqP0VeAm/VSe9uw72Elw3KVJ73t4kN2guh6+31EoAsdL7osU0ieiVq/qn7Inx5p/FdE
 AA3ra8k04egX/MKvDgRXu5w5ePJZbpZ/9lS+jwQ1WFvuZ5cVEPM3Y6WMWbM7aiDAJBVvx6ex+8t
 PMHEEf542myXzv/HSmXmdUz8UaXqs60zCzC4fEb2SiU2j01DXsNCTtOVfsCkJj6nkHT+HKHuC3U
 4sY83vQLfFmAybOUb6Gx3I36Yxsxdzzcp56XXpmp8Stk5L4m8Nu/DTlhbXoo894hR/9ailCRb0m
 OwTJun/XqCjqWyM1HPPzPBUW7P4CjM2SiV7kQZBG5nTYssQTMhcfoWr8fASX6feUUqUJ4g6hSrC
 m6+p48Cg1/JZmTqusaS5fdxvuOYF7aYGHfz/xejNABs6Sr/oIRf5ewtOmM9rxNqOq179GLh9UMY
 snhkaDC2SzWXp18CE0l+uMuB1LDagwkZ1iJyIv5ZCXquaHKuNk2IvdIZh0cV3QYsTX/OBsi9CIO
 6Kp6Nvu9HPkLvjTnYCeWke7bTCVN5ekBcK4JETkolMGIu1AS+ZZ+myp0ACOovS+UiGAlR7kjA9m
 lYDf3/ikvNqRJExQ=
X-Received: by 2002:a05:620a:a813:b0:947:920d:3408 with SMTP id
 af79cd13be357-94f11d05093mr522025885a.46.1797546354334; 
 Thu, 17 Dec 2026 14:25:54 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.25.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:25:54 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>
Subject: [PATCH 03/25] kbuild: Select MbedTLS include paths per boot phase
Date: Thu, 17 Dec 2026 17:24:00 -0500
Message-Id: <20261217222424.834621-4-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217222424.834621-1-raymondmaoca@gmail.com>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The main image and xPL may use different crypto backends. Re-evaluate
the include flags after determining the phase so that an xPL build can
use MbedTLS even when the main image uses native hashing.

Pass both configuration headers to the compiler. Search the U-Boot
hash overrides before the built-in TF-PSA-Crypto headers only when
the current phase selects alternate hashing.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 Makefile             | 14 ++------------
 scripts/Kbuild.uboot | 12 ++++++++++++
 scripts/Makefile.xpl |  4 +++-
 3 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/Makefile b/Makefile
index b7e0cf5dc12..859133bad8f 100644
--- a/Makefile
+++ b/Makefile
@@ -513,12 +513,7 @@ USERINCLUDE    := \
 UBOOTINCLUDE    := \
 	-Iinclude \
 	$(if $(building_out_of_srctree), -I$(srctree)/include) \
-	$(if $(CONFIG_$(XPL_)MBEDTLS_LIB), \
-		"-DMBEDTLS_CONFIG_FILE=\"mbedtls_def_config.h\"" \
-		-I$(srctree)/lib/mbedtls \
-		-I$(srctree)/lib/mbedtls/port \
-		-I$(srctree)/lib/mbedtls/external/mbedtls \
-		-I$(srctree)/lib/mbedtls/external/mbedtls/include) \
+	$(mbedtls-includes) \
 	$(if $(CONFIG_$(PHASE_)SYS_THUMB_BUILD), \
 		$(if $(CONFIG_HAS_THUMB2), \
 			$(if $(CONFIG_CPU_V7M_V8M), \
@@ -1047,12 +1042,7 @@ KBUILD_HOSTCFLAGS += $(if $(CONFIG_TOOLS_DEBUG),-g)
 UBOOTINCLUDE    := \
 	-Iinclude \
 	$(if $(building_out_of_srctree), -I$(srctree)/include) \
-	$(if $(CONFIG_$(XPL_)MBEDTLS_LIB), \
-		"-DMBEDTLS_CONFIG_FILE=\"mbedtls_def_config.h\"" \
-		-I$(srctree)/lib/mbedtls \
-		-I$(srctree)/lib/mbedtls/port \
-		-I$(srctree)/lib/mbedtls/external/mbedtls \
-		-I$(srctree)/lib/mbedtls/external/mbedtls/include) \
+	$(mbedtls-includes) \
 	$(if $(CONFIG_$(PHASE_)SYS_THUMB_BUILD), \
 		$(if $(CONFIG_HAS_THUMB2), \
 			$(if $(CONFIG_CPU_V7M_V8M), \
diff --git a/scripts/Kbuild.uboot b/scripts/Kbuild.uboot
index 398062970ab..c66c18e389c 100644
--- a/scripts/Kbuild.uboot
+++ b/scripts/Kbuild.uboot
@@ -4,6 +4,18 @@
 
 include $(srctree)/scripts/Kbuild.include
 
+# Evaluate the crypto configuration separately for each boot phase.
+mbedtls-includes = $(if $(CONFIG_$(PHASE_)MBEDTLS_LIB), \
+	"-DMBEDTLS_CONFIG_FILE=\"mbedtls_def_config.h\"" \
+	"-DTF_PSA_CRYPTO_CONFIG_FILE=\"crypto_def_config.h\"" \
+	-I$(srctree)/lib/mbedtls/external/mbedtls/tf-psa-crypto/include \
+	$(if $(CONFIG_$(PHASE_)MBEDTLS_LIB_HASHING_ALT),-I$(srctree)/lib/mbedtls/port/alt) \
+	-I$(srctree)/lib/mbedtls/external/mbedtls/tf-psa-crypto/drivers/builtin/include \
+	-I$(srctree)/lib/mbedtls \
+	-I$(srctree)/lib/mbedtls/port \
+	-I$(srctree)/lib/mbedtls/external/mbedtls \
+	-I$(srctree)/lib/mbedtls/external/mbedtls/include)
+
 # Prefix -I with $(srctree) if it is not an absolute path.
 # skip if -I has no parameter
 addtree = $(if $(patsubst -I%,%,$(1)), \
diff --git a/scripts/Makefile.xpl b/scripts/Makefile.xpl
index 77746ec07cd..8b1d8ffe847 100644
--- a/scripts/Makefile.xpl
+++ b/scripts/Makefile.xpl
@@ -31,7 +31,7 @@ include scripts/Makefile.compiler
 #    - for VPL builds it also contains CONFIG_VPL_BUILD=y
 -include $(obj)/include/autoconf.mk
 
-UBOOTINCLUDE := -I$(obj)/include $(UBOOTINCLUDE)
+UBOOTINCLUDE := -I$(obj)/include $(filter-out $(mbedtls-includes),$(UBOOTINCLUDE))
 
 KBUILD_CPPFLAGS += -DCONFIG_XPL_BUILD
 ifeq ($(CONFIG_SPL_BUILD),y)
@@ -74,6 +74,8 @@ endif
 endif
 endif
 
+UBOOTINCLUDE += $(mbedtls-includes)
+
 ifeq ($(obj)$(CONFIG_SUPPORT_SPL),spl)
 $(error You cannot build SPL without enabling CONFIG_SUPPORT_SPL)
 endif
-- 
2.25.1

