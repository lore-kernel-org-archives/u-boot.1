Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382AC606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 11:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U1KeYD9p;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XL93nnSd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A18560B36;
	Thu, 24 Dec 2026 11:58:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4jnrGfhs4ygY; Thu, 24 Dec 2026 11:58:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5198960BEF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798113489;
	b=Vt4+RkscuQR3wlr64QZvBmNd4634hyzkbrVKsm04ScRwQqMu+BVwLkRZcAUK2sIGIrpb
	 u+dcKr5GlITeGjCfuoNfAC1qrlah3Zl5EyhDLQXsBySUECqsxYSUepPl9WaSyDHfm1jDR
	 LPRzuYMTnjHOae4qtxXeMhNlSIFA5JiGFS1T6OBa97ztyW4oZD4FsoERyruyp2lDcWdle
	 CCqUuw4fOlPxDMT0UZEB1evL5uS+dEstsczaF/bOUkMYxAPc5KgWsucr4pmJH3dtEoHPh
	 4y2BggbJ2sfcjWJhXZVKd5fFogm8GK3+ERqSCBw4SALfnm3Ld0jLczF2gjc1+dEcATg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798113489;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3Apx650OiMMUkjfKPoBD8729aGdjpUshRq1nWKrzmPM=;
	b=dCchnzMLwqXRBnVe1YV4h52iPdBQcOjH0lto6O8jSK8RCtubPRqT1GK4O5/ILZ+bolbo
	 gWLoxQYQMnYbgz4j/wnTZ+QQ5Iy+HVMBkmTcFGFzPhN55ntEY1NJvYlsG4BMopCraDMPm
	 dxcbflh/8SlI6tXl/EUZJ5R/9xKUBiUqsTuuxQ7O3XRQSUddO0PR9UXMmNTfqAcKJg7RZ
	 Wp/jEz5ft4yDUq67xttAVu+pwkSVrONgvCFh6cotNuzAmNlbeU5DYFEzTukJq+lCfRdr6
	 XhGk2wwHR17VEydftWfhKR0K0HVtXGV7O56QNqi//8Wahn8PpFUZ727iXgT3LLRH+Rw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798113489;
	bh=3Apx650OiMMUkjfKPoBD8729aGdjpUshRq1nWKrzmPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U1KeYD9pNxRHFfsxrjV1Rwfbcco5GHp7nAaafk0hMJxt4rIUdq0o/5x9vqexATuJA
	 LbMYgBO3WQhwuB5ZtYH+b4QCbio/h2hu0ctBpb/7V2FIPhtjNxRF8Ac0zO9SqChwq+
	 1zj+IYVrckysQD/OypP2zHx6fL6YACygp6R+Du+LJ7xeKoyzcHujqdmamI5v9fhTSr
	 OcaIvd3DEw4jDx5HPuxsZePUZn1bWYcoVPCwc/7xrBxQToRtVmmmz8dSyUcKYr01vN
	 jFupP62vtEQFnGAf+rF1J64d4gboeoiybccUewG3dKN5gZeCPOPeCKS4kQnfORp6sc
	 k0DRS6StSqOpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5198960BEF;
	Thu, 24 Dec 2026 11:58:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 96BE23A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 886AE40D43
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G6kevmQMZAJC for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 11:58:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3CB0D40D38
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=XL93nnSd
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3CB0D40D38
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:06 +0000 (UTC)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f721f49a7eso16651465ad.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 03:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798113485; x=1798718285;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Apx650OiMMUkjfKPoBD8729aGdjpUshRq1nWKrzmPM=;
 b=XL93nnSdZDTixOmyPYqQYV41N3Dbi3WhCXruqdeQfxUNUcqlNo1HHopMClMOLxNXQo
 7NJ8/j0LZSN11SF5hFKaL9+wjeJp/Zw/Lw8LuM0P5q/907RYr7SH4xjrbVF4qvwZPjMj
 CM1MBnIbA+QtQ0cwmiSuvXw4SJfcoDp00DsTqZ8obFgXgwsxZgnIiQ2IHAabJMGYuCyr
 u/wnif11N0sdIdmMsD0eYtvlq9WaKegQFdRumQltoUc3rSTTCMBDcETBmn8qknSDDq2d
 nBBnQq86kedn8e0tRMXIJkMznyx5zYU/MY9napRYJd3XxQwfmNV1UUKzrYT5W3NR9v+m
 e/KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798113485; x=1798718285;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3Apx650OiMMUkjfKPoBD8729aGdjpUshRq1nWKrzmPM=;
 b=Rk5ccPea8vPyGOCm7iG7VSLZaBJ3BYnuM/KKwQpMEXuHgZm6h81YyQq5p2Q2SfimzX
 dEX3rhW8/HpNMKhF0OM8DhLBkTmLPzPaVG6nfCmQweKP5msofhw2ggrpeH+LJdslhkIU
 qe4Z+SYpikFqfZo96AMMYIGppyz5qZLyiMbJIFQbzI9s2qLv/JlVhI/w+eBNoe8Q0j5h
 1mE10MIRyCK8IRi2d2XhfCpDG8gM4s6bQxtEpRJPaLy5xRWW2klW8/geVhuX6Ng+UJug
 WoZL6/TX5066bnxh6xG8PRVgD4qtUptFGTSUqx8QNTMI7OszYhVQzrn8AiOll84qspKH
 zWLg==
