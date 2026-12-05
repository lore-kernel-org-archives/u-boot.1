Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978BF606A32F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D52jOpCC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLdYKdmg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 71D2C606C7;
	Sat,  5 Dec 2026 15:59:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GTjr1RPxqsjO; Sat,  5 Dec 2026 15:58:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6694D606C1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486339;
	b=W1Bp5OUiXbK7wKrHdMkMBx+m2PEmyChf0Y8LsewAFLdtGrxg1TyQ5SfvXr5d4vve8uFo
	 ir7X1lfC9CJ+RBTXPbYtAY7W4z01A5sVbQu6oObuIIZatcvLzqn+NLZzmOxYRVrNQyB8/
	 XI2rFmXocxwSqAwF9SAIwoXt2Fm2cpJ6O1Z2yZAR8Hr9CEGhKaqbX2RA6PkIyleAom7k/
	 uF5X7PvFeDffi7IxM2iaNWfWSVvJ9RA444QzjnRTdK5xOB4a2x4+J/OIbD+Sx0V3/L50j
	 fquMLCbrhSf5L5PnTSZhtjS9TD2aeqGMmzHd5a+pVa6v+tpSyVLHWnvzEu+F5ijKUjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9hPH29h4H76tIa3aBzCFjEZ+Ll8hgvJNLUnJ9Grt0ec=;
	b=CNfjKu41AWxgNXE77jtC8GovZbbrmSMSJwHp6gAdOCC9J245m/QYlVLnvvu6VMyN60IG
	 A9SZ38i/y9Cb+IAWUEMn9/uNBDX1uvl224PF5697amLmu6jL3mYJBMm5JdQ455eIxU71C
	 f9ai8wspVkba6NUQ3lawwgvlXD/cuV4aAzqY/OsNts9rpAkPuLvSZF52tQh2qoRZ4xsyj
	 OzytqTBmsQlO8XtLlSW2BNvfa4BIiPqhzOURbUK1f6e2084/gn2Qe/4ec5WgaP9E1ETOx
	 HSAaVYb5V7ClodN8YDHgoH02KwISN5t8YGg0AlLNdbvjKisuz5NNnq0ONMPYEb4XzsA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486339;
	bh=9hPH29h4H76tIa3aBzCFjEZ+Ll8hgvJNLUnJ9Grt0ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D52jOpCCdAGzQ1W4DL2gyTyEYJJDE4GcieGXqVg9nJYQHMfwZ04SF3sc01AXluxFi
	 CZwwliwkcAS4EEQ1LTE0V9ks3w2gtUN8E3fv3xcTiSEf3Z2uxOoXruuFj+6X+CuNkz
	 4bqY0qX2vB6IAqmbxBTD1/PVi6Si8dFSviFtTI3Q9LAmFob1ACUORbj5k+9RUhiSyY
	 UQRLixEOaGkz6qLmCZHrvP5Q2wFY++PuLrDftqka7GgTSHtU2+xCsPcS8q/MfP1YzI
	 As3FKX2GB023g+FL6UUAEFWIXvvTOWNw9V5B7S115GF91iinkI9n1ptKVbWUanYIaT
	 spWxKUYSLoTEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6694D606C1;
	Sat,  5 Dec 2026 15:58:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4589A2BD
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 36F5C400A7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U71UEp3FGQMt for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 15:16:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 484EC40063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com;
 envelope-from=iuncuim@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vLdYKdmg
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 484EC40063
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:12 +0000 (UTC)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso13489095ad.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 07:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796483772; x=1797088572;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9hPH29h4H76tIa3aBzCFjEZ+Ll8hgvJNLUnJ9Grt0ec=;
 b=vLdYKdmg+azZpiPvnnszMDPBhRPJvOo7ldEXM/ItrxE36KbvUPY/qGzE1s3f/hdUjh
 qfkm1/d2Gj31/KWIBt5vL30kOXYr0N8tPknndgsgkoeCUdwPnIpMRhndmxpr7RzBQSND
 ACPj5u3QoZmotXoMIkWlixCvQQRRMGYBmCiOdjb/X2Km60h+hVE5I6aO3+WsmbMCSPJ2
 FrMTj1ON5A0th05oLvjFjc3UwWyXH43ZjZFvT5ygGLWiTJA6aQMmA3ovag8++uhmCfHz
 /T6UDktPFkpI/jAZR5/McJL9p2pVxvRQVDKOZKG6v6SAfbvhA3JYQzT2ykUwM/LaLgyz
 VBrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796483772; x=1797088572;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9hPH29h4H76tIa3aBzCFjEZ+Ll8hgvJNLUnJ9Grt0ec=;
 b=rI52U5s9qn/lu0fa+VBplKtXIQ1lvexAUbtNDuQ5+1TWAY8C0pcFTuGYXutBTnKEL6
 NThXqa1iUed1ipABOKEYk592lxPPa+aEICI5W8Wzn0jRcyUAVd3d+7zIDBYPqKUpgd3V
 rDDnh32IkPEyrgywRjt2aMgfqNoUpvWNsv4haI79Q22CgneIYp+NOZg2NhzBIGtcPWpx
 Ct7HVf+esQsE4F1y3QBssQumvp/o1MZdjENNqquJtmXz3Bz1I3Br1fL99Fmr8OkPCzVF
 hxn4Am+rDg4YjHmFGFnsonLXXCYtgA+ZXrmlz9Yb6tifVIPQgOfGiYHal26xiADXpror
 UpFw==
