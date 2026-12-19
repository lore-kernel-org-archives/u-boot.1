Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA2C606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NWQbQBav;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8zE6JKb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15F2F60684;
	Sat, 19 Dec 2026 09:42:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PLjmuX32lP-z; Sat, 19 Dec 2026 09:42:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3005460679
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673377;
	b=d+O/6XmiKdqSuINTQHqBwPnz4oiHe8wGfjb67xrkHr8yOHUYeC8zcwZksATmPt0Cdm/5
	 mIgl9Svcr4mGpLNFI1JHqvGiZC+8NwYzKAPii+5lOgB5bnAjY0a8LyvhVl+5qI/uqy+Wc
	 Tv051uduUyBHWNCevyFoYhgTkW8OS01qy4Ps47+DyfGnTfJMePxGe7eQM/kBwzA4kz5SU
	 +qilkAE3iMmVF0GhO//aL+nUS8mcHy3Zu2zbY236i1LUtmYEfHqpA+hru8mqrgNuqDVOJ
	 h6VAhwTGZc8DkajYM02HiBa29H1NjpuXu1EcDQ0VoHjFdg4z560LVdI0k7CnE9SjOpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673377;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oAWUBTzz9mVP/wMdJJErDCqoMgVb+nZEHACiRwpzzDI=;
	b=eOekq1wqdj3W7a5dyTeAFbAXv2MStF4DIkU2BvIvYo7kPHxCuirwxnusa3eui/V7KdEU
	 Y8pYkab/Vb30dMPKYMKnHaPuDEfUGFVwb3Pjy9thudp5le9XLrvbsD+wbRm0zNduWkiMB
	 ftPEF57Nlo8whe94sHz94cC5xj05G0IkJ7ZKKCdjYmoWY5dTCQ50guL2vRCBajvY0QY0G
	 iRxl4F9jr34uVcj4TYHri+hyv6QB3TQPLm8gUUBzIiBExOawH6GjAbhcNnPhb84c5pM2f
	 1LbRnBVnagUkIT2JEHEUo4MCKVuGcQusRMWi4qj9B3jLE1Xe3DBLDCjwnr4VxwjMg1A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673377;
	bh=oAWUBTzz9mVP/wMdJJErDCqoMgVb+nZEHACiRwpzzDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NWQbQBavSD5ZKfO+oCKuFN59JcAv+7lgwZiJSXHalXMPard5kZfi9AwA21RFlDXKi
	 UCYE22IdxsjdRSw4maoNGCjh+wx9Jfy3NMOjmvHLUhRwQILoRtq4Bj5ufEaH0CqWeN
	 W9f8NryUMoqds9EG8nZCLmqy4VDKqBVzDYJ3y93qTcHDLIL/bfLe8rdVx0Yg/FF1fZ
	 PWCiFK5qCsWp/JGlDKu/sLP0thx3HpM+P2IzVGf0Yc2LEYCB5GEB4SZyrJw6DYbo9S
	 yQKyaM4rVKxQxqdxgTgmhQDHJH7RyjA8sIOOW2No+WPSky1/Pyim8I4W+v2U9JgexR
	 WbPmGSrUsRVrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3005460679;
	Sat, 19 Dec 2026 09:42:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1343FE4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ED6C540087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wTOGLCyNjmrv for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A7EC540063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=f8zE6JKb
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A7EC540063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:53 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so19175285e9.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673371; x=1798278171;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oAWUBTzz9mVP/wMdJJErDCqoMgVb+nZEHACiRwpzzDI=;
 b=f8zE6JKbiP+5yLp793m5fRsvvijHtJPhZ0JDm5wHvt/AbQ6laWR7TtD5PFg30pcpnR
 nNi9LcUwPvhMzJtb7q4sLTF0IKY/Da2IXR3Lj0o42vYwWgXbF1HH7iyptV2/x5Ij5vWu
 M0IlOVf1L9Vg2nNP8hn/ca5LY8kgmn86jPvRPBdhMzJ0DplLtN9/ZRA1xcThV3lUod7J
 LvF++78yxOiSVLLeh2RWvfUaSrfmtoGQAlcEfhjCCGoLF2SL33dxXNgfzWyQiD09DQiK
 rnA2I+/Um2VMQB9LOh5+05FbkCwcq8feRa/LoTWJ/L0ZhzURXPzK2M/6Xgo3ARVQL130
 H8UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673371; x=1798278171;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oAWUBTzz9mVP/wMdJJErDCqoMgVb+nZEHACiRwpzzDI=;
 b=qtHzruWvkF1PY/ifOCPb4E8c6ObgWxh8cKvCFKWnDBd4rMIUouyHNHuAJGCpNU3VkZ
 4aRaw0r1cnzsISxUd5kba4G7DDEviIBnfe0U39Qkt3MBwQe9b8EIPr2SR5hG6mpo+RQ6
 n3z50P0/m3wdkASZpKry8owIoCJdx9aV8+DPUL5tP0S6Y2slB12/BICZEZ01r3pl5eeC
 wM9WqhQX+zfH2sc0ki0DHAicNy1+VJd0i3rNajl+KLcMMTb8vnxFmxqWiUvoZ+UiYBRj
 /mjcScTilsXCbmaTzKuuUVOk9OJRtUxJURdAlQN7FvrBEY6DXsiKMiocqpWR8NpIyAhx
 AdTw==
