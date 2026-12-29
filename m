Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955DB606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 18:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l2lcaTY+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=Oqy7/yaZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=Rm2OvtJ7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BD496081F;
	Tue, 29 Dec 2026 18:05:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ygyZw1TgSbDl; Tue, 29 Dec 2026 18:05:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 177A060808
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798567536;
	b=Iwyrhj4DHeh26F4f3l7uCIRXNjRrgsxshs9FrsQJgWtFK6sX8HuBHrkbVkZj2PSX15dt
	 UF01Uz6pjv7SaXAV+eHwyPo9TxIKJkcoAhaRjNh85hStnj/GOtXHiOkjHX9cg/Fj8a7jC
	 SihQmZ3jnnQC9qOdY+7M/8uYF3aRV6wVuFAOga/JmJGhbiJ7s50Q32u+aPOHCZHie12GI
	 wkkHtxdD9RBuJGZAjIDgF9DF7A63IwDM4ov5WwvxzBbYIJqbMBTZ66R7OUc59TgRctNBx
	 qKDWFssxGdLHvTaMN8cw5G6L59O5tRp2hKtlziD7+pR5+ZtOhmGBNl6poLGzFVGD64A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Received:List-Unsubscribe-Post:From:To:
	 Cc:Subject:Date:Message-id:X-Mailer:In-reply-to:References:
	 MIME-version:Content-type:Content-transfer-encoding:Reporting-Meta:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9B7VLlzWSviV7izO4I1ihRqLMipMHBdle/kdKg+NAC8=;
	b=AVfkXuTYc4+Na7nJ2VT0Zjq1dahrnfqcsfpZ2mJYfK4L1d4t2W1c7Koi8aNb7+86D27S
	 D7dL6lH0auRqWmPGr5h1m4ocq++uQnrf/YCeBKw2rD6b/FrcMXceIq/DKyp1bkPvMMymd
	 n0VNQ9pOZvWEKW/W+Dn8L2NJEEo1og6SEDwirORVm5X3j+hZdCdReHpxiD2+NJ5BgY1jv
	 qp2bIzCbD7wu2ODQOwSZVKzL2RtLtXbOeGKqMNAz3kpN0LqPpUib623S6osJZ4rTClLla
	 /+Wjgey2Ml2sQNzrh1yMonaYjCCl52aPD19jFl9+6nuaRo9NP8K+hN0GwbcdWuxw3yg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798567536;
	bh=9B7VLlzWSviV7izO4I1ihRqLMipMHBdle/kdKg+NAC8=;
	h=From:To:Cc:Subject:Date:In-reply-to:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l2lcaTY+puFzTmG0YAfXVyIFVQDFi6mfsrb9RmI3l/hLuycoANfuhBOmPo0Tdqz2V
	 Y1el36ZRdtxqCHAyluK3T1Qr2iobtet8xFWFe8CNgeRY3m4O4CjJlfx4wbhgKf9S/D
	 uH3rR8RZ8Ky227ky6SQiq6RgzXmXJLhR65I1Zhn257B4440kgvQDaE5vFDE64yOR6R
	 qN4pIqaak3eDyCTfSvc40vBLl0RDIjlKoKCF20hsZNMSDHztWLmdW7bMABxlwNycn4
	 ycbg97tNnC8tvsRuhIhvEIPsT4GEvYdBx5a6Gjsg9qlaTvrKmwE88kUbrUqeOZYs1c
	 m1uyZREnHJyCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 177A060808;
	Tue, 29 Dec 2026 18:05:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C4EF02F5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B6C3780A8C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 96fr1BSqoUNk for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 18:05:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5F61A80BB0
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
 header.a=rsa-sha256 header.s=mail header.b=Oqy7/yaZ; 
 dkim=pass (2048-bit key) header.d=mad1.rp.oracleemaildelivery.com
 header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256
 header.s=prod-mad-20220811 header.b=Rm2OvtJ7