X-Gm-Message-State: AB4q+uElVAnE1ZqI28AecmFPUL8jpes/OOIwEuqZSDciUr1ZqTglWSp9
 xHiAGcFkyMAUotI4C7E7ESld1TxPTm3cpNP4AGxH8kBQO8UIKiObzHNXWImkNK7K
X-Gm-Gg: AZFdTZcJhwKM/qwsev4bO1w1+haXWlaULM4fb/eh3t5Nq/qpA1R6I8pgXlOy3gztxFU
 TBcbz133LXxr/z/EuaGFtMq+owijWyhV2eX1yCh9bNp8rWKFD/IzhZA5+LNRyRjaZ6OFUPCl8Mp
 M9aoEG7twn58eDsGHwpKjjNQanjmOqcweGmVVqFFumLkB0/gabz37akTyF5WFWUvFqClN33sAPh
 kQ60QJOlrkpFANfmf99jYVDf24X1yPiIaCjARXhOCbRVpsQeRabJAOJGbRRkOQfZFinweXLW3SR
 BESG+TzwB+lKIhYa7eGNP2JyVNXgij5ftZZV25hAF4BVD+OvpRRRdVDBiqlSY1raRcdhxQ1kjwZ
 DQMcySR/ekJWSiwhPjppdj86sCnz4YKB4iIHHTtnp3hsNgljH2HDiKA/XomEPXAcro8n+on1DtD
 PUtDyP1xhljVGkoJESTLGXXrFSVAh8QDXiOToa8cYl/7i1oDJlZJzG5k8OYVtWL+uTDOin8JL4G
 pG1/1ZLunuwcLuBzJWgji3o1sbSYf7IKWl9Jx5jItGkfZSAXKeiu2QQuFq2CXr7wS5+llLs
X-Received: by 2002:a17:902:ccc2:b0:2ef:dc41:8a2d with SMTP id
 d9443c01a7336-2f1ba05b81dmr35065145ad.3.1796483772216; 
 Sat, 05 Dec 2026 07:16:12 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7963001sm27110625ad.62.2026.12.05.07.16.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 07:16:11 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Andre Przywara <andre.przywara@arm.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Hans de Goede <hdegoede@redhat.com>
Subject: [PATCH 2/5] sunxi: A523: add LPDDR3 DRAM support
Date: Sat,  5 Dec 2026 23:15:25 +0800
Message-ID: <2b929558e7b528d08e589e93815e6cc4fc3a89aa.1796482286.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796482286.git.iuncuim@gmail.com>
References: <cover.1796482286.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:28 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add LPDDR3 support for the A523 DRAM controller.  The PHY ODT,
CA delay, mode register sequence, ODT map/timing and DRAM type
selection are based on the vendor boot0.

The LPDDR3 timing file uses safe fallback values and reduced clock
rates for the Teclast P85T, the only known A523 LPDDR3 board.  It is
marked with a FIXME and should be replaced with vendor-derived or
JEDEC timings.

The MSTR rank mask is set to the stock four-rank value until rank
auto-detection can handle four ranks.  MSTR[27:24] is a four-bit
active-rank mask, not a two-bit field, so extend MSTR_ACTIVE_RANKS()
to describe the full mask.  For one and two ranks the resulting
values are unchanged.

