Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AA3606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 18:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Coqpbr5l;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=HTeqoz73;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=sNJV7Uug
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8EB880BB0;
	Tue, 29 Dec 2026 18:05:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XUpYFWBG_zZW; Tue, 29 Dec 2026 18:05:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 97EFD80AEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798567534;
	b=R8vtq5iwXDXvtiyAoQgrHO8Y5Iu1lCBE1dIy3pNNQFCTmzQz4DZXjwWkRQkF9DTWmXXH
	 jvDHilFrmJWtR5oGNUxdGWXMcxrx98RvgGkphaE7X5pbexU6z2FYdO6aLGITa+IUB9pQU
	 8oYe8NWyze2Z1KC4dWGpeEKR8gkv9otgNcZ1mE/XfJhkYMLf5f5rdY9Q54dzzFVHtsRSL
	 kdQCSs4Qi53oFmKQGtR4B3e1sOqTW5Q7w/R1Db1JQIv5RZLrh+uX5hdxdYt6lWpoE4k5V
	 mb3G9EoDQU/TTCQ3PBmARrUhYyDEBFrbc7wlmnPQV2+Slfm/zyohTefBJ24FdxIO9VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Received:List-Unsubscribe-Post:From:To:
	 Cc:Subject:Date:Message-id:X-Mailer:In-reply-to:References:
	 MIME-version:Content-type:Content-transfer-encoding:Reporting-Meta:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZsKgf66rWd2ox1cazeH2ovk9z1uHrl2ne7YsE25MCuk=;
	b=HwNVY6/NDRiJlYaBQQS0230Y9ESxhwFcar5h9ZMFu3Mxs4Q2/99HD3O2gW2jcgNcbP88
	 cazs96GuJjmDsM7hkNhnIfqFjscswOLP9TblAglInxlUx4tcoPwJgi90tWhMEVm0tjJUF
	 uHhf+JXYcTcV/jiE1sCpiVmdW1+vYo3ZFEiXwGYhIVZJwInY9iSstbuVczYTTFrlnwjtL
	 Sp+gsYNIH7PFmaQkQ9xFh6r89EePjYJQtfuP7wEnrq+Ho/nzdfpc3Kf0Il5QP9p3oPVdp
	 tS95u9/88WSXs1pac1nZf4bnA9lmSDhQiIgfliJtms0CuUeH/mmbjNdQmAhyWKxGwLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=alegon.dev;
	dkim=pass header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=HTeqoz73;
	dkim=pass header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=sNJV7Uug;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798567534;
	bh=ZsKgf66rWd2ox1cazeH2ovk9z1uHrl2ne7YsE25MCuk=;
	h=From:To:Cc:Subject:Date:In-reply-to:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Coqpbr5l2zNcFIlSpZzcLgrB7zcJfZBeGLevR7pqUreGxgyLk5lyAsZab0MXJ9Yx5
	 16WjtJCY3KrMJyMMGgK/X3CoMIwoCkaa6nwyF2ER35zOd/T4yBAluZm3b+z5ZObUbh
	 9WzKI7/xeHPjkMu+9f4qtcE9MeZZT6xPBkq9mOE+7QNpPxwJh6dGSCf3oeE90Qwit3
	 vYd05oNQDJgEorodvcL7wRIw0tWWaabPR5BuoyYKtMkXVEicNVE5jn3+6f6WNRNzhz
	 H8u8yBAa/VsOwa2+92or2RUyQL5cRYOUB8Cc5EyCRHUFvaNwU742vct9so77rs578p
	 7efOChjUA4flA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97EFD80AEA;
	Tue, 29 Dec 2026 18:05:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 91B869D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 83A4280AEA
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nZt1QcfXWyy5 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 18:05:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4FBDE80A8C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=155.248.140.125
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=155.248.140.125;
 helo=aee248adj125.mad1.oracleemaildelivery.com;
 envelope-from=bounces+u-boot=lists.u-boot-project.org@mad1.rp.oracleemaildelivery.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=alegon.dev
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev
 header.a=rsa-sha256 header.s=mail header.b=HTeqoz73; 
 dkim=pass (2048-bit key,
 unprotected) header.d=mad1.rp.oracleemaildelivery.com
 header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256
 header.s=prod-mad-20220811 header.b=sNJV7Uug
