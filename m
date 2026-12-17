Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2789606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DlfHgeFj;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=upSgOo+e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A09C3410F2;
	Thu, 17 Dec 2026 13:31:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F2do3mLql5mp; Thu, 17 Dec 2026 13:31:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 798A5410FA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514303;
	b=L1xTLv3u1MEILu9YLo+glzWHWsHmqwI5S58MSWmGaCpb0DOHITlHnw3ey4FgUQ+H9giE
	 +cSnzbIwM84iQT6BbX06iqkG7WXxY5FnhXdkkCu/mF7j8azjsNNbGczvwtaIqLdIYMuDm
	 4CTSjtwVP+/HBcd/4stEa+xaRTPm27EuQJZdhMESnLVg3XeMpHjZEj4kR6SYks7w0GEK4
	 IaLhmj8IlQ0+bkEPMb2Q56pU+0TYFFkgXlFKumyTZJco0ghmIx8GFG3lXIsNQrpfQe0kz
	 CGGig7Dz5FLHgpTQQxutJt4JWGxBiu+gNsrX+IIxwPW25LirljUmkJvtKxvxBTH7M/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514303;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hPBtKBgZKiLY4Q0bCWn8jYR0uNGDLHJP8bHjENHnOMs=;
	b=YhOKH+5lizcZTUWP3Jfkh602m8y7nHzhqD3uFZ3O0X5fyaIBJk3a5MDw0Ox0Rpf5ajLO
	 nvpGSJzO1e+hmpkyYi6Vv7fABwNTh0iqYFoudYUAXYjYdXfvP9jb2bAznph+JQn+0XXvF
	 tk0dIpKC2QzrcfRMoZ1j0etri9b/sAOVMP36GMey5VSFvBLDG3ivE2lalwBIsjCUPRCvO
	 tLyGh5BdyTGzrVzsT2eYhZBQx7m/zNdtk9TnMkRtGuNi/TM+DCIw24a1IORCkoUlI2cFx
	 mnCDo5kpCGfw+ftak8MSnP2y5jU5rwCS+P9H+XUq/P6b6pbAkmq4DQCH8R679cfPwGw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514303;
	bh=hPBtKBgZKiLY4Q0bCWn8jYR0uNGDLHJP8bHjENHnOMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DlfHgeFjYEv0dJ4ls5IL7tD8agA8R1jB7K9deUdx1v/EX0ls5vH4YjIFpX9JaU5lp
	 KYzmPLaWLzpmEQvxX2PD0bcSGPRFa9n97IC/mUPQUH+s0rwcQQoF+SoN41tMyhAHaK
	 FUt73/IeqgJEtOw1cQctcq1VjHiF7zlpyFr5usTcGWmRkquVLtybagO/6xmi2PPnIm
	 PLpWMTgjkchN8j5KawuHAA4PIgq9i0rArAs6+wyfRYHxpUdZqvbZY8y7zm9auW3hWc
	 zxOD0fAjVh7MdeTRuFxQtR1XktE+E5MsHNEByZQ+optVD8kWacpjZXz8CRw/TSSlN9
	 qRzy2ABtq3uIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 798A5410FA;
	Thu, 17 Dec 2026 13:31:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 480601A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2411681F33
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 23IBHlZxp871 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D4DF181EE9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=upSgOo+e
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D4DF181EE9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:27 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6ba863fc3e7so40385a12.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503846; x=1798108646;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hPBtKBgZKiLY4Q0bCWn8jYR0uNGDLHJP8bHjENHnOMs=;
 b=upSgOo+exWPGF+mtA/WmjjzoBUP9v8VWK8ko0FIXmvN12ZVcd/NXul667U8i0XoT6d
 S0FiDNjJigcBX5AtglKQaiygC2/nvSj2GekW2Y5h4B79KhUyJYO+KPT0QoWNXaKK0zVQ
 k2jUOpLCM8dinFc1iCenorPeCKk0OQ1gbq3wr9kJC4c77ilMUnVHpBAvqGvKlKq8g8g6
 vmR052RHu0domLuVp/IXQ5faSNF8ZZWe96dWYOXNdh+LW2UbwhpI9Qf2V83YU/Vj9gH+
 J758F00mSDXiAv/ictsZbUcgI6F/Nu5bgrMWcnYw54pdNcWsAZkuF12p7S3sng16krb4
 /4gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503846; x=1798108646;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hPBtKBgZKiLY4Q0bCWn8jYR0uNGDLHJP8bHjENHnOMs=;
 b=0MAcQbLKQFe0M6qEyjRK/ISbVvbkfBSsoZNCEpqCzUlOIpKTq8eA5FQZsz2RY+MVbh
 jP8QhINv2S1QSrVmAE8Jmp4CsgoGaZhhiT1Gy+2R6KIsF0zJNIHHuRgIZZSF9sahyKTw
 WOZPHntoevtHNBVjIicKroowIB7oiRp1CqUPDAz+pLWV+9sY/FvHmWW8di6+b220ej+z
 jfv+D5dcNCfccPTq3puwO7OhgBi5V3IY2gxJw9lD9sC0xxnpEx/GgtjJAtzkQlYBJbN6
 xuEAqDs4+dxntPIQ7pb7OxoMk8T9RuhcSzIAjGb7gJUdkWUvS/jBkVp0HYRp20mKHrV3
 3nzw==
X-Gm-Message-State: AB4q+uGLRuF0S+yUCbOZweS6KzVVDfs7w0XtXz4SHPQ/+8iwvwBo9XQL
 vFCDlEkTLTimhTfdjihmfBmxQX0BU+jwzwTJbBwYmKZkvvUZV4Kt6F16vhFtIq73wABXmYGB5tx
 f3JvL
X-Gm-Gg: AZFdTZdzPnfCaOckumqpSEGVduLsuRG++zOmtj3xm9qRBGOuU2qpjbKDsWIbYpSkPoi
 Gun1JSc4OAB6KeQgGKYXb7pfWWcGQbEVXxzRKaUKcD0kEJOoDMsdgl9eXwXIlo55Su9B0lS0eli
 fRi8nb/u1NI0KfR7g4T9E5Wf38BQYZjnqzVDNH91YW/2Kbt1IO0hC0dJEn7loP/lkXBMgqD1PhX
 ZfNQu49JGyn0IbMf56RcMcQDSw9Al9QN1mfLkxDlyny6HtB0OSydnObVmDeUAV7KH+THXATR7mL
 sAPfeGxF9pp1qfthXGe0GEPaYx73m6TEYzmyUCuCqd45ST/wr2zJt6segO9T29fbPxO2u2Pgu/0
 l9zL5UrFubGBSS0hfC+3YoFC+guyMqv0wuasC8/RXuoIXuLgj//ck2+esyaoOR+fscpj0MK59gb
 Yh2cPgNQ3/rn+REiLGawJ/nNjsjz+zUAwzUX6Bzo4YiYSGaLXYpjqfdpExnYHf7w6p0PWygXyCg
 IuMmmcQd+6ZsdPzB89bfJrGRPXAv1LZlsJBL1K/WQQD3FkvUL3uPbEpmWzSQH+aOd/H0QWcTn7f
 CQVpB04fBB4oaeYiB6kenIfy/YImBM6sqh6IaWz/W6yUU0PqEAbTpRgNMTXPKZi6u3S2btZNfNE
 XaXtotnIi6w==