Received: from aee248adj125.mad1.oracleemaildelivery.com
 (aee248adj125.mad1.oracleemaildelivery.com [155.248.140.125])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5F61A80BB0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=mail; d=alegon.dev;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=9B7VLlzWSviV7izO4I1ihRqLMipMHBdle/kdKg+NAC8=;
 b=Oqy7/yaZtmiNnpgdHUTgJApHP9PPDeBXysB+YigD28T2wtj4Y1wQDgbx8GYt498ljTvc7yDlnsp9
 yDxlHUdxNqRE6lQ1b4n43G7JVxhPthGfbp4H9gCoxpHRXEgZ1k76xMAex43Ba10xoOZqYquQGD6N
 0sRk/rENKFJ+a1wPY4exR345AmGHxJZZf6De/JR4GyLiFfGj5QwHMoglGBJPWCy2l6ZzjccK4lo0
 Vyqp05jMta+qfkEnpMOaIa5yn9K2yPNTgAO7Au3VnJDgZt3rCYz4i7HhtpYB6yvVNBSXm7C6pqRW
 v7CXjcjXgGHBZHghv71g8Ik/sQsNPXtlIcwwVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=prod-mad-20220811;
 d=mad1.rp.oracleemaildelivery.com;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=9B7VLlzWSviV7izO4I1ihRqLMipMHBdle/kdKg+NAC8=;
 b=Rm2OvtJ7Ray4F0LyKJYUqykKgeETFBGjWm6oeknQdIUNuTJ03SjX2WfjbBfE8tVNC1Pl0Ws+4hk5
 u+cb6dL6vYQg3q2wa2w7wOPfq/5jvSkARhWLAgLeHfnVESMlAu3Skx+dPV2pUCd185qpGCsUzlzN
 AKLTNN7Y8+LVEg6+Ji7vB2oiPE2zi9yxVd99Yo8FoFMm+wxuVT3uE8nbNWA5XVhHodjpP+lY97g0
 8mCBx46kNV7P9bNiJIsT+rMLqH8vWBkZEsuChJBs2u+rTv2vddM6AMBOtNBfbzUcBQ6SK6zjB3GF
 d9CEaXHz7+NjWWtSuLg0MooYrCJF17o/OY2zUQ==
Received: by omta-ad1-fd3-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com
 (Oracle Communications Messaging Server 8.1.0.1.20261204 64bit (built Dec  4
 2026)) with ESMTPS id
 <0TQT0PHKLJL3AI40@omta-ad1-fd3-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com>
 for
 u-boot@lists.u-boot-project.org; Tue, 29 Dec 2026 18:05:27 +0000 (GMT)
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,	Sughosh Ganu <sughosh.ganu@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
Subject: [PATCH 3/4] drivers: rng: add Kconfig for Jitterentropy RNG
Date: Tue, 29 Dec 2026 19:05:00 +0100
Message-id: <20261229180504.3182337-4-me@alegon.dev>
X-Mailer: git-send-email 2.55.0
In-reply-to: <20261229180504.3182337-1-me@alegon.dev>
References: <20261229180504.3182337-1-me@alegon.dev>
X-Archived-By: <archiver.kernel.org>
MIME-version: 1.0
Content-type: text/plain; charset=UTF-8
Content-transfer-encoding: 8bit
Reporting-Meta: AAHglszwlhcB1fdDkqKEn4dwpidp3DXAJyoBSbr2PyW1Z4w/oRXhzp7D9nSK/I55
 yCIrJhxs4vhCJi2G3efO1YVeZgAhYjXOb5tzKmucOJgPZcuuByYeX6h9DIJmHBRV
 5ZDwxx4PrSZixPKXCEkb7OGvZ60xdJ3Cau6TmV2GezJPWojCwCobUTG1Yljf1WHx
 ULp28TpixEMz1ayTZoSJMLCiVc3dMmxxLbYk8jyAel3Sg6GR6EDUt41JnKUVouOe
 EVJnn8M36dA/3QOfpq2zj6GM2XcMN5NnEJaHp/n1IFOXPDGTsO9h9ZYVd26AKE5o
 kMN+XtVm3Vx03vYvpnbWfYGNiGksx0uTZA8GFdav7UChw5E5NxNEmUHfu91UQNKd
 vvyOUzwYN5Oz4ccwveV0Ttq7HHqHxIkc0tS9aKG0doFFZrVK4W5iXram5nUT9w==
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Because such RNG driver is expected to be the only user of the
Jitterentropy library for the time being, the `CONFIG_RNG_JITTERENTROPY`
Kconfig also decides whether to build the Jitterentropy library.

Signed-off-by: Alejandro González <me@alegon.dev>
---
 Makefile            |  4 +++
 drivers/rng/Kconfig | 83 +++++++++++++++++++++++++++++++++++++++++++++
 lib/Makefile        |  2 ++
 3 files changed, 89 insertions(+)

diff --git a/Makefile b/Makefile
index 47c880c96e3..c747b107323 100644
--- a/Makefile
+++ b/Makefile
@@ -519,6 +519,8 @@ UBOOTINCLUDE    := \
 		-I$(srctree)/lib/mbedtls/port \
 		-I$(srctree)/lib/mbedtls/external/mbedtls \
 		-I$(srctree)/lib/mbedtls/external/mbedtls/include) \
