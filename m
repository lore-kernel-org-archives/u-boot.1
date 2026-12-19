Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67ECD606A331
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0coWyVFI;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZPddw+Fa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43B56411FC;
	Sat, 19 Dec 2026 09:43:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a41LDWqNXNRt; Sat, 19 Dec 2026 09:43:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6172540C66
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673400;
	b=mYrovTUz9Mc4dLpbSC+lBCmX5XQQ1R2HK58aG7KtoYgrgUFYYY7Fx4wezPb3jTxcJ2aM
	 deRh+UFEcgAp046BiPFyEOANOK7mCPffc0izGHL9yRnyj/63WjPI6tP1PpMUzyEJ1uYdY
	 11PsTBIN157T8e6/dk0gB0ehRE6WDhKFU+xA07I6Dapw6A8u5rHtbF11GvQJNtGYpxqMX
	 uNjVrh2/MA+RoTYvX7khnm1sXJBmhpDYMhCj3sTShiUrhx8BnK7yFuBOfMoPzfxr1Bub1
	 0LsWy1R/jSNTYlZz47AJsYOGgFywREdba1GsaeHg8reApMVA52G7/F/XKnve+qYejXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673400;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1nLtfQCxWyscTloyAOmkNA0NTXcrhM2HckCmoHzcMao=;
	b=dI5MHHoc7B2G7pSIDWhowfHnasAfbjPb+eHCLhyDD6U4clQ++RqoZgGPNz5Dm5HbcAVe
	 n2MTFKSxqhG8noxDxEZI5aDV9MSmsDFDoat1mzPn45Fgcfuy9yQwa3Wn3rheIemZDwlME
	 GPuX1INpMzi2nvIZYAerSsyj1VyNKhGgTLWZij8X4ph0oQMfhr0xUIfowM3oXPMXOZYKx
	 pIMJ6LYDFuDGRDYW/O1PRm4jHyAAXWopQNdUN2tfTZLE1s85nWdFnsl4739bvWhZgewvU
	 3dKlEQT8/D8n/EY/RJxrS9Q00AeM4JBEY5CsbNU1lm1Cf2jZU2ppsfceR3NHjpjv9gQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673400;
	bh=1nLtfQCxWyscTloyAOmkNA0NTXcrhM2HckCmoHzcMao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0coWyVFIXSU7UMms8tBqdrAv/1uIxfj2HVV1jKtwCzbH2Ro6Ce9b/V/x7FcJq6ZYj
	 MWrWkbzlQumnn4MMcFHY7EJT82jXwufKEKr1A7TS72Ag42SChXo1kLZtDTyrkDUxEv
	 qEY/TPBRmNjQ2aD0jctv8Kp92vJ80A4qmRuvA9yDAIgcwahQSVm5sca+3WZln5Dvov
	 fk869KzAhfGq5iZR3xg1TBiq63JELg1eMtDRmWZhjcqdzyeKjmhzy1whuuB/CQRJHc
	 pd8fVXSecjqbh1J0Ox2SZQLqra7GbFwVUpLKmiwu2oBTe7DWfjH0AsdjwD1ZaWPh4U
	 yyIPTt0VigCig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6172540C66;
	Sat, 19 Dec 2026 09:43:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EDC521A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DFD99400B7
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HZeCwbpiXjE2 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DF45740087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=ZPddw+Fa
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DF45740087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:16 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so18716565e9.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673395; x=1798278195;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1nLtfQCxWyscTloyAOmkNA0NTXcrhM2HckCmoHzcMao=;
 b=ZPddw+FarexBIiHE1NoZXm0Kn9ei/IbkaqbljIHYlDxdIjqfFW6GwSjxCKxx8BJ8gD
 lS4pHuLpgQas45+zdu3vLV2RBgi0PSqy/VZ7fWPL/TrgGYliBNoFLwQ0RCkeuDm6/VtG
 ZM34+OyW4GJqxl2QGADLPhbHUdRPL0G2aBlqpUK6obrT6UD5fKHjv4TJWdSnzq44ci6p
 yedkhYPpnF6rppyK0GfFGnRo0QlJHrqgRWMeCmMglQPiuilt0g6+4bcVmhjkELNZcdBF
 4Md06Fw8dS0Rwpj/CT1MDyjmRnZQFs7Jeb52XvaqEtfbLV/AKwqVue59G2CrIjDIuVYG
 1Viw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673395; x=1798278195;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1nLtfQCxWyscTloyAOmkNA0NTXcrhM2HckCmoHzcMao=;
 b=QqWOH4nkQayQJfMbBxTPhGeDk7OWp/gSEmCx49ARndwy6UBmsM2FW8pDCS80P9HrbK
 sVxlVJXuROvB2hbo/6W35kXWxKNEKKhQySWnPTOOF241KNxGVCTX+vCKv47CStEHRejP
 2UIfT0VAD3At1N6iAIAVgE0JjXTbkFV0YrMm701XIs3gkBXnJxJpUl99wnGsbMUbHGK2
 d7TVdR98aut8wO2pq1TvuJlMJIDP2wqZ7YBEROzyPCaDvKqiM8u7ko3taAmopna/nX4N
 jJtCQOvxgvX45aqNiwcHZq5R6vAhmlVilf0lr+1DawX1F+9jiQ3CQV4weSMRmyfmw9+J
 KiJA==