X-Received: by 2002:a05:6402:c4c4:10b0:6b7:dace:635d with SMTP id
 4fb4d7f45d1cf-6cb2ed48418mr851831a12.0.1797503844117; 
 Thu, 17 Dec 2026 02:37:24 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8064d8d15sm2744900a12.34.2026.12.17.02.37.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:23 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 16/16] lib/mbedtls: port to Mbed TLS 4.3.0
Date: Thu, 17 Dec 2026 11:36:53 +0100
Message-ID: <20261217103653.2814395-17-anders.roxell@linaro.org>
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

Mbed TLS 4.x moved the crypto code to TF-PSA-Crypto, and PSA is now
the only crypto API. lib/mbedtls, wget and the lwIP TLS glue do not
build against it.

- Build: add the TF-PSA-Crypto include dirs and objects. The crypto
  options move to the new tf_psa_crypto_def_config.h.
- The Mbed TLS 4.x git trees do not have the generated files. Make
  them at build time in lib/mbedtls/generated, with the scripts from
  the subtrees: the PSA driver wrappers and the SSL debug helpers.
- X.509, PK and HKDF use PSA now. Build the PSA core for them, and
  call psa_crypto_init() before the first use.
- mbedtls_hardware_poll() is gone. Read the DM_RNG device in
  mbedtls_platform_get_entropy() instead.
- lwIP: TLS gets its random numbers from PSA, so drop the CTR_DRBG
  setup.
- mbedtls_hkdf() is gone. Use the PSA key derivation API.
- Some headers moved to mbedtls/private/, and some names changed.
- The cross compiler defines __unix__, and then the PSA RNG wants
  getpid(). Undefine the Unix macros for lib/mbedtls.

MBEDTLS_LIB_HASHING_ALT does nothing now, since 4.x has no crypto ALT
hooks. No defconfig turns it on.

Tested on qemu-arm64, riscv64, armv7 and x86_64: wget HTTPS with TLS
1.2, and the error cases. ut lib and bootefi selftest pass on
qemu-arm64.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 Makefile                                      |  26 +++-
 cmd/lwip/wget.c                               |  10 ++
 include/crypto/public_key.h                   |   3 +-
 include/u-boot/md5.h                          |   3 +-
 include/u-boot/sha1.h                         |   2 +-
 include/u-boot/sha256.h                       |   2 +-
 include/u-boot/sha512.h                       |   3 +-
 .../src/apps/altcp_tls/altcp_tls_mbedtls.c    |  36 +----
 lib/mbedtls/.gitignore                        |   1 +
 lib/mbedtls/Makefile                          | 133 ++++++++++++-----
 lib/mbedtls/ecdsa.c                           |   4 +-
 lib/mbedtls/mbedtls_def_config.h              | 128 +----------------
 lib/mbedtls/pkcs7_parser.c                    |   6 +-
 lib/mbedtls/platform_entropy.c                |  35 +++++
 lib/mbedtls/public_key.c                      |   5 +
 lib/mbedtls/sha256.c                          |  34 +++--
 lib/mbedtls/tf_psa_crypto_def_config.h        | 135 ++++++++++++++++++
 lib/mbedtls/x509_cert_parser.c                |   6 +-
 net/lwip/wget.c                               |  24 ----
 19 files changed, 363 insertions(+), 233 deletions(-)
 create mode 100644 lib/mbedtls/.gitignore
 create mode 100644 lib/mbedtls/platform_entropy.c
 create mode 100644 lib/mbedtls/tf_psa_crypto_def_config.h