As a result, the driver currently exposes 2 GiB of the P85T's 4 GiB;
this is a known limitation and will be addressed separately.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 .../include/asm/arch-sunxi/dram_sun55i_a523.h |  3 +-
 arch/arm/mach-sunxi/Kconfig                   |  8 ++
 arch/arm/mach-sunxi/dram_sun55i_a523.c        | 90 ++++++++++++++++---
 arch/arm/mach-sunxi/dram_timings/Makefile     |  1 +
 .../arm/mach-sunxi/dram_timings/a523_lpddr3.c | 82 +++++++++++++++++
 5 files changed, 170 insertions(+), 14 deletions(-)
 create mode 100644 arch/arm/mach-sunxi/dram_timings/a523_lpddr3.c

diff --git a/arch/arm/include/asm/arch-sunxi/dram_sun55i_a523.h b/arch/arm/include/asm/arch-sunxi/dram_sun55i_a523.h
index 08bfe462856..069c3f72744 100644
--- a/arch/arm/include/asm/arch-sunxi/dram_sun55i_a523.h
+++ b/arch/arm/include/asm/arch-sunxi/dram_sun55i_a523.h
@@ -106,7 +106,8 @@ check_member(sunxi_mctl_ctl_reg, unk_0x4240, 0x4240);
 #define MSTR_2TMODE		BIT(10)
 #define MSTR_BUSWIDTH_FULL	(0 << 12)
 #define MSTR_BUSWIDTH_HALF	(1 << 12)
-#define MSTR_ACTIVE_RANKS(x)	((((x) == 2) ? 3 : 1) << 24)
+/* MSTR[27:24] is the active-rank mask. */
+#define MSTR_ACTIVE_RANKS(x)	((BIT(x) - 1) << 24)
 #define MSTR_BURST_LENGTH(x)	(((x) >> 1) << 16)
 
 #define TPR10_CA_BIT_DELAY	0xffff0000
diff --git a/arch/arm/mach-sunxi/Kconfig b/arch/arm/mach-sunxi/Kconfig
index b7ee14c6678..f580f54f8ae 100644
--- a/arch/arm/mach-sunxi/Kconfig
+++ b/arch/arm/mach-sunxi/Kconfig
@@ -713,6 +713,14 @@ config SUNXI_DRAM_A523_DDR3
 	  This option is the DDR3 timing used by the stock boot0 by
 	  Allwinner.
 
+config SUNXI_DRAM_A523_LPDDR3
+	bool "LPDDR3 DRAM chips on the A523/T527 DRAM controller"
+	select SUNXI_DRAM_LPDDR3
+	depends on DRAM_SUN55I_A523
+	help
+	  This option is the LPDDR3 timing used by the stock boot0 by
+	  Allwinner.
+
 config SUNXI_DRAM_A523_LPDDR4
 	bool "LPDDR4 DRAM chips on the A523/T527 DRAM controller"
 	select SUNXI_DRAM_LPDDR4