Received: from aee248adj125.mad1.oracleemaildelivery.com
 (aee248adj125.mad1.oracleemaildelivery.com [155.248.140.125])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4FBDE80A8C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=mail; d=alegon.dev;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=ZsKgf66rWd2ox1cazeH2ovk9z1uHrl2ne7YsE25MCuk=;
 b=HTeqoz73sxzZX7OUPEnMJskXgbbvru7EPfAOcJDaNjHHC3D5tDOoV3RFiCZSGY4iq+djb4hqLZcs
 pxCstS7n+YxH1K6sWKftKfKvIa+xhybRn2vZoJr3Vy0pEE9hqnQTZYV5vzBtqjWy8Y6A49e14qXu
 TgDdiSTbApkE1t6ttZoffXypX0Ys4MU0oEhj7o9aCUDTtQ8GouwIfkJxT+vbp/ay3yPhVRqZKoh5
 43m9bKoklhdpO/XM+/sx2FgKQA0X0aA0gMokhg/fbsvX0tODI2new/tlQkhj7vK6ptnZiu1hNxHB
 yv3sAokYmEBKBCV/NAeDIORrHGVLZ3542HvvCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=prod-mad-20220811;
 d=mad1.rp.oracleemaildelivery.com;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=ZsKgf66rWd2ox1cazeH2ovk9z1uHrl2ne7YsE25MCuk=;
 b=sNJV7UugYxycDGG2QrcVtMJBdql1Yg0U4Wgw1xG92TgPN8+fwXjbdhavi1+5S/eQH3WUGY8FdWiq
 785n16QgCnepZtZ2imMl/rrjuyjGJOogJ+6SpSQqJvrzm2c6CrQnxjemKWCO1MXZWsY2UGDylF+J
 eKQN1hmV7Z3MV1KXbGgEvqM4wQ6AmSjf2YxE7yrMzhXQGWVpDDZaqUpbtdCzXaME1i3JNA2NTRuH
 wSIm8N9KBR4+gyA/o9wafbZy/7E+DxQB7T5ga88YhN5BmkdqdNqv3st6FbCGZfaNaFX3zIfZl2P1
 C0vjIqrz/7Ovtma7A4GcOdae8sHmhhynBj4a0A==
Received: by omta-ad1-fd3-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com
 (Oracle Communications Messaging Server 8.1.0.1.20261204 64bit (built Dec  4
 2026)) with ESMTPS id
 <0TQT0PHK9JL2AI40@omta-ad1-fd3-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com>
 for
 u-boot@lists.u-boot-project.org; Tue, 29 Dec 2026 18:05:26 +0000 (GMT)
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,	Sughosh Ganu <sughosh.ganu@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
Subject: [PATCH 2/4] lib: jitterentropy: add Kbuild and platform glue
Date: Tue, 29 Dec 2026 19:04:59 +0100
Message-id: <20261229180504.3182337-3-me@alegon.dev>
X-Mailer: git-send-email 2.55.0
In-reply-to: <20261229180504.3182337-1-me@alegon.dev>
References: <20261229180504.3182337-1-me@alegon.dev>
X-Archived-By: <archiver.kernel.org>
MIME-version: 1.0
Content-type: text/plain; charset=UTF-8
Content-transfer-encoding: 8bit
Reporting-Meta: AAHglszwlhcB1fdDkqKEn4dwpidp3DXAJyoBSbr2PyW1Z4w/oRXhzp7D9nSK/I55
 yCIrJhxs4vhCJi2G3efI1YVeZgAhYjXOb5tdwjwa+EYslap+nREThNZipJk9H9b3
 OKTyjrN+Kd8jdV1a45laCC3Mv93ei5HR8Trw1INYQxgEpiKXD/pEI5eJB56v+R8n
 A8h09AQQ89Mpl5Nj/5v3g2xoYMPj0OIBfaU6RpyR+cl+mZZjD1kGfl9bI0FXc46J
 +rOlwg9wT4GnSt3SRjiJpE1qrNoUyKKmLz6cHGuXTyPhalCLzBBOF6X1Q+HUnNKy
 yd3hawUkXeI9KEF1p8X7bpzb68Nrft4JlQnh4o7wb/1OFHtv6udaG3bhEiC7bjBE
 Kl4AH4dMOQ0XGJdQYgwvcEeOOTf2wYdCZ845FSos5YgTkwu7KV5NJN1qM9Zj
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Previous commits checked-in the Jitterentropy library as a Git subtree.
Let's add the basic plumbing it needs to be built with U-Boot, including
a Kbuild Makefile and platform interface headers.

Signed-off-by: Alejandro González <me@alegon.dev>
---
 lib/jitterentropy/Makefile                    | 17 ++++
 lib/jitterentropy/README                      | 14 +++
 lib/jitterentropy/jitterentropy.h             | 14 +++
 .../port/jitterentropy-base-user.h            | 93 +++++++++++++++++++
 4 files changed, 138 insertions(+)
 create mode 100644 lib/jitterentropy/Makefile
 create mode 100644 lib/jitterentropy/README
 create mode 100644 lib/jitterentropy/jitterentropy.h
 create mode 100644 lib/jitterentropy/port/jitterentropy-base-user.h