X-Forwarded-Encrypted: i=1;
 AL+hErFL9dUs3e9elBZQz3YXG29V+a0vnpWxDuI7pXwmDJfUImaADGpqyqTTNbNL76bTI+oIAIlpwqk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uExadcqYtCnTyxqV/xurIMbLRX2pNcckl2tVV2WZrMfu+34gVu1
 oJc/TfLaXr2S5Y594ww6RCj+PXF60JmplxaTZRQQeP3LkQ3fomFVOUlPTdk5evpF8w==
X-Gm-Gg: AZFdTZdBEFG5pVmuqZJSVCrw8wL6jTwmzY5fSgOfsDEs5EVIrqfT4kREKtI/DS8tz7Z
 706Ft2xepnfUTtlbSKIeU4H/Y3hJA0udY1vBZM7ghSWmJajKiXs/ggZZd1RhEh+nqx1h27Io7hd
 O1kkxh3HlWZuSlwaPCaM9To2mpmwFejEBU+k56WMY1RE+1azIEMgyhprTbzVF3xqb0LgUM15E0d
 lpMk0dCI2JNkiXbw5GXAEnzEjGDzzdH2qUo9KUObuGECAD1mmClBFeujaQoM5KpgxC4gjVvpE8z
 H7AKUa1AFXuShCHFzPSEzOC+Ei/sfnt0f2V2hnryYepl1byAq06sx3Ic7YCQw0IFjjTtBaKYkm+
 ymehqzslGLy1mjOOajxO7ETlBw6DK9aSfbt+16KzTXJn2p+4UbChM8zxyI6VbPG6HYr12XemK9X
 mhdyREZpy0OgepNwf/eKHqaJyipZ7elEQEhLvguClJV8Qh07J6FGNTaMXVCYOlwePCMOb4WQa1o
 jS5peLaaR2n9mVRzHZ6uhb92G5gGJZKAKwb8ORQ7OKwICpATK9DbdnHP7bjGvuglZxldTL1Xq8V
 VJtwi2VhtvJM1DMb3SJ8IusDJtoGshF18RGgGNcR9fmoqpxUYFkH2mHRxPkWUtkyuxvGk1u1rpn
 AIU/QJM2HMB5I+1XMIUGIW7qZBt6YQ6rox69cRw==
X-Received: by 2002:a17:903:ac7:b0:2f7:1c0a:2454 with SMTP id
 d9443c01a7336-2f772395cfdmr71913795ad.34.1798113485394; 
 Thu, 24 Dec 2026 03:58:05 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f71c35eb42sm99047465ad.38.2026.12.24.03.58.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 03:58:05 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Dinesh Maniyam <dinesh.maniyam@altera.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH 2/2] arm: socfpga: agilex5: Let SPL load BL31 from SD into
 secure DRAM
