Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C91606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j3PaX3HV;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fQRxZTlj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C85B46068A;
	Sat, 19 Dec 2026 09:43:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D-TjgLoHNPtF; Sat, 19 Dec 2026 09:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 211756069E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673419;
	b=Oz7j6/DB4X1FuVzHA2uZ02DkhsZe20GZAihXBc17RdtF4WdCjaMpF92RXpRmP8iol/7s
	 mFTA3u5kS8RWuanU8jtY5y7oW5of5X0M4xiGQmdk8Cnp8kHaToJQ76AaRejl12Okipoou
	 OV7ycDGZiC/oF2Vf+jx88EZswtVDc3XCSy6yvBShP2TvNGbAg3ltciY5WhVZ2EvT84pJ1
	 u2cbRtHZBbKUHqZ79c+6D9JpVqP87qJy9vnRWKvHEQqk7hYAeamB2iM2hp7MSjanBdxDw
	 GnXq8IlkU8Uq3W9Z2bAp/2BxZsMBEjY608afSZoAhOyG5bfpoBYzf30YSsUGw3TwpOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=r5/oqg/+NqmF87ulGLLoehPXFjxtp4OsG9xmQObJNBA=;
	b=EKL6xiTUt8vfKbn3Cuf/8AcRvgbmOMIwpMkv5Q6NpEvWghzJz8oqLob1qL9QDfv+7RLM
	 Qn1K5/M7efsMjqsz//muZAjZK63RsKQWFtvSzXiNihC3x2w8jWkp1EwpK8HmXMDqqD1Gr
	 9ahs1iXQZYu0kHI2y8rq4Ipsb0xCvE89IQ1DooHtBuVgmjONWmcl715u5GRzT0IxxBGoW
	 W/6wsa/a11bYOveNSxyMwDAPaVZXRenl8iOJqdv2Gru4bzmSs8gQTLKebFNnQiEnUu7ro
	 jLO7rnilLIvJPK06ubDMVZiL8caY/dSBHvmckDWbJ+48alR3VQ/EUJ6W82FbEr8/1vQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673419;
	bh=r5/oqg/+NqmF87ulGLLoehPXFjxtp4OsG9xmQObJNBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j3PaX3HVzV57ublp2e5aAs514iAvjglJUXsf79Hx39hWxJanK8OMgUuhmObVlDKHx
	 +lMkF7mCi+e1XmdsrcgHPC6GvdzlqCx1iVpXFCGFgMYqMvrqmHOMu+SWtaeIBT6WXl
	 jmKjGO7IE2Rz0PyIv1plHyT2hitVZOI16XOho6xY5G/YSlxSDHpWX2r09H+Zkbswgi
	 AiyLyfyjcaW5KR9WjbKLTTNu96nzuMdq7MpOQsLuSZvYX2MWwV6TEuvtP7+/Zx9lcT
	 51mJwmqMO5Drd9u44lMKPOXfUiZrNFqsggHg5mqeU+Q+4oPjbIXWUrEwU8OZBpCYlm
	 klzpDB14PYe7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 211756069E;
	Sat, 19 Dec 2026 09:43:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EC167C6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C5ED84121A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5YHs-aSll7Nr for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3180C411D6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=fQRxZTlj
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3180C411D6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:32 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so26785595e9.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673411; x=1798278211;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r5/oqg/+NqmF87ulGLLoehPXFjxtp4OsG9xmQObJNBA=;
 b=fQRxZTljTuPMZKRub4P+kVRrDLyfnEr7qEG7Dgol2d6d4kepkIwWW91qaBf2i19gj7
 bByMz2Smjs4hsoYNKwt4kAKwDdsZe25yTXknVuil8oq9Tchb4wuaii4/pL0nfOg9Nioc
 svO2e33GAsT6WnI4nOs50VQ21Vyc5V9GTt3WhiHcGax18e/r98O3hZ0ZHljmboGI/BIF
 Sx8qTtUKMlhJ8VXicP8EPsJfozpkwxVRWBKrJmW5ve+GPaatNX2IFETGdV76OtZRYo6u
 nbtMYfiRLd/wBejYTl4c5dXaHqIt/Dfl38n5lgaawNnxfXmUmvWcfNyXvdV2sMjaK7Xp
 D+IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673411; x=1798278211;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r5/oqg/+NqmF87ulGLLoehPXFjxtp4OsG9xmQObJNBA=;
 b=OgdwxlxK0z9Oc/Ut4JWi7WGWIjfhzzJiAfw9ZkqaRvsB0xh6F6cxenpSV4rnXSZlBd
 Ol466aufqfavg+ob7szn98VHjFe8JYeJ/Lp+QeaERD6wqwBYnH8PG5Q2VpQ+mlApQYl8
 AhsioDLK32Eo6qV/ZmOWiCEvJ43duhVd3gZnqny5RIzM1BKlwuO8+6IZ8xzFFzNZ+xNa
 W4crKSUjLoTy0v5K8AD90lNS1O3muoauVGnwX60SBqueLWcTcgf2RU1i9VrGCt5ffCYl
 thPWwPTFjGn0Tw5MFqPRezMLIkdF4oD7nzyrBhD6Cdu2G7XCWlOKiQt9fGq7eyzV/CHD
 bqtA==