diff --git a/Makefile b/Makefile
index 15232d236cfc..3ded8fec895a 100644
--- a/Makefile
+++ b/Makefile
@@ -515,10 +515,21 @@ UBOOTINCLUDE    := \
 	$(if $(building_out_of_srctree), -I$(srctree)/include) \
 	$(if $(CONFIG_$(XPL_)MBEDTLS_LIB), \
 		"-DMBEDTLS_CONFIG_FILE=\"mbedtls_def_config.h\"" \
+		"-DTF_PSA_CRYPTO_CONFIG_FILE=\"tf_psa_crypto_def_config.h\"" \
 		-I$(srctree)/lib/mbedtls \
 		-I$(srctree)/lib/mbedtls/port \
 		-I$(srctree)/lib/mbedtls/external/mbedtls \
-		-I$(srctree)/lib/mbedtls/external/mbedtls/include) \
+		-I$(srctree)/lib/mbedtls/external/mbedtls/include \
+		-I$(srctree)/lib/mbedtls/external/mbedtls/library \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/include \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/drivers/builtin/include \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/drivers/builtin/src \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/drivers/pqcp/include \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/core \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/dispatch \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/utilities \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/platform \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/extras) \
 	$(if $(CONFIG_$(PHASE_)SYS_THUMB_BUILD), \
 		$(if $(CONFIG_HAS_THUMB2), \
 			$(if $(CONFIG_CPU_V7M_V8M), \
@@ -1049,10 +1060,21 @@ UBOOTINCLUDE    := \
 	$(if $(building_out_of_srctree), -I$(srctree)/include) \
 	$(if $(CONFIG_$(XPL_)MBEDTLS_LIB), \
 		"-DMBEDTLS_CONFIG_FILE=\"mbedtls_def_config.h\"" \
+		"-DTF_PSA_CRYPTO_CONFIG_FILE=\"tf_psa_crypto_def_config.h\"" \
 		-I$(srctree)/lib/mbedtls \
 		-I$(srctree)/lib/mbedtls/port \
 		-I$(srctree)/lib/mbedtls/external/mbedtls \
-		-I$(srctree)/lib/mbedtls/external/mbedtls/include) \
+		-I$(srctree)/lib/mbedtls/external/mbedtls/include \
+		-I$(srctree)/lib/mbedtls/external/mbedtls/library \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/include \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/drivers/builtin/include \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/drivers/builtin/src \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/drivers/pqcp/include \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/core \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/dispatch \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/utilities \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/platform \
+		-I$(srctree)/lib/mbedtls/external/tf-psa-crypto/extras) \
 	$(if $(CONFIG_$(PHASE_)SYS_THUMB_BUILD), \
 		$(if $(CONFIG_HAS_THUMB2), \
 			$(if $(CONFIG_CPU_V7M_V8M), \
diff --git a/cmd/lwip/wget.c b/cmd/lwip/wget.c
index 63f6cf4bd8ff..81e8534cacdc 100644
--- a/cmd/lwip/wget.c
+++ b/cmd/lwip/wget.c
@@ -17,6 +17,7 @@
 #include <linux/ctype.h>
 #include <linux/sizes.h>
 #endif
+#include <psa/crypto.h>
 
 U_BOOT_CMD(wget, 9, 1, do_wget,
 	   "boot image via network using HTTP/HTTPS protocol"
@@ -80,6 +81,15 @@ static int _set_cacert(const void *addr, size_t sz)
 
 	memcpy(cacert, (void *)addr, sz);
 
+	if (psa_crypto_init() != PSA_SUCCESS) {
+		if (!wget_info->silent)
+			printf("Cannot initialize PSA crypto\n");
+		free(cacert);
+		cacert = NULL;
+		cacert_size = 0;
+		return CMD_RET_FAILURE;
+	}
+
 	mbedtls_x509_crt_init(&crt);
 	ret = mbedtls_x509_crt_parse(&crt, cacert, cacert_size);
 	if (ret) {
diff --git a/include/crypto/public_key.h b/include/crypto/public_key.h
index 25cfb68adce5..f6663bab9127 100644
--- a/include/crypto/public_key.h
+++ b/include/crypto/public_key.h
@@ -13,8 +13,9 @@
 #ifdef __UBOOT__
 #include <linux/types.h>
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509)
-#include <library/common.h>
+#include "mbedtls_options.h"
 #include <mbedtls/pk.h>
+#include <mbedtls/private/pk_private.h>
 #include <mbedtls/x509_crt.h>
 #include <mbedtls/md.h>
 #endif
diff --git a/include/u-boot/md5.h b/include/u-boot/md5.h
index 2a52e1690512..474b583fc1cf 100644
--- a/include/u-boot/md5.h
+++ b/include/u-boot/md5.h
@@ -9,7 +9,8 @@
 #include <linux/kconfig.h>
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-#include <mbedtls/md5.h>
+#include "mbedtls_options.h"
+#include <mbedtls/private/md5.h>
 #endif
 #include "compiler.h"
 
diff --git a/include/u-boot/sha1.h b/include/u-boot/sha1.h
index c2d62e9cf0f5..6da1a28090ad 100644
--- a/include/u-boot/sha1.h
+++ b/include/u-boot/sha1.h
@@ -19,7 +19,7 @@
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
 #include "mbedtls_options.h"
-#include <mbedtls/sha1.h>
+#include <mbedtls/private/sha1.h>
 #endif
 
 #ifdef __cplusplus
diff --git a/include/u-boot/sha256.h b/include/u-boot/sha256.h
index 2d86508332e5..5c2737796a1f 100644
--- a/include/u-boot/sha256.h
+++ b/include/u-boot/sha256.h
@@ -8,7 +8,7 @@
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
 #include "mbedtls_options.h"
-#include <mbedtls/sha256.h>
+#include <mbedtls/private/sha256.h>
 #endif
 
 #define SHA224_SUM_LEN	28
diff --git a/include/u-boot/sha512.h b/include/u-boot/sha512.h
index f5757bce5440..d92ca62aed63 100644
--- a/include/u-boot/sha512.h
+++ b/include/u-boot/sha512.h
@@ -5,7 +5,8 @@
 #include <linux/types.h>
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-#include <mbedtls/sha512.h>
+#include "mbedtls_options.h"
+#include <mbedtls/private/sha512.h>
 #endif
 
 #define SHA384_SUM_LEN          48
diff --git a/lib/lwip/lwip/src/apps/altcp_tls/altcp_tls_mbedtls.c b/lib/lwip/lwip/src/apps/altcp_tls/altcp_tls_mbedtls.c
index 950014f8b1ee..6b470c5b041e 100644
--- a/lib/lwip/lwip/src/apps/altcp_tls/altcp_tls_mbedtls.c
+++ b/lib/lwip/lwip/src/apps/altcp_tls/altcp_tls_mbedtls.c
@@ -70,8 +70,6 @@
 #include "altcp_tls_mbedtls_mem.h"
 
 /* @todo: which includes are really needed? */
-#include "mbedtls/entropy.h"
-#include "mbedtls/ctr_drbg.h"
 #include "mbedtls/x509.h"
 #include "mbedtls/ssl.h"
 #include "mbedtls/net_sockets.h"
@@ -79,20 +77,12 @@
 #include "mbedtls/debug.h"
 #include "mbedtls/platform.h"
 #include "mbedtls/memory_buffer_alloc.h"
+#include "psa/crypto.h"
 #include "mbedtls/ssl_cache.h"
 #include "mbedtls/ssl_ticket.h"
 
 #include <string.h>
 
-#ifndef ALTCP_MBEDTLS_ENTROPY_PTR
-#define ALTCP_MBEDTLS_ENTROPY_PTR   NULL
-#endif
-#ifndef ALTCP_MBEDTLS_ENTROPY_LEN
-#define ALTCP_MBEDTLS_ENTROPY_LEN   0
-#endif
-#ifndef ALTCP_MBEDTLS_RNG_FN
-#define ALTCP_MBEDTLS_RNG_FN   mbedtls_entropy_func
-#endif
 
 /* Variable prototype, the actual declaration is at the end of this file
    since it contains pointers to static functions declared here */
@@ -120,8 +110,6 @@ struct altcp_tls_config {
 
 /** Entropy and random generator are shared by all mbedTLS configuration */
 struct altcp_tls_entropy_rng {
-  mbedtls_entropy_context entropy;
-  mbedtls_ctr_drbg_context ctr_drbg;
   int ref;
 };
 static struct altcp_tls_entropy_rng *altcp_tls_entropy_rng;
@@ -758,18 +746,11 @@ altcp_mbedtls_ref_entropy(void)
   if (!altcp_tls_entropy_rng) {
     altcp_tls_entropy_rng = (struct altcp_tls_entropy_rng *)altcp_mbedtls_alloc_config(sizeof(struct altcp_tls_entropy_rng));
     if (altcp_tls_entropy_rng) {
-      int ret;
+      psa_status_t status;
       altcp_tls_entropy_rng->ref = 1;
-      mbedtls_entropy_init(&altcp_tls_entropy_rng->entropy);
-      mbedtls_ctr_drbg_init(&altcp_tls_entropy_rng->ctr_drbg);
-      /* Seed the RNG, only once */
-      ret = mbedtls_ctr_drbg_seed(&altcp_tls_entropy_rng->ctr_drbg,
-                                  ALTCP_MBEDTLS_RNG_FN, &altcp_tls_entropy_rng->entropy,
-                                  ALTCP_MBEDTLS_ENTROPY_PTR, ALTCP_MBEDTLS_ENTROPY_LEN);
-      if (ret != 0) {
-        LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_ctr_drbg_seed failed: %d\n", ret));
-        mbedtls_ctr_drbg_free(&altcp_tls_entropy_rng->ctr_drbg);
-        mbedtls_entropy_free(&altcp_tls_entropy_rng->entropy);
+      status = psa_crypto_init();
+      if (status != PSA_SUCCESS) {
+        LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("psa_crypto_init failed: %d\n", (int)status));
         altcp_mbedtls_free_config(altcp_tls_entropy_rng);
         altcp_tls_entropy_rng = NULL;
         return ERR_ARG;
@@ -860,7 +841,6 @@ altcp_tls_create_config(int is_server, u8_t cert_count, u8_t pkey_count, int hav
   }
   mbedtls_ssl_conf_authmode(&conf->conf, authmode);
 
-  mbedtls_ssl_conf_rng(&conf->conf, mbedtls_ctr_drbg_random, &altcp_tls_entropy_rng->ctr_drbg);
 #if ALTCP_MBEDTLS_LIB_DEBUG != LWIP_DBG_OFF
   mbedtls_ssl_conf_dbg(&conf->conf, altcp_mbedtls_debug, stdout);
 #endif
@@ -929,7 +909,7 @@ err_t altcp_tls_config_server_add_privkey_cert(struct altcp_tls_config *config,
     return ERR_VAL;
   }
 
-  ret = mbedtls_pk_parse_key(pkey, (const unsigned char *) privkey, privkey_len, privkey_pass, privkey_pass_len, mbedtls_ctr_drbg_random, &altcp_tls_entropy_rng->ctr_drbg);
+  ret = mbedtls_pk_parse_key(pkey, (const unsigned char *) privkey, privkey_len, privkey_pass, privkey_pass_len);
   if (ret != 0) {
     LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_pk_parse_public_key failed: %d\n", ret));
     mbedtls_x509_crt_free(srvcert);
@@ -1034,7 +1014,7 @@ altcp_tls_create_config_client_2wayauth(const u8_t *ca, size_t ca_len, const u8_
   }
 
   mbedtls_pk_init(conf->pkey);
-  ret = mbedtls_pk_parse_key(conf->pkey, privkey, privkey_len, privkey_pass, privkey_pass_len, mbedtls_ctr_drbg_random, &altcp_tls_entropy_rng->ctr_drbg);
+  ret = mbedtls_pk_parse_key(conf->pkey, privkey, privkey_len, privkey_pass, privkey_pass_len);
   if (ret != 0) {
     LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_pk_parse_key failed: %d 0x%x\n", ret, -1*ret));
     altcp_tls_free_config(conf);
@@ -1089,8 +1069,6 @@ altcp_tls_free_entropy(void)
   LWIP_ASSERT_CORE_LOCKED();
 
   if (altcp_tls_entropy_rng && altcp_tls_entropy_rng->ref == 0) {
-    mbedtls_ctr_drbg_free(&altcp_tls_entropy_rng->ctr_drbg);
-    mbedtls_entropy_free(&altcp_tls_entropy_rng->entropy);
     altcp_mbedtls_free_config(altcp_tls_entropy_rng);
     altcp_tls_entropy_rng = NULL;
   }
diff --git a/lib/mbedtls/.gitignore b/lib/mbedtls/.gitignore
new file mode 100644
index 000000000000..9e0adcc107c6
--- /dev/null
+++ b/lib/mbedtls/.gitignore
@@ -0,0 +1 @@
+/generated/
diff --git a/lib/mbedtls/Makefile b/lib/mbedtls/Makefile
index b96db812afcf..592bb0d0870e 100644
--- a/lib/mbedtls/Makefile
+++ b/lib/mbedtls/Makefile
@@ -5,6 +5,9 @@
 
 MBEDTLS_LIB_DIR = external/mbedtls/library
 
+# U-Boot is not a Unix-like platform, there is no getpid() or fork()
+ccflags-y += -U__unix__ -U__unix -Uunix
+
 # shim layer for hash
 obj-$(CONFIG_$(PHASE_)MD5_MBEDTLS) += md5.o
 obj-$(CONFIG_$(PHASE_)SHA1_MBEDTLS) += sha1.o
@@ -24,45 +27,104 @@ obj-$(CONFIG_$(PHASE_)MSCODE_PARSER_MBEDTLS) += mscode_parser.o
 obj-$(CONFIG_$(PHASE_)RSA_PUBLIC_KEY_PARSER_MBEDTLS) += rsa_helper.o
 
 # MbedTLS crypto library
+TF_PSA_DIR = external/tf-psa-crypto
+BUILTIN_DIR = $(TF_PSA_DIR)/drivers/builtin/src
+
+# Files that Mbed TLS makes with Python scripts, see requirements.txt
+GEN_DIR = generated
+TF_PSA_SRC = $(srctree)/$(src)/$(TF_PSA_DIR)
+MBEDTLS_SRC = $(srctree)/$(src)/external/mbedtls
+FRAMEWORK_SCRIPTS = $(srctree)/$(src)/external/framework/scripts
+
+ccflags-y += -I$(obj)/$(GEN_DIR)
+clean-files += $(GEN_DIR)
+
+quiet_cmd_gen_psa_wrappers = GEN     $(obj)/$(GEN_DIR)/psa_crypto_driver_wrappers*
+      cmd_gen_psa_wrappers = mkdir -p $(obj)/$(GEN_DIR) && \
+	PYTHONPATH=$(FRAMEWORK_SCRIPTS) $(PYTHON3) \
+	$(TF_PSA_SRC)/scripts/generate_driver_wrappers.py \
+	--project-root $(TF_PSA_SRC) $(obj)/$(GEN_DIR)
+
+$(obj)/$(GEN_DIR)/psa_crypto_driver_wrappers.h: \
+		$(TF_PSA_SRC)/scripts/generate_driver_wrappers.py \
+		$(wildcard $(TF_PSA_SRC)/scripts/data_files/driver_templates/*) \
+		$(wildcard $(TF_PSA_SRC)/scripts/data_files/driver_jsons/*)
+	$(call cmd,gen_psa_wrappers)
+
+# The same script makes both files
+$(obj)/$(GEN_DIR)/psa_crypto_driver_wrappers_no_static.c: \
+		$(obj)/$(GEN_DIR)/psa_crypto_driver_wrappers.h ;
+
+$(obj)/$(TF_PSA_DIR)/core/psa_crypto.o: \
+		$(obj)/$(GEN_DIR)/psa_crypto_driver_wrappers.h
+
+quiet_cmd_gen_ssl_debug = GEN     $@
+      cmd_gen_ssl_debug = mkdir -p $(obj)/$(GEN_DIR) && \
+	$(PYTHON3) $(FRAMEWORK_SCRIPTS)/generate_ssl_debug_helpers.py \
+	--mbedtls-root $(MBEDTLS_SRC) $(obj)/$(GEN_DIR)
+
+$(obj)/$(GEN_DIR)/ssl_debug_helpers_generated.c: \
+		$(FRAMEWORK_SCRIPTS)/generate_ssl_debug_helpers.py \
+		$(MBEDTLS_SRC)/include/mbedtls/ssl.h
+	$(call cmd,gen_ssl_debug)
+
 obj-$(CONFIG_$(XPL_)MBEDTLS_LIB) += mbedtls_lib_crypto.o
 mbedtls_lib_crypto-y := \
-	$(MBEDTLS_LIB_DIR)/platform_util.o \
-	$(MBEDTLS_LIB_DIR)/constant_time.o \
-	$(MBEDTLS_LIB_DIR)/md.o
-
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)MD5_MBEDTLS) += $(MBEDTLS_LIB_DIR)/md5.o
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA1_MBEDTLS) += $(MBEDTLS_LIB_DIR)/sha1.o
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA256_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/sha256.o
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA512_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/sha512.o
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)HKDF_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/hkdf.o
+	$(TF_PSA_DIR)/platform/platform_util.o \
+	$(TF_PSA_DIR)/utilities/constant_time.o \
+	$(TF_PSA_DIR)/extras/md.o
+
+mbedtls_lib_crypto-$(CONFIG_$(PHASE_)MD5_MBEDTLS) += $(BUILTIN_DIR)/md5.o
+mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA1_MBEDTLS) += $(BUILTIN_DIR)/sha1.o
+mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA256_MBEDTLS) += $(BUILTIN_DIR)/sha256.o
+mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA512_MBEDTLS) += $(BUILTIN_DIR)/sha512.o
+
+# PSA crypto core, for HKDF, X509 and TLS
+ifneq ($(CONFIG_$(PHASE_)HKDF_MBEDTLS)$(CONFIG_$(XPL_)MBEDTLS_LIB_X509)$(CONFIG_$(XPL_)MBEDTLS_LIB_TLS),)
+mbedtls_lib_crypto-y += \
+	platform_entropy.o \
+	$(TF_PSA_DIR)/core/psa_crypto.o \
+	$(TF_PSA_DIR)/core/psa_crypto_client.o \
+	$(GEN_DIR)/psa_crypto_driver_wrappers_no_static.o \
+	$(TF_PSA_DIR)/core/psa_crypto_random.o \
+	$(TF_PSA_DIR)/core/psa_crypto_slot_management.o \
+	$(TF_PSA_DIR)/core/psa_util.o \
+	$(BUILTIN_DIR)/psa_crypto_hash.o \
+	$(BUILTIN_DIR)/psa_crypto_mac.o \
+	$(BUILTIN_DIR)/psa_crypto_ecp.o \
+	$(BUILTIN_DIR)/psa_crypto_rsa.o \
+	$(BUILTIN_DIR)/psa_util_internal.o \
+	$(BUILTIN_DIR)/ctr_drbg.o \
+	$(BUILTIN_DIR)/entropy.o \
+	$(BUILTIN_DIR)/entropy_poll.o \
+	$(BUILTIN_DIR)/aes.o \
+	$(BUILTIN_DIR)/block_cipher.o
+endif
 
 # MbedTLS X509 library
 obj-$(CONFIG_$(XPL_)MBEDTLS_LIB_X509) += mbedtls_lib_x509.o
-mbedtls_lib_x509-y := $(MBEDTLS_LIB_DIR)/x509.o
+mbedtls_lib_x509-y := $(MBEDTLS_LIB_DIR)/x509.o $(MBEDTLS_LIB_DIR)/x509_oid.o
 mbedtls_lib_x509-$(CONFIG_$(PHASE_)ECC_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/ecp.o \
-	$(MBEDTLS_LIB_DIR)/ecp_curves.o \
-	$(MBEDTLS_LIB_DIR)/ecp_curves_new.o \
-	$(MBEDTLS_LIB_DIR)/pk_ecc.o
+	$(BUILTIN_DIR)/ecp.o \
+	$(BUILTIN_DIR)/ecp_curves.o \
+	$(TF_PSA_DIR)/extras/pk_ecc.o
 mbedtls_lib_x509-$(CONFIG_$(PHASE_)ECDSA_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/ecdsa.o
+	$(BUILTIN_DIR)/ecdsa.o
 mbedtls_lib_x509-$(CONFIG_$(PHASE_)BIGNUM_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/bignum.o \
-	$(MBEDTLS_LIB_DIR)/bignum_core.o
+	$(BUILTIN_DIR)/bignum.o \
+	$(BUILTIN_DIR)/bignum_core.o
 mbedtls_lib_x509-$(CONFIG_$(PHASE_)ASN1_DECODER_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/asn1parse.o \
-	$(MBEDTLS_LIB_DIR)/asn1write.o \
-	$(MBEDTLS_LIB_DIR)/oid.o
+	$(TF_PSA_DIR)/utilities/asn1parse.o \
+	$(TF_PSA_DIR)/utilities/asn1write.o \
+	$(TF_PSA_DIR)/utilities/oid.o
 mbedtls_lib_x509-$(CONFIG_$(PHASE_)RSA_PUBLIC_KEY_PARSER_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/rsa.o \
-	$(MBEDTLS_LIB_DIR)/rsa_alt_helpers.o
+	$(BUILTIN_DIR)/rsa.o \
+	$(BUILTIN_DIR)/rsa_alt_helpers.o \
+	$(TF_PSA_DIR)/extras/pk_rsa.o
 mbedtls_lib_x509-$(CONFIG_$(PHASE_)ASYMMETRIC_PUBLIC_KEY_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/pk.o \
-	$(MBEDTLS_LIB_DIR)/pk_wrap.o \
-	$(MBEDTLS_LIB_DIR)/pkparse.o
+	$(TF_PSA_DIR)/extras/pk.o \
+	$(TF_PSA_DIR)/extras/pk_wrap.o \
+	$(TF_PSA_DIR)/extras/pkparse.o
 mbedtls_lib_x509-$(CONFIG_$(PHASE_)X509_CERTIFICATE_PARSER_MBEDTLS) += \
 	$(MBEDTLS_LIB_DIR)/x509_crl.o \
 	$(MBEDTLS_LIB_DIR)/x509_crt.o
@@ -79,17 +141,12 @@ mbedtls_lib_tls-y := \
 	$(MBEDTLS_LIB_DIR)/ssl_ciphersuites.o \
 	$(MBEDTLS_LIB_DIR)/ssl_client.o \
 	$(MBEDTLS_LIB_DIR)/ssl_cookie.o \
-	$(MBEDTLS_LIB_DIR)/ssl_debug_helpers_generated.o \
+	$(GEN_DIR)/ssl_debug_helpers_generated.o \
 	$(MBEDTLS_LIB_DIR)/ssl_msg.o \
 	$(MBEDTLS_LIB_DIR)/ssl_ticket.o \
 	$(MBEDTLS_LIB_DIR)/ssl_tls.o \
 	$(MBEDTLS_LIB_DIR)/ssl_tls12_client.o \
-	$(MBEDTLS_LIB_DIR)/hmac_drbg.o \
-	$(MBEDTLS_LIB_DIR)/ctr_drbg.o \
-	$(MBEDTLS_LIB_DIR)/entropy.o \
-	$(MBEDTLS_LIB_DIR)/entropy_poll.o \
-	$(MBEDTLS_LIB_DIR)/aes.o \
-	$(MBEDTLS_LIB_DIR)/cipher.o \
-	$(MBEDTLS_LIB_DIR)/cipher_wrap.o \
-	$(MBEDTLS_LIB_DIR)/ecdh.o \
-	$(MBEDTLS_LIB_DIR)/gcm.o \
+	$(BUILTIN_DIR)/hmac_drbg.o \
+	$(BUILTIN_DIR)/gcm.o \
+	$(BUILTIN_DIR)/psa_crypto_aead.o \
+	$(BUILTIN_DIR)/psa_crypto_cipher.o
diff --git a/lib/mbedtls/ecdsa.c b/lib/mbedtls/ecdsa.c
index ca4e572e638c..de068383c5b9 100644
--- a/lib/mbedtls/ecdsa.c
+++ b/lib/mbedtls/ecdsa.c
@@ -11,8 +11,8 @@
 #include <crypto/internal/ecdsa.h>
 
 #include "mbedtls_options.h" /* required to access private fields */
-#include <mbedtls/ecdsa.h>
-#include <mbedtls/ecp.h>
+#include <mbedtls/private/ecdsa.h>
+#include <mbedtls/private/ecp.h>
 
 static mbedtls_ecp_group_id ecdsa_search_group_id(const char *curve_name)
 {
diff --git a/lib/mbedtls/mbedtls_def_config.h b/lib/mbedtls/mbedtls_def_config.h
index d15184b3d87c..b266ac3fd945 100644
--- a/lib/mbedtls/mbedtls_def_config.h
+++ b/lib/mbedtls/mbedtls_def_config.h
@@ -7,164 +7,48 @@
  * please refer to:
  * external/mbedtls/include/mbedtls/mbedtls_config.h
  *
+ * The crypto options are in tf_psa_crypto_def_config.h.
+ *
  * Copyright (c) 2024 Linaro Limited
  * Author: Raymond Mao <raymond.mao@linaro.org>
  */
 
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB)
-
-#if CONFIG_IS_ENABLED(MD5)
-#define MBEDTLS_MD_C
-#define MBEDTLS_MD5_C
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_HASHING_ALT)
-#define MBEDTLS_MD5_ALT
-#endif
-#endif
-
-#if CONFIG_IS_ENABLED(SHA1)
-#define MBEDTLS_MD_C
-#define MBEDTLS_SHA1_C
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_HASHING_ALT)
-#define MBEDTLS_SHA1_ALT
-#endif
-#endif
+#define MBEDTLS_CONFIG_VERSION 0x04000000
 
-#if CONFIG_IS_ENABLED(SHA256)
-#define MBEDTLS_MD_C
-#define MBEDTLS_SHA256_C
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_HASHING_ALT)
-#define MBEDTLS_SHA256_ALT
-#endif
-#if CONFIG_IS_ENABLED(SHA256_SMALLER)
-#define MBEDTLS_SHA256_SMALLER
-#endif
-#endif
-
-#if CONFIG_IS_ENABLED(SHA384)
-#define MBEDTLS_MD_C
-#define MBEDTLS_SHA384_C
-#endif
-
-#if CONFIG_IS_ENABLED(SHA512)
-#define MBEDTLS_MD_C
-#define MBEDTLS_SHA512_C
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_HASHING_ALT)
-#define MBEDTLS_SHA512_ALT
-#endif
-#if CONFIG_IS_ENABLED(SHA512_SMALLER)
-#define MBEDTLS_SHA512_SMALLER
-#endif
-#endif
-
-#if CONFIG_IS_ENABLED(HKDF_MBEDTLS)
-#define MBEDTLS_HKDF_C
-#endif
+#if CONFIG_IS_ENABLED(MBEDTLS_LIB)
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509)
 
-#if CONFIG_IS_ENABLED(BIGNUM_MBEDTLS)
-#define MBEDTLS_BIGNUM_C
-/* The private libgcc has no 128-bit division (__udivti3) */
-#if IS_ENABLED(CONFIG_USE_PRIVATE_LIBGCC) && defined(__SIZEOF_INT128__)
-#define MBEDTLS_NO_UDBL_DIVISION
-#endif
-#endif
-
-#if CONFIG_IS_ENABLED(ECC_MBEDTLS)
-#define MBEDTLS_ECP_C
-#define MBEDTLS_ECP_DP_SECP192R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP224R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP256R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP384R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP521R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP192K1_ENABLED
-#define MBEDTLS_ECP_DP_SECP224K1_ENABLED
-#define MBEDTLS_ECP_DP_SECP256K1_ENABLED
-#define MBEDTLS_ECP_DP_BP256R1_ENABLED
-#define MBEDTLS_ECP_DP_BP384R1_ENABLED
-#define MBEDTLS_ECP_DP_BP512R1_ENABLED
-#endif
-
 #if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER)
 #define MBEDTLS_X509_USE_C
 #define MBEDTLS_X509_CRT_PARSE_C
 #define MBEDTLS_X509_CRL_PARSE_C
 #endif
 
-#if CONFIG_IS_ENABLED(ASYMMETRIC_PUBLIC_KEY_SUBTYPE)
-#define MBEDTLS_PK_C
-#define MBEDTLS_PK_PARSE_C
-#endif
-
-#if CONFIG_IS_ENABLED(RSA_PUBLIC_KEY_PARSER)
-#define MBEDTLS_RSA_C
-#define MBEDTLS_PKCS1_V15
-#endif
-
 #if CONFIG_IS_ENABLED(PKCS7_MESSAGE_PARSER)
 #define MBEDTLS_PKCS7_C
 #endif
 
-#if CONFIG_IS_ENABLED(ASN1_DECODER)
-#define MBEDTLS_OID_C
-#define MBEDTLS_ASN1_PARSE_C
-#define MBEDTLS_ASN1_WRITE_C
-#endif
-
-#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
-#define MBEDTLS_ECDSA_C
-#endif
-
 #endif /* #if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509) */
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_TLS)
-#include "rtc.h"
-
-/* Generic options */
-#define MBEDTLS_ENTROPY_HARDWARE_ALT
-#define MBEDTLS_PLATFORM_C
 #define MBEDTLS_SSL_CLI_C
 #define MBEDTLS_SSL_TLS_C
-#define MBEDTLS_CIPHER_C
-#define MBEDTLS_MD_C
-#define MBEDTLS_CTR_DRBG_C
-#define MBEDTLS_AES_C
-#define MBEDTLS_ENTROPY_C
-#define MBEDTLS_NO_PLATFORM_ENTROPY
 #define MBEDTLS_SSL_PROTO_TLS1_2
 #if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER)
 #define MBEDTLS_SSL_SERVER_NAME_INDICATION
 #endif
 #define MBEDTLS_KEY_EXCHANGE_PSK_ENABLED
 
-/* RSA */
 #if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER) && \
 	CONFIG_IS_ENABLED(RSA_PUBLIC_KEY_PARSER)
-#define MBEDTLS_KEY_EXCHANGE_RSA_ENABLED
 #define MBEDTLS_KEY_EXCHANGE_ECDHE_RSA_ENABLED
-#define MBEDTLS_KEY_EXCHANGE_ECDH_RSA_ENABLED
-#endif
-#define MBEDTLS_GCM_C
-
-/* ECDSA */
-#if CONFIG_IS_ENABLED(ASN1_DECODER)
-#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
-#define MBEDTLS_ECDSA_C
-#endif /* #if CONFIG_IS_ENABLED(ECDSA_MBEDTLS) */
-#define MBEDTLS_ECP_C
-#define MBEDTLS_ECDH_C
 #endif
-#define MBEDTLS_ECDSA_DETERMINISTIC
-#define MBEDTLS_HMAC_DRBG_C
 
-#define MBEDTLS_CAN_ECDH
-#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
-#define MBEDTLS_PK_CAN_ECDSA_SIGN
-#if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER)
-#define MBEDTLS_KEY_EXCHANGE_ECDH_ECDSA_ENABLED
+#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS) && \
+	CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER)
 #define MBEDTLS_KEY_EXCHANGE_ECDHE_ECDSA_ENABLED
 #endif
-#endif /* #if CONFIG_IS_ENABLED(ECDSA_MBEDTLS) */
 
 #endif /* #if CONFIG_IS_ENABLED(MBEDTLS_LIB_TLS) */
 
diff --git a/lib/mbedtls/pkcs7_parser.c b/lib/mbedtls/pkcs7_parser.c
index 0d68afc6ffe5..c4a955df2d5e 100644
--- a/lib/mbedtls/pkcs7_parser.c
+++ b/lib/mbedtls/pkcs7_parser.c
@@ -11,6 +11,7 @@
 #include <linux/err.h>
 #include <crypto/public_key.h>
 #include <crypto/pkcs7_parser.h>
+#include <psa/crypto.h>
 
 static void pkcs7_free_mbedtls_ctx(struct pkcs7_mbedtls_ctx *ctx)
 {
@@ -299,7 +300,7 @@ static int x509_populate_sinfo(struct pkcs7_message *msg,
 	 * No information related to public key algorithm under MbedTLS signer
 	 * info. Assume that we are using RSA.
 	 */
-	ret = mbedtls_oid_get_md_alg(&mb_sinfo->alg_identifier, &md_alg);
+	ret = mbedtls_x509_oid_get_md_alg(&mb_sinfo->alg_identifier, &md_alg);
 	if (ret)
 		goto out_err_sinfo;
 	s->pkey_algo = "rsa";
@@ -453,6 +454,9 @@ struct pkcs7_message *pkcs7_parse_message(const void *data, size_t datalen)
 	struct x509_certificate **cert;
 	struct pkcs7_signed_info **sinfos;
 
+	if (psa_crypto_init() != PSA_SUCCESS)
+		return ERR_PTR(-EIO);
+
 	msg = kzalloc(sizeof(*msg), GFP_KERNEL);
 	if (!msg) {
 		ret = -ENOMEM;
diff --git a/lib/mbedtls/platform_entropy.c b/lib/mbedtls/platform_entropy.c
new file mode 100644
index 000000000000..c246e304daf4
--- /dev/null
+++ b/lib/mbedtls/platform_entropy.c
@@ -0,0 +1,35 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Entropy source for the TF-PSA-Crypto random generator
+ */
+#include <dm/uclass.h>
+#include <log.h>
+#include <rng.h>
+#include <mbedtls/platform.h>
+
+int mbedtls_platform_get_entropy(psa_driver_get_entropy_flags_t flags,
+				 size_t *estimate_bits,
+				 unsigned char *output, size_t output_size)
+{
+	struct udevice *dev;
+	int ret;
+
+	*estimate_bits = 0;
+
+	if (flags)
+		return PSA_ERROR_NOT_SUPPORTED;
+
+	ret = uclass_get_device(UCLASS_RNG, 0, &dev);
+	if (ret) {
+		log_err("Failed to get an rng: %d\n", ret);
+		return PSA_ERROR_INSUFFICIENT_ENTROPY;
+	}
+
+	ret = dm_rng_read(dev, output, output_size);
+	if (ret)
+		return PSA_ERROR_INSUFFICIENT_ENTROPY;
+
+	*estimate_bits = 8 * output_size;
+
+	return 0;
+}
diff --git a/lib/mbedtls/public_key.c b/lib/mbedtls/public_key.c
index 5f73b99d4f2e..59671db32913 100644
--- a/lib/mbedtls/public_key.c
+++ b/lib/mbedtls/public_key.c
@@ -8,6 +8,7 @@
 
 #include <linux/compat.h>
 #include <crypto/public_key.h>
+#include <psa/crypto.h>
 
 int public_key_verify_signature(const struct public_key *pkey,
 				const struct public_key_signature *sig)
@@ -54,6 +55,10 @@ int public_key_verify_signature(const struct public_key *pkey,
 		mb_hash_algo = MBEDTLS_MD_SHA512;
 	else	/* Unknown or unsupported hash algorithm */
 		return -EINVAL;
+
+	if (psa_crypto_init() != PSA_SUCCESS)
+		return -EIO;
+
 	/* Initialize the mbedtls_pk_context with RSA key type */
 	mbedtls_pk_init(&pk_ctx);
 
diff --git a/lib/mbedtls/sha256.c b/lib/mbedtls/sha256.c
index 59edcb517df5..49f07d37cdeb 100644
--- a/lib/mbedtls/sha256.c
+++ b/lib/mbedtls/sha256.c
@@ -13,7 +13,7 @@
 #include <mbedtls/md.h>
 
 #if CONFIG_IS_ENABLED(HKDF_MBEDTLS)
-#include <mbedtls/hkdf.h>
+#include <psa/crypto.h>
 #endif
 
 const u8 sha256_der_prefix[SHA256_DER_LEN] = {
@@ -59,15 +59,31 @@ int sha256_hkdf(const unsigned char *salt, int saltlen,
 		const unsigned char *info, int infolen,
 		unsigned char *output, int outputlen)
 {
-	const mbedtls_md_info_t *md;
+	psa_key_derivation_operation_t op = PSA_KEY_DERIVATION_OPERATION_INIT;
+	psa_status_t status;
 
-	md = mbedtls_md_info_from_type(MBEDTLS_MD_SHA256);
-	if (!md)
-		return MBEDTLS_ERR_MD_FEATURE_UNAVAILABLE;
+	status = psa_crypto_init();
+	if (status != PSA_SUCCESS)
+		return -EIO;
+
+	status = psa_key_derivation_setup(&op, PSA_ALG_HKDF(PSA_ALG_SHA_256));
+	if (status == PSA_SUCCESS)
+		status = psa_key_derivation_input_bytes(&op,
+							PSA_KEY_DERIVATION_INPUT_SALT,
+							salt, saltlen);
+	if (status == PSA_SUCCESS)
+		status = psa_key_derivation_input_bytes(&op,
+							PSA_KEY_DERIVATION_INPUT_SECRET,
+							ikm, ikmlen);
+	if (status == PSA_SUCCESS)
+		status = psa_key_derivation_input_bytes(&op,
+							PSA_KEY_DERIVATION_INPUT_INFO,
+							info, infolen);
+	if (status == PSA_SUCCESS)
+		status = psa_key_derivation_output_bytes(&op, output, outputlen);
+
+	psa_key_derivation_abort(&op);
 
-	return mbedtls_hkdf(md, salt, saltlen,
-			    ikm, ikmlen,
-			    info, infolen,
-			    output, outputlen);
+	return status == PSA_SUCCESS ? 0 : -EIO;
 }
 #endif
diff --git a/lib/mbedtls/tf_psa_crypto_def_config.h b/lib/mbedtls/tf_psa_crypto_def_config.h
new file mode 100644
index 000000000000..c98b264a15e0
--- /dev/null
+++ b/lib/mbedtls/tf_psa_crypto_def_config.h
@@ -0,0 +1,135 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * TF-PSA-Crypto config file
+ *
+ * For more information about each build option, see
+ * external/tf-psa-crypto/include/psa/crypto_config.h
+ */
+
+#define TF_PSA_CRYPTO_CONFIG_VERSION 0x01000000
+
+#if CONFIG_IS_ENABLED(MBEDTLS_LIB)
+
+#define MBEDTLS_PLATFORM_C
+
+/* The private libgcc has no 128-bit division (__udivti3) */
+#if IS_ENABLED(CONFIG_USE_PRIVATE_LIBGCC) && defined(__SIZEOF_INT128__)
+#define MBEDTLS_NO_UDBL_DIVISION
+#endif
+
+#if CONFIG_IS_ENABLED(MD5)
+#define MBEDTLS_MD_C
+#define PSA_WANT_ALG_MD5 1
+#endif
+
+#if CONFIG_IS_ENABLED(SHA1)
+#define MBEDTLS_MD_C
+#define PSA_WANT_ALG_SHA_1 1
+#endif
+
+#if CONFIG_IS_ENABLED(SHA256)
+#define MBEDTLS_MD_C
+#define PSA_WANT_ALG_SHA_256 1
+#if CONFIG_IS_ENABLED(SHA256_SMALLER)
+#define MBEDTLS_SHA256_SMALLER
+#endif
+#endif
+
+#if CONFIG_IS_ENABLED(SHA384)
+#define MBEDTLS_MD_C
+#define PSA_WANT_ALG_SHA_384 1
+#endif
+
+#if CONFIG_IS_ENABLED(SHA512)
+#define MBEDTLS_MD_C
+#define PSA_WANT_ALG_SHA_512 1
+#if CONFIG_IS_ENABLED(SHA512_SMALLER)
+#define MBEDTLS_SHA512_SMALLER
+#endif
+#endif
+
+#if CONFIG_IS_ENABLED(HKDF_MBEDTLS) || \
+	CONFIG_IS_ENABLED(MBEDTLS_LIB_X509) || \
+	CONFIG_IS_ENABLED(MBEDTLS_LIB_TLS)
+#define MBEDTLS_PSA_CRYPTO_C
+#define MBEDTLS_PSA_DRIVER_GET_ENTROPY
+#define MBEDTLS_CTR_DRBG_C
+#define PSA_WANT_KEY_TYPE_AES 1
+#endif
+
+#if CONFIG_IS_ENABLED(HKDF_MBEDTLS)
+#define PSA_WANT_ALG_HMAC 1
+#define PSA_WANT_ALG_HKDF 1
+#endif
+
+#if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509)
+
+#if CONFIG_IS_ENABLED(ECC_MBEDTLS)
+#define PSA_WANT_KEY_TYPE_ECC_PUBLIC_KEY 1
+#define PSA_WANT_ECC_SECP_R1_256 1
+#define PSA_WANT_ECC_SECP_R1_384 1
+#define PSA_WANT_ECC_SECP_R1_521 1
+#define PSA_WANT_ECC_SECP_K1_256 1
+#define PSA_WANT_ECC_BRAINPOOL_P_R1_256 1
+#define PSA_WANT_ECC_BRAINPOOL_P_R1_384 1
+#define PSA_WANT_ECC_BRAINPOOL_P_R1_512 1
+#endif
+
+#if CONFIG_IS_ENABLED(ASYMMETRIC_PUBLIC_KEY_SUBTYPE)
+#define MBEDTLS_PK_C
+#define MBEDTLS_PK_PARSE_C
+#endif
+
+#if CONFIG_IS_ENABLED(RSA_PUBLIC_KEY_PARSER)
+#define PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY 1
+#define PSA_WANT_KEY_TYPE_RSA_KEY_PAIR_BASIC 1
+#define PSA_WANT_ALG_RSA_PKCS1V15_SIGN 1
+#endif
+
+#if CONFIG_IS_ENABLED(ASN1_DECODER)
+#define MBEDTLS_ASN1_PARSE_C
+#define MBEDTLS_ASN1_WRITE_C
+#endif
+
+#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
+#define PSA_WANT_ALG_ECDSA 1
+#endif
+
+#endif /* #if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509) */
+
+#if CONFIG_IS_ENABLED(MBEDTLS_LIB_TLS)
+#define MBEDTLS_PK_C
+#define MBEDTLS_PK_PARSE_C
+#define MBEDTLS_ASN1_PARSE_C
+#define MBEDTLS_ASN1_WRITE_C
+
+#define PSA_WANT_ALG_GCM 1
+#define PSA_WANT_KEY_TYPE_HMAC 1
+#define PSA_WANT_ALG_HMAC 1
+#define PSA_WANT_KEY_TYPE_DERIVE 1
+#define PSA_WANT_ALG_TLS12_PRF 1
+#define PSA_WANT_ALG_TLS12_PSK_TO_MS 1
+
+#define PSA_WANT_ALG_ECDH 1
+#define PSA_WANT_KEY_TYPE_ECC_PUBLIC_KEY 1
+#define PSA_WANT_KEY_TYPE_ECC_KEY_PAIR_BASIC 1
+#define PSA_WANT_KEY_TYPE_ECC_KEY_PAIR_IMPORT 1
+#define PSA_WANT_KEY_TYPE_ECC_KEY_PAIR_EXPORT 1
+#define PSA_WANT_KEY_TYPE_ECC_KEY_PAIR_GENERATE 1
+#define PSA_WANT_ECC_SECP_R1_256 1
+#define PSA_WANT_ECC_SECP_R1_384 1
+#define PSA_WANT_ECC_MONTGOMERY_255 1
+
+#define PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY 1
+#define PSA_WANT_KEY_TYPE_RSA_KEY_PAIR_BASIC 1
+#define PSA_WANT_ALG_RSA_PKCS1V15_SIGN 1
+#define PSA_WANT_ALG_RSA_PSS 1
+
+#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
+#define PSA_WANT_ALG_ECDSA 1
+#define PSA_WANT_ALG_DETERMINISTIC_ECDSA 1
+#endif
+
+#endif /* #if CONFIG_IS_ENABLED(MBEDTLS_LIB_TLS) */
+
+#endif /* #if CONFIG_IS_ENABLED(MBEDTLS_LIB) */
diff --git a/lib/mbedtls/x509_cert_parser.c b/lib/mbedtls/x509_cert_parser.c
index e163e16b9bce..768c11511675 100644
--- a/lib/mbedtls/x509_cert_parser.c
+++ b/lib/mbedtls/x509_cert_parser.c
@@ -9,6 +9,7 @@
 #include <linux/err.h>
 #include <crypto/public_key.h>
 #include <crypto/x509_parser.h>
+#include <psa/crypto.h>
 
 static void x509_free_mbedtls_ctx(struct x509_cert_mbedtls_ctx *ctx)
 {
@@ -115,7 +116,7 @@ static int x509_populate_signature_params(const mbedtls_x509_crt *cert,
 	 * supported by MbedTLS.
 	 */
 	switch (cert->sig_pk) {
-	case MBEDTLS_PK_RSA:
+	case MBEDTLS_PK_SIGALG_RSA_PKCS1V15:
 		s->pkey_algo = "rsa";
 		break;
 	default:
@@ -427,6 +428,9 @@ struct x509_certificate *x509_cert_parse(const void *data, size_t datalen)
 	struct x509_certificate *cert = NULL;
 	long ret;
 
+	if (psa_crypto_init() != PSA_SUCCESS)
+		return ERR_PTR(-EIO);
+
 	/* Parse DER encoded certificate */
 	mbedtls_x509_crt_init(&mbedtls_cert);
 	ret = mbedtls_x509_crt_parse_der(&mbedtls_cert, data, datalen);
diff --git a/net/lwip/wget.c b/net/lwip/wget.c
index e6c2707c4c14..7d656f3707fe 100644
--- a/net/lwip/wget.c
+++ b/net/lwip/wget.c
@@ -13,11 +13,9 @@
 #include "lwip/altcp_tls.h"
 #include <lwip/errno.h>
 #include <lwip/timeouts.h>
-#include <rng.h>
 #include <mapmem.h>
 #include <net.h>
 #include <time.h>
-#include <dm/uclass.h>
 
 #define SERVER_NAME_SIZE 254
 #define HTTP_PORT_DEFAULT 80
@@ -80,28 +78,6 @@ static void wget_lwip_set_file_size(u64_t rx_content_len)
 
 bool wget_validate_uri(char *uri);
 
-int mbedtls_hardware_poll(void *data, unsigned char *output, size_t len,
-			  size_t *olen)
-{
-	struct udevice *dev;
-	int ret;
-
-	*olen = 0;
-
-	ret = uclass_get_device(UCLASS_RNG, 0, &dev);
-	if (ret) {
-		log_err("Failed to get an rng: %d\n", ret);
-		return ret;
-	}
-	ret = dm_rng_read(dev, output, len);
-	if (ret)
-		return ret;
-
-	*olen = len;
-
-	return 0;
-}
-
 static int parse_url(char *url, char *host, u16 *port, char **path,
 		     bool *is_https)
 {
-- 
2.53.0