+	$(if $(CONFIG_RNG_JITTERENTROPY), \
+		-I $(srctree)/lib/jitterentropy) \
 	$(if $(CONFIG_$(PHASE_)SYS_THUMB_BUILD), \
 		$(if $(CONFIG_HAS_THUMB2), \
 			$(if $(CONFIG_CPU_V7M_V8M), \
@@ -1053,6 +1055,8 @@ UBOOTINCLUDE    := \
 		-I$(srctree)/lib/mbedtls/port \
 		-I$(srctree)/lib/mbedtls/external/mbedtls \
 		-I$(srctree)/lib/mbedtls/external/mbedtls/include) \
+	$(if $(CONFIG_RNG_JITTERENTROPY), \
+		-I $(srctree)/lib/jitterentropy) \
 	$(if $(CONFIG_$(PHASE_)SYS_THUMB_BUILD), \
 		$(if $(CONFIG_HAS_THUMB2), \
 			$(if $(CONFIG_CPU_V7M_V8M), \
diff --git a/drivers/rng/Kconfig b/drivers/rng/Kconfig
index feca11fc77e..18b694bb9a5 100644
--- a/drivers/rng/Kconfig
+++ b/drivers/rng/Kconfig
@@ -111,6 +111,89 @@ config RNG_ARM_RNDR
 	help
 	  Use the ARMv8.5 RNDR register to provide random numbers.
 
+menuconfig RNG_JITTERENTROPY
+	bool "Generic CPU jitter RNG from the Jitterentropy library"
+	depends on DM_RNG
+	help
+		Enable a generic, non-deterministic software RNG based on CPU execution
+		time jitter that can meet NIST SP800-90B and AIS 20/31 NTG.1 standards.
+
+		Measuring CPU execution time differences requires a monotonic,
+		high-resolution timer, such as that provided by CPU performance or
+		timestamp counters. U-Boot configures Jitterentropy to read timer values
+		through `get_ticks()`, which is backed by compiled-in timer drivers or, if
+		none are available, a platform-specific default timestamp counter.
+
+		Please note that random number generation using this method is slow and may
+		fail at runtime if jitter health tests do not pass. Moreover, providing
+		evidence for a standards conformance claim may require favorable test
+		results on actual hardware. Therefore, Jitterentropy is best suited for
+		platforms with microarchitectural sources of jitter where hardware RNGs are
+		unavailable or untrusted.
+
+		See https://www.chronox.de/jent/, CONFIG_TIMER.
+
+if RNG_JITTERENTROPY
+
+choice
+	prompt "Jitterentropy memory size"
+	default RNG_JITTERENTROPY_MEMSIZE_8
+	help
+		Jitterentropy works by measuring differences in the execution time of
+		memory accesses. Accessing bigger memory blocks is inherently more jittery
+		because it is more likely that different parts of it are placed on
+		different CPU caches, reducing the amount of samples that need to be taken,
+		but requires more memory.
+
+	config RNG_JITTERENTROPY_MEMSIZE_1
+		bool "1 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_2
+		bool "2 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_4
+		bool "4 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_8
+		bool "8 KiB (default)"
+
+	config RNG_JITTERENTROPY_MEMSIZE_16
+		bool "16 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_32
+		bool "32 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_64
+		bool "64 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_128
+		bool "128 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_1024
+		bool "1024 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_8192
+		bool "8192 KiB"
+
+	config RNG_JITTERENTROPY_MEMSIZE_65536
+		bool "65536 KiB"
+endchoice
+
+config RNG_JITTERENTROPY_OSR
+	int "Jitterentropy oversampling rate"
+	range 1 20
+	default 3
+	help
+		The initial oversampling rate (OSR) to use with Jitterentropy, used as a
+		multiplier for the number of jitter measurements to take for generating an
+		output block. A lower rate leads to faster execution on hardware whose
+		timers provide lots of entropy, while a higher rate leads to slower
+		execution but better support of timers that yield lower entropy.
+		Jitterentropy may increase the OSR on its own when its jitter health tests
+		don't pass due to intermittent errors.
+
+endif
+
 config TPM_RNG
 	bool "Enable random number generator on TPM device"
 	depends on TPM
diff --git a/lib/Makefile b/lib/Makefile
index 925cb619807..07c07f10c00 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -106,6 +106,8 @@ obj-$(CONFIG_$(PHASE_)MBEDTLS_LIB) += mbedtls/
 
 obj-$(CONFIG_NET_LWIP) += lwip/
 
+obj-$(CONFIG_RNG_JITTERENTROPY) += jitterentropy/
+
 ifdef CONFIG_XPL_BUILD
 obj-$(CONFIG_SPL_YMODEM_SUPPORT) += crc16-ccitt.o
 obj-$(CONFIG_$(PHASE_)HASH) += crc16-ccitt.o
-- 
2.55.0

