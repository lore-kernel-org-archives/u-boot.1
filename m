Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2EE606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 22:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K+TrtsNo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpa9AGHf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D88D81F02;
	Tue,  1 Dec 2026 22:34:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cjdZh6CUkY45; Tue,  1 Dec 2026 22:34:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D80A81EBD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164446;
	b=QjAzB7YXA76xg7599nbrBaY1S4LoTRrEBBifw4KFrDPFPVlezZ7VEC0irIYyADssfO1g
	 aSxelDYBAkwtdkZnzgSn2rneCrP/LKBaCDt6nq5ObR8tXhfCeABX5cQVx/YI8SPZLbwTi
	 chQn0LhANXZ1P7zJX4muyzDdeI/sxaUXxwbek5a+wB+DdkmshLYQUTuxRdjDh8NxyJALR
	 5U9nGcEgClhuzUIEvMLSLoTIpx36DvS5mWF2AEjl+yJZ3R05eO6ObORNfrd4fqWniQI64
	 DGMKvFs7WHshheD+7xZwSW7gmA/4lWANxA8XvwVAR9Ey+AHvi1FsmBu4hoYZ2pq4eGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/ELNrNJKQLDtLz9W/88ZxGp58+ewT774a7fdjM8UAjg=;
	b=lJHRq0EZsbTs5tO+nwtZjVfkL/TlRMtTC6I1/C0DsJWuFrrVQwr+CKmnolVQNqntqp7H
	 YTFbsCVkklxAs5CrPkU0+ZI1NZ3JEfuJSwedyaZoHa8+fkdQOSns0hrOx+F0UPAwq6Hj1
	 wY4yqodrqn8epfBAgau6Zdw2yCjL8+KvfSlMgEXdo3KpfzHe4gqwEENzN77WMJa0gppU0
	 rY2AiqlU7j3EiWt3HMtWvRP+jk5oJl3oR90f8r98sMNm17R5OTbMbpgUHOTYC+u8wn7By
	 vvKem0GJ6A4PuRrmwfMxHl241gKDIhxPjYYQlraj+SkLX50rJash2Jl/CCpPtix5rMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796164446;
	bh=/ELNrNJKQLDtLz9W/88ZxGp58+ewT774a7fdjM8UAjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K+TrtsNo6VaxJi3GHzaLh+cxmlyzF5KaaNBbVfx1gfSQN/znIAjgF35H+ZmGw3U1Y
	 O8Akb+JZL8CY9S1ftUKUyjWhjXNjTnO258KSUNFjGr5JM7P0TwQrsgTZqu3Hg+oVhS
	 wz9mkzCT+LmE8PqvzFyp7JCA5JX7qcGW+eaSP1H/QXPZ/NgCe+ywIfpS8g7ecSjEmU
	 tU3VrFa2Xg88Vx+WWuj+DE27YzXScuV3t37f00SSBmfeBw52gkXl1RjPjPU7+AzJKm
	 JhNDOdbuLqBPjy5bzveBluo82OSwbA1PGn71YXfLKKTSfy6Z7UPPgmswNCJguNxGSq
	 XasXc8uW5hgyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D80A81EBD;
	Tue,  1 Dec 2026 22:34:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CD368325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B9683408B6
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fvFVa3GNG0wk for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 22:34:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 906E5408A9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22b; helo=mail-lj1-x22b.google.com;
 envelope-from=indrek.kruusa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gpa9AGHf