Date: Thu, 24 Dec 2026 18:57:54 +0700
Message-ID: <20261224115754.2810223-3-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224115754.2810223-1-jjc@jclark.com>
References: <20261224115754.2810223-1-jjc@jclark.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_SPL_ATF, sdram_set_firewall_non_f2sdram() keeps the first
1 MiB of DRAM secure. BL31 is loaded at its start, 0x80000000. The SD
controller's DMA is non-secure, so it cannot write there and SPL fails to
load BL31. On a Terasic DE25-Nano, SPL prints the following messages on
the serial console:

  Trying to boot from MMC1
  ## Checking hash(es) for config board-0 ... OK
  Error reading cluster
  ## Checking hash(es) for Image atf ... crc32 error!
  Bad hash value for 'hash' hash node in 'atf' image node

Make the SD controller's transactions secure in SPL. The
socfpga-smmu-secure-config device tree node already clears the same
register in spl_perform_arch_fixups(), after the images are loaded and
before BL31 starts, so this does not outlast SPL.

The register is io_tbu_stream_ctrl_reg_2_sdmmc in the System Manager. The
value 0x33 makes reads and writes secure and enables their StreamIDs. The
Agilex 5 HPS Technical Reference Manual (814346) calls it
ENABLE_STREAMID_SECURE_TX. Altera's downstream U-Boot (branch
socfpga_v2026.10) writes the same value, from
commit b5e03867cb52 ("HSD #16026967012: arch: socfpga: agilex5: Refactor MMC initialization in SPL").

With this and the previous patch, the DE25-Nano boots from SD with SPL
from this tree.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../arm/mach-socfpga/include/mach/system_manager_soc64.h | 3 +++
 arch/arm/mach-socfpga/spl_agilex5.c                      | 9 +++++++++
 2 files changed, 12 insertions(+)

diff --git a/arch/arm/mach-socfpga/include/mach/system_manager_soc64.h b/arch/arm/mach-socfpga/include/mach/system_manager_soc64.h
index bf58440aa1..a5309c7ee6 100644
--- a/arch/arm/mach-socfpga/include/mach/system_manager_soc64.h
+++ b/arch/arm/mach-socfpga/include/mach/system_manager_soc64.h
@@ -34,6 +34,9 @@ void populate_sysmgr_pinmux(void);
 #define SYSMGR_SOC64_ECC_INTMASK_CLR		0x98
 #define SYSMGR_SOC64_ECC_INTMASK_SERR		0x9C
 #define SYSMGR_SOC64_ECC_INTMASK_DERR		0xA0
+/* io_tbu_stream_ctrl_reg_2_sdmmc */
+#define SYSMGR_SOC64_SDMMC_STREAM_CTRL		0x190
+#define SYSMGR_SOC64_SDMMC_STREAM_CTRL_SECURE	0x33
 #define SYSMGR_SOC64_USB3_MISC_CTRL_REG0	0x1F0
 #define SYSMGR_SOC64_MPFE_CONFIG		0x228
 #define SYSMGR_SOC64_BOOT_SCRATCH_POR0		0x258
diff --git a/arch/arm/mach-socfpga/spl_agilex5.c b/arch/arm/mach-socfpga/spl_agilex5.c
index 2c3e40b664..2c1d75f50d 100644
--- a/arch/arm/mach-socfpga/spl_agilex5.c
+++ b/arch/arm/mach-socfpga/spl_agilex5.c
@@ -107,6 +107,15 @@ void board_init_f(ulong dummy)
 		}
 	}
 
+	/*
+	 * The first 1 MiB of DRAM is secure and BL31 is loaded there. Make the
+	 * SD controller's DMA secure so that it can write to it. The
+	 * socfpga-smmu-secure-config node undoes this after loading.
+	 */
+	if (IS_ENABLED(CONFIG_SPL_MMC) && IS_ENABLED(CONFIG_SPL_ATF))
+		writel(SYSMGR_SOC64_SDMMC_STREAM_CTRL_SECURE,
+		       socfpga_get_sysmgr_addr() + SYSMGR_SOC64_SDMMC_STREAM_CTRL);
+
 	if (IS_ENABLED(CONFIG_CADENCE_QSPI))
 		mbox_qspi_open();
 
-- 
2.56.1