X-Forwarded-Encrypted: i=1;
 AL+hErHtGpvHYikRafWBjm9GaQODTbyTgsEi+7KFj4NA5Dgp4DkvMbNNAuz23o2vbgW63uZSGT/cF20=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFSZ3aW+6Bbect6/69Vm84MffAoMRhdK0POVQbIOr0Hg9+DzajI
 pPFjJ4xHZRNCZAIYP2o6IvEfla2JRrFlOrlg9Be9Utq1dgrSQs30CiJy239M9ZqHX9g=
X-Gm-Gg: AZFdTZeBDuctYXjC7kWePUMEGQe9wJszrIS6iLhNdRfA3oqQng+r4z+1tO16q5JiyZL
 G/a10ng4pKPK+1K3yoEiGV4eJMiqfiRB0m2poe0u/Tbml8xS0MSpWN7+bh+8eyW395c4L6Dohp5
 QZ2UG01TwsYrhOjhhY0PYB79F7VYGSsMkKaSbCxVoCoPu31e7/RHALHtxFET9fKrSlYm3OjSX1Y
 ceWnBxUNxbfg/HnAkMkdPrqnUTWBjgVGhjfF6UuQH4w8e3hvgHhuvJT+BpFhp17T7CF2UoAK7C9
 cPXGVLRMj8f/2BC8WAD4UxuHt97SP5JMtQAycjltnffg/5VbOXgMtkfRk0LNOc9E+4kY9eb2Iof
 2vx8tZuVXxJNRNI3vOlKeAU8adtvuvudEt8QVs5Hag1Z5UHqDCDBRewFnvLdIPQcsmu+UzuGL1O
 rEo8j2IElCre7IjVBI6j9ArLQRtEOfKj8xelHrYW98/ecErxyDWhHrwOpkvgmMjQHw8st74TVo6
 uELHtHTbHO1P8zXKU9JFrxymM2EHhyMSoXsGxeC+d5JBkVsjXsWhMyrt+WGjdK5nBwyN082CcBs
 A169Xyg//wR71AC2elWJtCUY9YCrdJB3Cej4UHH1CSgK8QgmWdHRQniZqtVvXOwcz5Ui0LocCXG
 vEH4Vca0r/1gs0JkpylMj/jfJ5LAMC8qSsKkIUM3oTDGxLDK4b6qIc0FuOuWL1iG++g48u9ZDzd
 dtR0zdDM4X9OimFykBloE5Jp/EujdfQOJBNCTSFs49skkMH25wny/XbuW2IMLrOwtogvkXS/S7t
 OQueG6cfPSEBLeiducU6X/gvFHF+Tb/WZGyC/KyUqkjSKwrBY7MQfxo1zIkxWloHjOM/AOnBx/J
 9qvPfUpfqSB+5/sR5XB5S6mQzSIoWoNYkknAxowRSEwhQULq/H1A+4Mmir6pVhtM6lVXNn3Ct+O
 EZioDhMnX3lSq7t/elMP7a1MbVlPuNEr9mFrTjD4rto7wHLxzzvSP6u+eN2N31U11jZwbCrNteS
 c/qN3zZuIICQ==
X-Received: by 2002:a05:600c:37ca:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bdb253d57emr16105745e9.16.1797673371386; 
 Sat, 19 Dec 2026 01:42:51 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.42.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:42:51 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 01/22] lib: crc32: Move the watchdog variants to their own file
Date: Sat, 19 Dec 2026 11:40:46 +0200
Message-ID: <20261219094219.1582403-2-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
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

We are trying to move the EFI runtime code as a standalone .o.
That code calls crc32() and we will need to recompile a local version
of it. Instead of duplicating this function, let's move the unrelated
functions in a separate file that we use from U-Boot.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/Makefile   |  2 +-
 lib/crc32.c    | 46 +----------------------------------------
 lib/crc32_wd.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tools/Makefile |  1 +
 4 files changed, 58 insertions(+), 46 deletions(-)
 create mode 100644 lib/crc32_wd.c

diff --git a/lib/Makefile b/lib/Makefile
index 925cb6198071..71b2e1ad98f4 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -120,7 +120,7 @@ obj-y += display_options.o
 CFLAGS_display_options.o := $(if $(BUILD_TAG),-DBUILD_TAG='"$(BUILD_TAG)"')
 obj-$(CONFIG_BCH) += bch.o
 obj-$(CONFIG_MMC_SPI) += crc7.o