diff --git a/lib/jitterentropy/Makefile b/lib/jitterentropy/Makefile
new file mode 100644
index 00000000000..b6128e236c7
--- /dev/null
+++ b/lib/jitterentropy/Makefile
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+obj-y += \
+external/jitterentropy/src/jitterentropy-base.o \
+external/jitterentropy/src/jitterentropy-gcd.o \
+external/jitterentropy/src/jitterentropy-health.o \
+external/jitterentropy/src/jitterentropy-noise.o \
+external/jitterentropy/src/jitterentropy-sha3.o \
+external/jitterentropy/src/jitterentropy-timer.o \
+
+# Jitterentropy's Makefile disables compiler optimizations with -O0, and
+# preserving that is critical for entropy extraction performance.
+ccflags-y := -O0 -fwrapv
+
+ccflags-y += -include $(srctree)/lib/jitterentropy/port/jitterentropy-base-user.h \
+	-I$(srctree)/lib/jitterentropy/external/jitterentropy \
+	-I$(srctree)/lib/jitterentropy/external/jitterentropy/src
diff --git a/lib/jitterentropy/README b/lib/jitterentropy/README
new file mode 100644
index 00000000000..e795a02ee21
--- /dev/null
+++ b/lib/jitterentropy/README
@@ -0,0 +1,14 @@
+Jitterentropy library
+=====================
+
+The `external/jitterentropy` directory vendors a pristine copy of the
+Jitterentropy library source, version 3.7.0 committed as a Git subtree:
+
+$ git subtree add --prefix lib/jitterentropy/external/jitterentropy https://github.com/jitterentropy-library.git v3.7.0 --squash
+
+Integration with U-Boot requires overriding the upstream
+`jitterentropy-base-user.h` header with our copy at
+`port/jitterentropy-base-user.h`. We do this within this directory with
+`-include` compiler options. External compilation units should use the
+`jitterentropy.h` header at this directory instead, which sidesteps the need
+for such compiler option.
diff --git a/lib/jitterentropy/jitterentropy.h b/lib/jitterentropy/jitterentropy.h
new file mode 100644
index 00000000000..faed1d95ef7
--- /dev/null
+++ b/lib/jitterentropy/jitterentropy.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Wrapper header that ensures the U-Boot platform glue is included before
+ * upstream's beyond the compilation units managed by the Makefile in this
+ * directory.
+ */
+
+#ifndef _U_BOOT_JITTERENTROPY_H
+#define _U_BOOT_JITTERENTROPY_H
+
+#include "port/jitterentropy-base-user.h"
+#include "external/jitterentropy/jitterentropy.h"
+
+#endif /* _U_BOOT_JITTERENTROPY_H */
diff --git a/lib/jitterentropy/port/jitterentropy-base-user.h b/lib/jitterentropy/port/jitterentropy-base-user.h
new file mode 100644
index 00000000000..c8f9da322c8
--- /dev/null
+++ b/lib/jitterentropy/port/jitterentropy-base-user.h
@@ -0,0 +1,93 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * U-Boot platform glue for Jitterentropy v3.7.0, meant to be used as a drop-in
+ * replacement for upstream's jitterentropy-base-user.h file. See:
+ * - https://www.chronox.de/jent/releases/3.7.0/CPU-Jitter-NPTRNG-v3.7.0.pdf#subsection.3.6
+ */
+
+#ifndef _JITTERENTROPY_BASE_USER_H
+#define _JITTERENTROPY_BASE_USER_H
+
+#include <linux/types.h>
+#include <linux/errno.h>
+#include <malloc.h>
+#include <time.h>
+
+#ifndef UINT32_C
+#define UINT32_C(v) v##U
+#endif
+#ifndef UINT64_C
+#define UINT64_C(v) v##ULL
+#endif
+#ifndef UINT32_MAX
+#define UINT32_MAX ((u32)~0U)
+#endif
+#ifndef UINT64_MAX
+#define UINT64_MAX ((u64)~0ULL)
+#endif
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	// get_ticks() does not necessarily return a timestamp with nanosecond
+	// resolution, but all Jitterentropy needs is the highest resolution,
+	// monotonic timer counter we have anyway.
+	*out = get_ticks();
+}
+
+static inline void jent_memset_secure(void *s, size_t n)
+{
+	memset(s, 0, n);
+	__asm__ __volatile__("" : : "r"(s) : "memory");
+}
+
+static inline void *jent_zalloc(size_t len)
+{
+	void *p = malloc(len);
+
+	if (p)
+		jent_memset_secure(p, len);
+
+	return p;
+}
+
+static inline void jent_zfree(void *ptr, size_t len)
+{
+	if (!ptr)
+		return;
+
+	jent_memset_secure(ptr, len);
+	free(ptr);
+}
+
+static inline int jent_fips_enabled(void)
+{
+	// Let U-Boot control FIPS compliance mode.
+	return 0;
+}
+
+static inline long jent_ncpu(void)
+{
+	// U-Boot disables the fallback to an internal timer thread.
+	return 1;
+}
+
+static inline uint32_t jent_cache_size_roundup(int all_caches)
+{
+	// U-Boot always passes a memory size flag, so the logic for figuring it out
+	// based on the output of this function is unused.
+	(void)all_caches;
+	return 0;
+}
+
+static inline void jent_yield(void)
+{
+	// U-Boot disables the fallback to an internal timer thread, so this function
+	// is unused.
+}
+
+static inline uint64_t rol64(uint64_t x, int n)
+{
+	return ((x << (n & (64 - 1))) | (x >> ((64 - n) & (64 - 1))));
+}
+
+#endif /* _JITTERENTROPY_BASE_USER_H */
-- 
2.55.0