Received: from mail-lj1-x22b.google.com (mail-lj1-x22b.google.com
 [IPv6:2a00:1450:4864:20::22b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 906E5408A9
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:04 +0000 (UTC)
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-3afa1c39d76so69314821fa.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 14:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796164442; x=1796769242;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/ELNrNJKQLDtLz9W/88ZxGp58+ewT774a7fdjM8UAjg=;
 b=gpa9AGHfNzvISobKl8Erxob1GpfJpxizVQjAJXkovftkX12XvBvE+UiwG/mqJ2RHse
 7vJronfiz42oGLVH68BVarWQ6dwAhKIkwbb5R1KzvTX1R139Kb0vppw+BoXDD3liiskB
 tPgx1BGW2k7c/SEi+EvAoTVxF4Mte6HND2fP4N+N4AqQEGzMO5SJ8iLhAtOgV6oJYcDC
 wJfEXL52hK4TT3vuI19FsFGHl/qK9dBjrxeftkPxQCfk/0s5z0sizCa/v3B6kYciDls+
 1ZgJkscqSiL/Ay9ysfj+fYIeHx+Xoppp6JS0ZsjbKv62r5ZIO4y3UxDdUkNDIBGxU7gl
 xXGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164442; x=1796769242;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/ELNrNJKQLDtLz9W/88ZxGp58+ewT774a7fdjM8UAjg=;
 b=dgvy2Ww1hLnunTWdD0q2kBK8TZRLL+rJKnb+6q7AiiKqml5WuS0zjrWFNOhF8CuEqL
 Ytedhj1IAticBMrtQ4KKNTfkaLvhr3ISPGD/7NopQxMZrJX9xrLB8nJrK5izh/YV0a/1
 fCTq7usKFIhGZvNRxqdFTcz70IMhtbUtstXn2NoVTODbTc47Pm3oE+jHwCFH8I445rYp
 QtLAFZA3y3LKkSm7FXc8wQh1ejUYMOBDLVCC+/bZQTMD34V1d7vPSM7l9eEjG/sbcs+d
 5lPHg3TwsytQo5mZ33W425CzYCsuJS66VrcBROBP0a6EQYpQ9qrAhDKPfC2470Y73xbD
 HCSg==
X-Forwarded-Encrypted: i=1;
 AL+hErFrwRpY9bgramsYh8+8R1FKkZYrhLKigOH1KbmCdmbGbV5Ig4F9MQ0VULPlYEut1XfG9mEsTtQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/PfN9v5FpzTm4ybLEPKgcZ+VXf27wqI9gVk5rjCQHJrfv0BA7E
 W40+y10JPM3+u0qaqIQD51rpISYam8HCyFBmVsdGR+m0/pot6g8X+iBV
X-Gm-Gg: AZFdTZc3ahawYc7ELOpLaSRJoULvtTUkLV6alG9YWhfIfAFas3tRaf2/M6+Zueq5G97
 l6aRHO8KeNpnixtr0hoeaOTYR/fq0o4opvm6Iq06fMNwVuJHaPb5MZaKdBAZZuXns2fAePl4+MV
 IOUQ02HWBWJOV7obaKmMheY1hD0Iu4+RT0To5YY5allXYQDg+ackKbUyMAoFz2UJQZL/D7Ns8cE
 mky5fwy2ejg927u5FyB/VLr+GOAXSe41mwYGzdxNYCoXczDz2kePVzdijriAKA0JRBQFg7Sh6nV
 ckCsgWQJduH1+9iru2bJC2QVV3n/l5U/+EVfXjMECi1OGtdIC1h6tqhUsDDdmaSKYSl+Wjb4Kbk
 IMbOkuc5VDLRqrSwtZV60ydM8+9kORN6lTYpMV2QAOadnzZ7YmvXKwYhZ1RD7+QIlZVtUE76N2A
 ML38heapkQNpYusaiEFBE9Y9+KSrxXoX4c2LqhfEzF1DVjmWwaKZyexXX86KWVkIke/JiDpTCh7
 tLMibUX6iHxjpdOXxF5pYDMJpClY3IHKQMz/QFxdlGE6zTUa3v1KYPd3rBe+0wFCGTlrylhWmGh
 vtWlbqonojUlJ7IzjkbmJUm3/sVGdnyZ+OxpQ8BLqvoREOjfbPYSw5Bg7OqcSq62Wdo=
X-Received: by 2002:a05:6512:39d6:b0:5c3:2656:b7a8 with SMTP id
 2adb3069b0e04-5c32656ba71mr7097490e87.8.1796164441942; 
 Tue, 01 Dec 2026 14:34:01 -0800 (PST)
Received: from ik5070.localdomain (82-131-69-225.ip.elisa.ee. [82.131.69.225])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c344217ceasm3234563e87.44.2026.12.01.14.34.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:34:01 -0800 (PST)
From: Indrek Kruusa <indrek.kruusa@gmail.com>
To: Tim Ouyang <tim609@andestech.com>,
	Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Han Gao <gaohan@iscas.ac.cn>, Kongyang Liu <seashell11234455@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>,
 Hiago De Franco <hfranco@baylibre.com>, E Shattow <e@freeshell.de>,
 Yixun Lan <dlan@kernel.org>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>,
 Charles Perry <charles.perry@microchip.com>,
 u-boot@lists.u-boot-project.org, Indrek Kruusa <indrek.kruusa@gmail.com>
Subject: [PATCH v2 2/4] riscv: thead: add the whole-cache and L2 operations
Date: Wed,  2 Dec 2026 00:33:43 +0200
Message-ID: <20261201223345.475507-3-indrek.kruusa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201223345.475507-1-indrek.kruusa@gmail.com>
References: <20261201223345.475507-1-indrek.kruusa@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add flush_dcache_all() and invalidate_dcache_all(). These operate
on the L1 cache of the calling core. To include the L2 cache as
well, select SYS_CACHE_THEAD_CMO_L2.

The address-range operations need nothing on top: since commit
b3d8c7bd081a ("riscv: thead: fix D-cache flushing") they clean and
invalidate, and they already reach the L2 and every core.

Signed-off-by: Indrek Kruusa <indrek.kruusa@gmail.com>
---
 arch/riscv/Kconfig            |  9 +++++++-
 arch/riscv/cpu/th1520/Kconfig |  1 +
 arch/riscv/lib/thead_cmo.c    | 40 +++++++++++++++++++++++++++++++++++
 3 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 386241efd4a..11483a4f218 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -95,7 +95,14 @@ config SYS_CACHE_THEAD_CMO
 	default n
 	help
 	  Support for non-standard cache management operations on SoCs based on
-	  T-Head C906/C910 cores.
+	  T-Head C9xx cores.
+
+config SYS_CACHE_THEAD_CMO_L2
+	bool
+	depends on SYS_CACHE_THEAD_CMO
+	help
+	  Support for non-standard L2 cache management operations on SoCs
+	  based on T-Head C9xx cores.
 
 config SPL_SYS_DCACHE_OFF
 	bool "Do not enable dcache in SPL"
diff --git a/arch/riscv/cpu/th1520/Kconfig b/arch/riscv/cpu/th1520/Kconfig
index a02f5f24906..a330d03a897 100644
--- a/arch/riscv/cpu/th1520/Kconfig
+++ b/arch/riscv/cpu/th1520/Kconfig
@@ -10,6 +10,7 @@ config THEAD_TH1520
 	select SUPPORT_SPL
 	select BINMAN if SPL
 	select SYS_CACHE_THEAD_CMO
+	select SYS_CACHE_THEAD_CMO_L2
 	select CLK_THEAD
 	select PINCTRL_TH1520
 	imply CPU
diff --git a/arch/riscv/lib/thead_cmo.c b/arch/riscv/lib/thead_cmo.c
index 763ff799edd..6ebf7492442 100644
--- a/arch/riscv/lib/thead_cmo.c
+++ b/arch/riscv/lib/thead_cmo.c
@@ -21,10 +21,30 @@
  * sync.s
  * | 31 - 25 | 24 - 20 | 19 - 15 | 14 - 12 | 11 - 7 | 6 - 0 |
  *   0000000    11001     00000      000      00000  0001011
+ *
+ * dcache.iall (invalidate all)
+ * | 31 - 25 | 24 - 20 | 19 - 15 | 14 - 12 | 11 - 7 | 6 - 0 |
+ *   0000000    00010     00000      000      00000  0001011
+ *
+ * dcache.ciall (clean and invalidate all)
+ * | 31 - 25 | 24 - 20 | 19 - 15 | 14 - 12 | 11 - 7 | 6 - 0 |
+ *   0000000    00011     00000      000      00000  0001011
+ *
+ * l2cache.iall (invalidate the L2)
+ * | 31 - 25 | 24 - 20 | 19 - 15 | 14 - 12 | 11 - 7 | 6 - 0 |
+ *   0000000    10110     00000      000      00000  0001011
+ *
+ * l2cache.ciall (clean and invalidate the L2)
+ * | 31 - 25 | 24 - 20 | 19 - 15 | 14 - 12 | 11 - 7 | 6 - 0 |
+ *   0000000    10111     00000      000      00000  0001011
  */
 #define DCACHE_IPA_A0	".long 0x02a5000b"
 #define DCACHE_CPA_A0	".long 0x0295000b"
 #define DCACHE_CIPA_A0	".long 0x02b5000b"
+#define DCACHE_IALL	".long 0x0020000b"
+#define DCACHE_CIALL	".long 0x0030000b"
+#define L2CACHE_IALL	".long 0x0160000b"
+#define L2CACHE_CIALL	".long 0x0170000b"
 
 #define SYNC_S		".long 0x0190000b"
 
@@ -43,3 +63,23 @@ void flush_dcache_range(unsigned long start, unsigned long end)
 		__asm__ __volatile__(DCACHE_CIPA_A0);
 	__asm__ __volatile__(SYNC_S);
 }
+/*
+ * The whole-cache instructions act on the L1 of the calling core only, so
+ * the L2, where one exists, is cleaned on top when
+ * CONFIG_SYS_CACHE_THEAD_CMO_L2 is set.
+ */
+void invalidate_dcache_all(void)
+{
+	__asm__ __volatile__(DCACHE_IALL);
+	if (IS_ENABLED(CONFIG_SYS_CACHE_THEAD_CMO_L2))
+		__asm__ __volatile__(L2CACHE_IALL);
+	__asm__ __volatile__(SYNC_S);
+}
+
+void flush_dcache_all(void)
+{
+	__asm__ __volatile__(DCACHE_CIALL);
+	if (IS_ENABLED(CONFIG_SYS_CACHE_THEAD_CMO_L2))
+		__asm__ __volatile__(L2CACHE_CIALL);
+	__asm__ __volatile__(SYNC_S);
+}
-- 
2.43.0