diff --git a/arch/arm/mach-sunxi/dram_sun55i_a523.c b/arch/arm/mach-sunxi/dram_sun55i_a523.c
index e175fac4008..c8e287a259f 100644
--- a/arch/arm/mach-sunxi/dram_sun55i_a523.c
+++ b/arch/arm/mach-sunxi/dram_sun55i_a523.c
@@ -2,7 +2,7 @@
 /*
  * sun55i A523/A527/T527/H728 platform DRAM controller driver
  *
- * This driver supports DDR3 and LPDDR4 memory.
+ * This driver supports DDR3, LPDDR3 and LPDDR4 memory.
  *
  * (C) Copyright 2024 Jernej Skrabec <jernej.skrabec@gmail.com>
  *
@@ -180,14 +180,29 @@ static void mctl_phy_configure_odt(const struct dram_para *para)
 
 	val_hi = para->dx_odt;
 	val_lo = (para->type == SUNXI_DRAM_TYPE_LPDDR4) ? 0 : para->dx_odt;
-	clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x304, 0x00001f1f,
-			(MASK_BYTE(val_hi, 0) << 8) | MASK_BYTE(val_lo, 0));
-	clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x484, 0x00001f1f,
-			(MASK_BYTE(val_hi, 1) << 8) | MASK_BYTE(val_lo, 1));
-	clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x604, 0x00001f1f,
-			(MASK_BYTE(val_hi, 2) << 8) | MASK_BYTE(val_lo, 2));
-	clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x784, 0x00001f1f,
-			(MASK_BYTE(val_hi, 3) << 8) | MASK_BYTE(val_lo, 3));
+	if (para->type == SUNXI_DRAM_TYPE_LPDDR3) {
+		clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x304, 0x00001f1f,
+				MASK_BYTE(val_lo, 0));
+		clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x484, 0x00001f1f,
+				MASK_BYTE(val_lo, 1));
+		clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x604, 0x00001f1f,
+				MASK_BYTE(val_lo, 2));
+		clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x784, 0x00001f1f,
+				MASK_BYTE(val_lo, 3));
+	} else {
+		clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x304, 0x00001f1f,
+				(MASK_BYTE(val_hi, 0) << 8) |
+				MASK_BYTE(val_lo, 0));
+		clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x484, 0x00001f1f,
+				(MASK_BYTE(val_hi, 1) << 8) |
+				MASK_BYTE(val_lo, 1));
+		clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x604, 0x00001f1f,
+				(MASK_BYTE(val_hi, 2) << 8) |
+				MASK_BYTE(val_lo, 2));
+		clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x784, 0x00001f1f,
+				(MASK_BYTE(val_hi, 3) << 8) |
+				MASK_BYTE(val_lo, 3));
+	}
 }
 
 static bool mctl_phy_write_leveling(const struct dram_para *para,
@@ -937,6 +952,10 @@ static bool mctl_phy_init(const struct dram_para *para,
 		val = 0xf00;
 	else
 		val = 0x300;
+
+	if (para->type == SUNXI_DRAM_TYPE_LPDDR3)
+		val |= 0x100000;
+
 	clrsetbits_le32(SUNXI_DRAM_PHY0_BASE + 0x00, 0xf00, val);
 
 	switch (para->type) {
@@ -1187,6 +1206,23 @@ static bool mctl_phy_init(const struct dram_para *para,
 		writel(0x800030f0, &mctl_ctl->mrctrl0);
 		mctl_await_completion(&mctl_ctl->mrctrl0, BIT(31), 0);
 		break;
+	case SUNXI_DRAM_TYPE_LPDDR3:
+		writel(0x183, &mctl_ctl->mrctrl1);
+		writel(0x800000f0, &mctl_ctl->mrctrl0);
+		mctl_await_completion(&mctl_ctl->mrctrl0, BIT(31), 0);
+
+		writel(0x21c, &mctl_ctl->mrctrl1);
+		writel(0x800000f0, &mctl_ctl->mrctrl0);
+		mctl_await_completion(&mctl_ctl->mrctrl0, BIT(31), 0);
+
+		writel(0x301, &mctl_ctl->mrctrl1);
+		writel(0x800000f0, &mctl_ctl->mrctrl0);
+		mctl_await_completion(&mctl_ctl->mrctrl0, BIT(31), 0);
+
+		writel(0xb00, &mctl_ctl->mrctrl1);
+		writel(0x800000f0, &mctl_ctl->mrctrl0);
+		mctl_await_completion(&mctl_ctl->mrctrl0, BIT(31), 0);
+		break;
 	case SUNXI_DRAM_TYPE_LPDDR4:
 		if (config->clk <= 936) {
 			mr1 = 0x34;
@@ -1323,6 +1359,16 @@ static bool mctl_ctrl_init(const struct dram_para *para,
 	case SUNXI_DRAM_TYPE_DDR4:
 		reg_val |= MSTR_BURST_LENGTH(8) | MSTR_DEVICETYPE_DDR4 | MSTR_2TMODE;
 		break;
+	case SUNXI_DRAM_TYPE_LPDDR3:
+		/*
+		 * FIXME: rank auto-detection only tests up to two ranks,
+		 * but the P85T stock boot0 configures four ranks and uses
+		 * the 0xf mask.  Override the initial mask here; drop this
+		 * assignment once four-rank detection is implemented.
+		 */
+		reg_val = MSTR_ACTIVE_RANKS(4) | MSTR_BURST_LENGTH(8) |
+			  MSTR_DEVICETYPE_LPDDR3;
+		break;
 	case SUNXI_DRAM_TYPE_LPDDR4:
 		reg_val |= MSTR_BURST_LENGTH(16) | MSTR_DEVICETYPE_LPDDR4;
 		break;