X-Forwarded-Encrypted: i=1;
 AL+hErF3UNMt1Yjp4Q1oGFKjQZPLWOQ26Xal5yQ5S9Tkfr0XpjBGZmVUmcoFiua9M2pbDio6DBIllxw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGOWMhpFEMBwTzKW/0UXB4MsHOV0QOPGDTe4o8iy+/ihJgBedMY
 74rT9OBljRcQbut66z5GNlEzYtIqX0jVrBK4UlGKAMxmGciD+rz8W1KVI/etyIauD15IDgvjN+5
 pvkJyRmA=
X-Gm-Gg: AZFdTZfGWpkb96bCZypaujK19vrpIzn7XEDgSPCR7dMCVneo9zr7S75uNCdG1qO36P9
 MPSCH69Hw+KtGmLr1GXvtQSDVEWtzU3qia7XgxPvI+fz7VvTmgAyUaGM4WBLKPANL2/woIEzCtl
 JhAs5aapTiYm+SEhgia1aXnXwrfSuDGI74Ou+tGwJAyjCVvAEOFWDPBvB8XwR+T2Br/xvtEJZSb
 PkrPFJNzyLa8yn/JMX6Jf0tmUYqfZ7GuiVFFzkgx49iq87XgxdLW1o7NBgaNWn1+So7Ji09dzTQ
 qkJ7WMocnyc7bdF0BfhyuI2sPRO1VRYtXk3nyBeX7fksNkjL/e3K0Q9fgyT1JBoIJ5fLTdIHH/0
 RBzCNWjntto83xc2XPFCAkShgR7Y3PdHIhdgV7aCLvn/Vij6Tl0qELWiF78o5CiRIbDKbGYOfoT
 /J3yFXszvKHsDr11m+0nkhntYy5G/9mtJFGzEU01yGEQ29rp76XC+1x2Avi5zpb5TmsR7aWmzJ2
 lhSDetps1G/vx9tZv9B031vTzf6SsQLkmLCs5Y4I9L5n5Af+sIUfAYv/9X+hIpPZ2rDDm5sONX5
 Vo44JJ2XcxeptIeMx/e9gphb0Z1MkZs73zjQ7lO0oamUnwDslhu4NDpt2RYu9t7qf4CsiRVwPIi
 OVexE1IlveIpiMPyKrGTJ5WDouwajMGXnh3ianaxXXceL7acMu3hPEGCu2HDMUTk4sPoujm4O8J
 gtG+MK0McrrNTjnrQua6rwvjysFV1TblieeJcOEgIyEqyd9yjYpD1i5ozECrLRXJLXbrvEGouYc
 0OL4JwTBF8OlXO3lUgFzQu4AJyKV9MbNfYDieMDhnmqKikJ9BtZHHvL5c8364pOn3V9KHjWRdod
 E4qVIs+y4wP0CSO9D2MJwbaO4Qom+RVBshy8LsOn8dszyQYGke5lydQW40MuLkFVEbuY4qHoovj
 mgZ//i/fi09LynflijhJ+1/G5rzGI6NsPOY8tdJj8BO0Qxh5HSNAd6yBoeRXwsYosTKKtaDiUor
 aMplywbb3RHQ==