X-Forwarded-Encrypted: i=1;
 AL+hErFXfn6lN2voHgoOG4OnUfr4R0DuD6daT7S26KQtF+/9BUJ5WquxfTw443EF9zyqIBR9u8onUDM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEECbtyiTqrdHVVQP5v52letwLNhN/pcinvfCVc/YWZ6ycjDhXF
 H20xZNIEXdGk8neuB3XRa3xJHV3MhtDxvxIR8gGdygCUts49sxWH6UxFFaMi0snalcM=
X-Gm-Gg: AZFdTZf09uFCreh5RfpZfOtYhYYUWB/UvMCRA9UHLkd5LEuJWBFA/38+Zi9coyOtclw
 rV+NQUzIEq9s8KXU6zATdYazCQBZVgmePptPOC+DlVOQhq88MFlW/SgHUp7F2V5BzSgvni+W9I2
 Y24R8BDO0ASkdBNMOiE2M/Wa5mU+T4B1vPqnpPCctgIYiQRXWtMbepnfGyW1SB44ICkw1SlLRyz
 fWOM1gTZp61Fdtq3KTNc++1ItEmq9sH7FWajeI5xtdNYLXHzlpuvbhmDSPWwygnhCVz2hRnmxRx
 CZ+Sb5dDAhHXveIRiISI0rVamOUIRWvqp7dk42LnlHX+UooST9+mYwpG/dHof6SlUXBopLOnRE7
 w1y7Lzy8tJ1hExKhSiUFQDCscqJdpCWe7uROal06X/AHhDPbYUpW7twf/5Cu4YHAlwaxn48WfV7
 EVTTIHQ4875LWs8zMrR9u+1auTKQUdK5Aj3XNC8zsVbF4q8w5tcRGppQs988IQs/Y5RJATJA7Fs
 EAMN/hX5hVtBsA1uXx3dxGJwsDPP67f0BVbheFp0sPiifYNg/BxYM6sQOXfVj6fe1m6pog0AGCo
 MVPPm/CL28KsV5AbDQvtV+yIhMkgWwQyDzdTV7mpP7/yna5C1g5pxIFQa772z4M7Isp6LjXOBFf
 Gy/fQOZJWvuzmm8G+1QebThvbNTEBKo+6THvewyxAkbANc5LGlSoYaxAKFJEzBCsxohyQz7wbh8
 G+wTN/Ds4+ygag4Eshji7RjIseaWvfj9DnXvUTXiXSMgUhAjeNvSNtqLrXvbJdpjobZtKQbPuOj
 jAKpnDYlh44NOGDAWcpyFt5D0uckI5becMtIYvTIIB2VjJFPrWAfAydHsMD/HvjIqgIvpJpFfrq
 w0qdN8k2k/KvpWgZxg0N2Bg+gSCKODAMu/cIXodQYABYxAzq5DEM6XkW+2/jjEX46aycLpHTRaM
 oazzevnrxShvJALz+X9M5enD/PsSkYOe7eTjdSoGeKMOD4954AnDZDhZqfR3gHWu7hHMWu4YB28
 Vi9wR4KKli0a7VGW/QamXeXfbcrpzuVGE=
X-Received: by 2002:a05:600c:4ecb:b0:4bd:b4f1:45b4 with SMTP id
 5b1f17b1804b1-4bdb4f148afmr6256925e9.16.1797673394894; 
 Sat, 19 Dec 2026 01:43:14 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:14 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 07/22] efi_loader: Move the runtime part of efi_var_common.c
Date: Sat, 19 Dec 2026 11:40:52 +0200
Message-ID: <20261219094219.1582403-8-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Continue moving runtime services to their own self contained .o.

Move efi_get_variable_runtime() and efi_get_next_variable_name_runtime()
to lib/efi_loader/runtime/efi_var_common.c and drop their annotations since
those are prefixed and added independently.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 include/efi_variable.h                  |  4 +--
 lib/efi_loader/efi_var_common.c         | 24 ------------------
 lib/efi_loader/runtime/Makefile         |  1 +
 lib/efi_loader/runtime/efi_var_common.c | 33 +++++++++++++++++++++++++
 4 files changed, 36 insertions(+), 26 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_var_common.c