@@ -1335,15 +1381,25 @@ static bool mctl_ctrl_init(const struct dram_para *para,
 		reg_val |= MSTR_BUSWIDTH_HALF;
 	writel(BIT(31) | BIT(30) | reg_val, &mctl_ctl->mstr);
 
-	if (config->ranks == 2)
-		writel(0x0303, &mctl_ctl->odtmap);
-	else
-		writel(0x0201, &mctl_ctl->odtmap);
+	if (para->type == SUNXI_DRAM_TYPE_LPDDR3) {
+		writel(0x0f0f0f0f, &mctl_ctl->odtmap);
+	} else {
+		if (config->ranks == 2)
+			writel(0x0303, &mctl_ctl->odtmap);
+		else
+			writel(0x0201, &mctl_ctl->odtmap);
+	}
 
 	switch (para->type) {
 	case SUNXI_DRAM_TYPE_DDR3:
 		reg_val = 0x06000400;
 		break;
+	case SUNXI_DRAM_TYPE_LPDDR3:
+		if (config->clk < 400)
+			reg_val = 0x08020400;
+		else
+			reg_val = 0x09020400;
+		break;
 	case SUNXI_DRAM_TYPE_LPDDR4:
 		reg_val = 0x04000400;
 		break;
@@ -1403,6 +1459,8 @@ bool mctl_core_init(const struct dram_para *para,
 static const struct dram_para para = {
 #ifdef CONFIG_SUNXI_DRAM_A523_DDR3
 	.type = SUNXI_DRAM_TYPE_DDR3,
+#elif defined(CONFIG_SUNXI_DRAM_A523_LPDDR3)
+	.type = SUNXI_DRAM_TYPE_LPDDR3,
 #elif defined(CONFIG_SUNXI_DRAM_A523_LPDDR4)
 	.type = SUNXI_DRAM_TYPE_LPDDR4,
 #endif
@@ -1491,6 +1549,12 @@ unsigned long sunxi_dram_init(void)
 		config.tpr12 = 0x0e0d0a0c;
 		config.tpr14 = 0x48484848;
 		break;
+	case SUNXI_DRAM_TYPE_LPDDR3:
+		config.odt_en = 0x68686868;
+		config.tpr11 = 0x68686868;
+		config.tpr12 = 0xc0b0a0d;
+		config.tpr14 = 0x50505050;
+		break;
 	case SUNXI_DRAM_TYPE_LPDDR4:
 		config.odt_en = 0x84848484;
 		config.tpr11 = 0x9a9a9a9a;
diff --git a/arch/arm/mach-sunxi/dram_timings/Makefile b/arch/arm/mach-sunxi/dram_timings/Makefile
index 5de9fd5aab4..577fe023f6f 100644
--- a/arch/arm/mach-sunxi/dram_timings/Makefile
+++ b/arch/arm/mach-sunxi/dram_timings/Makefile
@@ -9,4 +9,5 @@ obj-$(CONFIG_SUNXI_DRAM_H616_LPDDR4)	+= h616_lpddr4_2133.o
 obj-$(CONFIG_SUNXI_DRAM_A133_DDR4)	+= a133_ddr4.o
 obj-$(CONFIG_SUNXI_DRAM_A133_LPDDR4)	+= a133_lpddr4.o
 obj-$(CONFIG_SUNXI_DRAM_A523_DDR3)	+= a523_ddr3.o
+obj-$(CONFIG_SUNXI_DRAM_A523_LPDDR3)	+= a523_lpddr3.o
 obj-$(CONFIG_SUNXI_DRAM_A523_LPDDR4)	+= a523_lpddr4.o
diff --git a/arch/arm/mach-sunxi/dram_timings/a523_lpddr3.c b/arch/arm/mach-sunxi/dram_timings/a523_lpddr3.c
new file mode 100644
index 00000000000..76efa5a0b65
--- /dev/null
+++ b/arch/arm/mach-sunxi/dram_timings/a523_lpddr3.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * sun55i A523 LPDDR3 timings
+ *
+ * (C) Copyright 2026 Mikhail Kalashnikov <iuncuim@gmail.com>
+ *
+ * FIXME: These are not the correct LPDDR3 timings. They are a working
+ * "safe" fallback that allows the Teclast P85T, currently the only known
+ * A523 board with LPDDR3, to boot. They only work with reduced DRAM
+ * clock rates and are neither derived from the vendor boot0 programming
+ * nor fully JEDEC-compliant. Replace this file with proper vendor-derived
+ * or JEDEC timings as soon as they are available.
+ */
+
+#include <asm/arch/dram.h>
+#include <asm/arch/cpu.h>
+
+void mctl_set_timing_params(u32 clk)
+{
+	struct sunxi_mctl_ctl_reg * const mctl_ctl =
+			(struct sunxi_mctl_ctl_reg *)SUNXI_DRAM_CTL0_BASE;
+	u8 tccd		= 2;
+	u8 tfaw		= max(ns_to_t(50, clk), 4);
+	u8 trrd		= max(ns_to_t(10, clk), 1);
+	u8 trcd		= max(ns_to_t(24, clk), 2);
+	u8 trc		= ns_to_t(70, clk);
+	u8 txp		= max(ns_to_t(8, clk), 2);
+	u8 trp		= ns_to_t(27, clk);
+	u8 tras		= ns_to_t(42, clk);
+	u16 trefi	= ns_to_t(3900, clk) / 32;
+	u16 trfc	= ns_to_t(210, clk);
+	u16 txsr	= ns_to_t(220, clk);
+
+	u8 tmrw		= 5;
+	u8 tmrd		= 5;
+	u8 tmod		= max(ns_to_t(15, clk), 12);
+	u8 txs		= 4;
+	u8 txsdll	= 16;
+	u8 txsabort	= 4;
+	u8 txsfast	= 4;
+	u8 tcl		= 7;
+	u8 tcwl		= 4;
+	u8 twr2rd	= txp + 9;
+
+	/* set DRAM timing */
+	writel((0x10 << 24) | (tfaw << 16) | (0x18 << 8) | tras,
+	       &mctl_ctl->dramtmg[0]);
+	writel((txp << 16) | (txp << 8) | trc, &mctl_ctl->dramtmg[1]);
+	writel((tcwl << 24) | (tcl << 16) | (0x0d << 8) | twr2rd,
+	       &mctl_ctl->dramtmg[2]);
+	writel((tmrw << 20) | (tmrd << 12) | tmod, &mctl_ctl->dramtmg[3]);
+	writel((trcd << 24) | (tccd << 16) | (trrd << 8) | trp,
+	       &mctl_ctl->dramtmg[4]);
+	writel(0x05050503, &mctl_ctl->dramtmg[5]);
+	writel((txp + 2) | 0x02020000, &mctl_ctl->dramtmg[6]);
+	writel((txsfast << 24) | (txsabort << 16) | (txsdll << 8) | txs,
+	       &mctl_ctl->dramtmg[8]);
+	writel(0x00020208, &mctl_ctl->dramtmg[9]);
+	writel(0xE0C05, &mctl_ctl->dramtmg[10]);
+	writel(0x440C021C, &mctl_ctl->dramtmg[11]);
+	writel(8, &mctl_ctl->dramtmg[12]);
+	writel(0xA100002, &mctl_ctl->dramtmg[13]);
+	writel(txsr, &mctl_ctl->dramtmg[14]);
+
+	writel(0x00890156, &mctl_ctl->init[0]);
+	writel(0x01f20000, &mctl_ctl->init[1]);
+	writel(0x00001705, &mctl_ctl->init[2]);
+	writel(0, &mctl_ctl->dfimisc);
+	writel(0x0083001c, &mctl_ctl->init[3]);
+	writel(0x00010000, &mctl_ctl->init[4]);
+	writel(0, &mctl_ctl->init[6]);
+	writel(0, &mctl_ctl->init[7]);
+
+	clrsetbits_le32(&mctl_ctl->rankctl, 0xff0, 0x660);
+
+	/* Configure DFI timing */
+	writel(0x028c8006, &mctl_ctl->dfitmg0);
+	writel(0x100202, &mctl_ctl->dfitmg1);
+
+	/* set refresh timing */
+	writel((trefi << 16) | trfc, &mctl_ctl->rfshtmg);
+}
-- 
2.56.1