X-Received: by 2002:a05:600c:5397:b0:4bc:36c7:7882 with SMTP id
 5b1f17b1804b1-4bdb256894fmr18352415e9.21.1797673411168; 
 Sat, 19 Dec 2026 01:43:31 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:30 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 11/22] efi_loader: Move the runtime data of efi_debug_support.c
Date: Sat, 19 Dec 2026 11:40:56 +0200
Message-ID: <20261219094219.1582403-12-ilias.apalodimas@linaro.org>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Continue moving runtime services to their own self contained .o.

Move systab_pointer, which must remain valid after
ExitBootServices(), to lib/efi_loader/runtime/efi_debug_support.c and
declare it in efi_runtime.h.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 include/efi_runtime.h                      |  3 +++
 lib/efi_loader/efi_debug_support.c         |  3 +--
 lib/efi_loader/runtime/Makefile            |  1 +
 lib/efi_loader/runtime/efi_debug_support.c | 11 +++++++++++
 4 files changed, 16 insertions(+), 2 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_debug_support.c

diff --git a/include/efi_runtime.h b/include/efi_runtime.h
index b11abe7e9a72..7fb150b9dd90 100644
--- a/include/efi_runtime.h
+++ b/include/efi_runtime.h
@@ -52,6 +52,9 @@ efi_status_t EFIAPI efi_set_virtual_address_map(efi_uintn_t memory_map_size,
 						uint32_t descriptor_version,
 						struct efi_mem_desc *virtmap);
 
+/* Defined in lib/efi_loader/runtime/efi_debug_support.c */
+extern struct efi_system_table_pointer *systab_pointer;
+
 /* Defined in lib/efi_loader/runtime/efi_var_mem.c */
 extern struct efi_var_file *efi_var_buf;
 void EFIAPI efi_var_mem_notify_virtual_address_map(struct efi_event *event,
diff --git a/lib/efi_loader/efi_debug_support.c b/lib/efi_loader/efi_debug_support.c
index e191e5121e36..2460bbd92907 100644
--- a/lib/efi_loader/efi_debug_support.c
+++ b/lib/efi_loader/efi_debug_support.c
@@ -6,11 +6,10 @@
  */
 
 #include <efi_loader.h>
+#include <efi_runtime.h>
 #include <linux/sizes.h>
 #include <u-boot/crc.h>
 
-struct efi_system_table_pointer __efi_runtime_data * systab_pointer = NULL;
-
 struct efi_debug_image_info_table_header efi_m_debug_info_table_header = {
 	0,
 	0,
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index 03be2d68d73f..6e0c0d393bd2 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -13,6 +13,7 @@ rt-y += efi_variable_tee.o
 else
 rt-y += efi_variable.o
 endif
+rt-$(CONFIG_EFI_DEBUG_SUPPORT) += efi_debug_support.o
 
 # Sources U-Boot proper builds as well, built a second time for the runtime
 rt-y += lib-crc32.o
diff --git a/lib/efi_loader/runtime/efi_debug_support.c b/lib/efi_loader/runtime/efi_debug_support.c
new file mode 100644
index 000000000000..da58cb651e53
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_debug_support.c
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * EFI debug support, data needed at runtime
+ *
+ * Copyright (c) 2025 Ying-Chun Liu, Linaro Ltd. <paul.liu@linaro.org>
+ */
+
+#include <efi_loader.h>
+#include <efi_runtime.h>
+
+struct efi_system_table_pointer *systab_pointer;
-- 
2.53.0