-obj-$(CONFIG_$(PHASE_)CRC32) += crc32.o
+obj-$(CONFIG_$(PHASE_)CRC32) += crc32.o crc32_wd.o
 obj-$(CONFIG_CRC32C) += crc32c.o
 obj-y += ctype.o
 obj-y += div64.o
diff --git a/lib/crc32.c b/lib/crc32.c
index f36f1763064f..1d3d7d9c277a 100644
--- a/lib/crc32.c
+++ b/lib/crc32.c
@@ -8,17 +8,11 @@
  * For conditions of distribution and use, see copyright notice in zlib.h
  */
 
-#ifdef USE_HOSTCC
-#include <arpa/inet.h>
-#else
+#ifndef USE_HOSTCC
 #include <efi_loader.h>
 #endif
 #include <compiler.h>
 #include <u-boot/crc.h>
-
-#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
-#include <watchdog.h>
-#endif
 #include "u-boot/zlib.h"
 
 #ifdef USE_HOSTCC
@@ -233,41 +227,3 @@ uint32_t __efi_runtime crc32(uint32_t crc, const Bytef *p, uInt len)
 {
      return crc32_no_comp(crc ^ 0xffffffffL, p, len) ^ 0xffffffffL;
 }
-
-/*
- * Calculate the crc32 checksum triggering the watchdog every 'chunk_sz' bytes
- * of input.
- */
-uint32_t crc32_wd(uint32_t crc, const unsigned char *buf, uInt len,
-		  uInt chunk_sz)
-{
-#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
-	const unsigned char *end, *curr;
-	int chunk;
-
-	curr = buf;
-	end = buf + len;
-	while (curr < end) {
-		chunk = end - curr;
-		if (chunk > chunk_sz)
-			chunk = chunk_sz;
-		crc = crc32(crc, curr, chunk);
-		curr += chunk;
-		schedule();
-	}
-#else
-	crc = crc32(crc, buf, len);
-#endif
-
-	return crc;
-}
-
-void crc32_wd_buf(const unsigned char *input, unsigned int ilen,
-		unsigned char *output, unsigned int chunk_sz)
-{
-	uint32_t crc;
-
-	crc = crc32_wd(0, input, ilen, chunk_sz);
-	crc = htonl(crc);
-	memcpy(output, &crc, sizeof(crc));
-}
diff --git a/lib/crc32_wd.c b/lib/crc32_wd.c
new file mode 100644
index 000000000000..11b036d1a538
--- /dev/null
+++ b/lib/crc32_wd.c
@@ -0,0 +1,55 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * CRC32 with watchdog resets, for long buffers
+ *
+ * Split out of lib/crc32.c, so that file only holds the CRC32 computation.
+ */
+
+#ifdef USE_HOSTCC
+#include <arpa/inet.h>
+#endif
+#include <compiler.h>
+#include <u-boot/crc.h>
+#include "u-boot/zlib.h"
+
+#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
+#include <watchdog.h>
+#endif
+
+/*
+ * Calculate the crc32 checksum triggering the watchdog every 'chunk_sz' bytes
+ * of input.
+ */
+uint32_t crc32_wd(uint32_t crc, const unsigned char *buf, uInt len,
+		  uInt chunk_sz)
+{
+#if defined(CONFIG_HW_WATCHDOG) || defined(CONFIG_WATCHDOG)
+	const unsigned char *end, *curr;
+	int chunk;
+
+	curr = buf;
+	end = buf + len;
+	while (curr < end) {
+		chunk = end - curr;
+		if (chunk > chunk_sz)
+			chunk = chunk_sz;
+		crc = crc32(crc, curr, chunk);
+		curr += chunk;
+		schedule();
+	}
+#else
+	crc = crc32(crc, buf, len);
+#endif
+
+	return crc;
+}
+
+void crc32_wd_buf(const unsigned char *input, unsigned int ilen,
+		unsigned char *output, unsigned int chunk_sz)
+{
+	uint32_t crc;
+
+	crc = crc32_wd(0, input, ilen, chunk_sz);
+	crc = htonl(crc);
+	memcpy(output, &crc, sizeof(crc));
+}
diff --git a/tools/Makefile b/tools/Makefile
index a23e8af12ca6..9553bde3183e 100644
--- a/tools/Makefile
+++ b/tools/Makefile
@@ -119,6 +119,7 @@ dumpimage-mkimage-objs := aisimage.o \
 			generated/boot/fdt_region.o \
 			generated/boot/bootm.o \
 			generated/lib/crc32.o \
+			generated/lib/crc32_wd.o \
 			default_image.o \
 			generated/lib/fdtdec_common.o \
 			generated/lib/fdtdec.o \
-- 
2.53.0