diff --git a/include/efi_variable.h b/include/efi_variable.h
index e2bc5fe6f905..b8cc73e19ebf 100644
--- a/include/efi_variable.h
+++ b/include/efi_variable.h
@@ -318,7 +318,7 @@ efi_get_variable_mem(const u16 *variable_name, const efi_guid_t *vendor,
  * @data:		buffer to which the variable value is copied
  * Return:		status code
  */
-efi_status_t __efi_runtime EFIAPI
+efi_status_t EFIAPI
 efi_get_variable_runtime(u16 *variable_name, const efi_guid_t *guid,
 			 u32 *attributes, efi_uintn_t *data_size, void *data);
 
@@ -331,7 +331,7 @@ efi_get_variable_runtime(u16 *variable_name, const efi_guid_t *guid,
  * @guid:		vendor's guid
  * Return:              status code
  */
-efi_status_t __efi_runtime EFIAPI
+efi_status_t EFIAPI
 efi_get_next_variable_name_runtime(efi_uintn_t *variable_name_size,
 				   u16 *variable_name, efi_guid_t *guid);
 
diff --git a/lib/efi_loader/efi_var_common.c b/lib/efi_loader/efi_var_common.c
index e51b21fe0b0d..717f83dffa7d 100644
--- a/lib/efi_loader/efi_var_common.c
+++ b/lib/efi_loader/efi_var_common.c
@@ -173,30 +173,6 @@ efi_status_t EFIAPI efi_query_variable_info(
 	return EFI_EXIT(ret);
 }
 
-efi_status_t __efi_runtime EFIAPI
-efi_get_variable_runtime(u16 *variable_name, const efi_guid_t *guid,
-			 u32 *attributes, efi_uintn_t *data_size, void *data)
-{
-	efi_status_t ret;
-
-	ret = efi_get_variable_mem(variable_name, guid, attributes, data_size,
-				   data, NULL, EFI_VARIABLE_RUNTIME_ACCESS);
-
-	/* Remove EFI_VARIABLE_READ_ONLY flag */
-	if (attributes)
-		*attributes &= EFI_VARIABLE_MASK;
-
-	return ret;
-}
-
-efi_status_t __efi_runtime EFIAPI
-efi_get_next_variable_name_runtime(efi_uintn_t *variable_name_size,
-				   u16 *variable_name, efi_guid_t *guid)
-{
-	return efi_get_next_variable_name_mem(variable_name_size, variable_name,
-					      guid, EFI_VARIABLE_RUNTIME_ACCESS);
-}
-
 /**
  * efi_set_secure_state - modify secure boot state variables
  * @secure_boot:	value of SecureBoot
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index e7078727ca30..41262b690210 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -5,6 +5,7 @@
 # Copyright (c) 2026, Ilias Apalodimas <ilias.apalodimas@linaro.org>
 
 rt-y += efi_runtime.o
+rt-y += efi_var_common.o
 rt-y += efi_var_mem.o
 
 # Sources U-Boot proper builds as well, built a second time for the runtime
diff --git a/lib/efi_loader/runtime/efi_var_common.c b/lib/efi_loader/runtime/efi_var_common.c
new file mode 100644
index 000000000000..ca5c52784344
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_var_common.c
@@ -0,0 +1,33 @@
+/*
+ * UEFI runtime variable services, runtime part
+ *
+ * Copyright (c) 2020, Heinrich Schuchardt <xypron.glpk@gmx.de>
+ * Copyright (c) 2020 Linaro Limited, Author: AKASHI Takahiro
+ */
+
+#include <efi_loader.h>
+#include <efi_variable.h>
+
+efi_status_t EFIAPI
+efi_get_variable_runtime(u16 *variable_name, const efi_guid_t *guid,
+			 u32 *attributes, efi_uintn_t *data_size, void *data)
+{
+	efi_status_t ret;
+
+	ret = efi_get_variable_mem(variable_name, guid, attributes, data_size,
+				   data, NULL, EFI_VARIABLE_RUNTIME_ACCESS);
+
+	/* Remove EFI_VARIABLE_READ_ONLY flag */
+	if (attributes)
+		*attributes &= EFI_VARIABLE_MASK;
+
+	return ret;
+}
+
+efi_status_t EFIAPI
+efi_get_next_variable_name_runtime(efi_uintn_t *variable_name_size,
+				   u16 *variable_name, efi_guid_t *guid)
+{
+	return efi_get_next_variable_name_mem(variable_name_size, variable_name,
+					      guid, EFI_VARIABLE_RUNTIME_ACCESS);
+}
-- 
2.53.0

