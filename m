Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864C4606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 22:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HXUd1aV+;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1jDlW7jj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64FEB40D42;
	Sat, 12 Dec 2026 22:26:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GLvN5n7EzybR; Sat, 12 Dec 2026 22:26:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3D16240CF1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797114344;
	b=k5MOLNy9TdbrosZjZE2DEObRa2Q57dpEjhSJnnSnMGu9ZbMlT53kq5GNCGB5PWpW9Bu+
	 h+vWSwIb2DOiOE8ia9MvLv585HdVp4r/QOXZZ6orsMbJP60/ioWvG7aWUIvjMPTZD60Kq
	 xfBSMUiug4RtZb7seT9MOd39RkFfxO5gMn2SQW3iHfgWP/SLv7c1lQtDbLEs3CLwApdET
	 2QIpRoeH3bY6KJtkEydvC9yiADmQ3H01fC0SSRH9xI+nWkzNi+rTEi8OrIil1LeDAPwww
	 1E3yfUb9QK8xYh61pn7HeZAEDvCBB8ywLH+Tf51awmEXMO2sKQzQck1yWlEdvs+vFhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797114344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ri0UTjr1EiuUjmeBzbydULX3wArImi/DjDe5YU99DZM=;
	b=aZiIEKwaVYxZGVi1t1GJqRHa9mzL8ZNjMR8j/7WmyrVPQKRoP0xs/hu9zf6ynTeHCyBm
	 Sx26OKXHIb+m/b6OYWikvwi62yzP4ilWebEvhaNPYWJUK/C/dN5lDjm4KtfyiNC6s0lJZ
	 9lRvQwsz+UACdwtlW3l1vNT5Ht8GhERqmGLsY+puqX411khU+PbLNm/MZvavJpIJyeLyy
	 GI+Dz1iMkFXeg6/XTdY6fJiGfe7H3zL/gqkatUDvsNcxt5EpbGVcRkZux7jo1YK5PWY2p
	 zhUFv3tbijNpf7zw7u7MV0A4Ucd5PwZpmmCjLepX02LJlMqafUZeSau+89n+Lr9jDmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797114344;
	bh=ri0UTjr1EiuUjmeBzbydULX3wArImi/DjDe5YU99DZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HXUd1aV+qmFCyYggM5pYr2GR5tp3gF2gYGY3fXQ23aTcCdMpbouf4NSYhf5nw01db
	 /+JOuLhcKRfF/wks8uRlAzvHjq8TOioxnUCzIIb95wf8tr1TtEZgutCHPO/hNR5Y7d
	 tubziA1YgDxwih2IddtyfglW+rL8q9EXjaHCRWUXIq34UGdM21O3gYpfpSARuEvUY4
	 zZV5Iu4b8S2yHq6xf6sn93P4Ld/DxY6ptuSBWuecGrHX+eVk0DhfUm2BAoMgaA+wfO
	 +Ufl49IpEUIBhM9TW7lUnt7dbCXi+r6LVc2kKXuy4UuaBaq1+amf84bGjnXeceW2/G
	 rSNVdiPX3eyVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D16240CF1;
	Sat, 12 Dec 2026 22:25:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 557BED7
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:25:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C2B1811B2
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:25:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oO-VIbQxksgg for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 22:25:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 88E0281157
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=119.15.109.137
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=119.15.109.137;
 helo=www.nmnhosting.com; envelope-from=alastair@d-silva.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org
 header.a=rsa-sha256 header.s=2025a header.b=1jDlW7jj
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 88E0281157
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:25:41 +0000 (UTC)
Received: from Hawking.lan (hawking.lan [10.0.1.4])
 by www.nmnhosting.com (Postfix) with ESMTP id 93D2C40AEE;
 Sun, 13 Dec 2026 09:25:33 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a; 
 t=1797114333;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ri0UTjr1EiuUjmeBzbydULX3wArImi/DjDe5YU99DZM=;
 b=1jDlW7jj5+FS8HvQdgXvXuawTuddyUiNyrjNQa25QLlcBLhN9WKUxfk0tPiNzxnlbuJTqU
 L5C/dzwKxAd39tyQ5ZBBGOjmVAnTK+In1h+cpMnnhtIpTREPqj3qHi191PebN2yx4CTdw6
 L5jfqEMtyb/8FBDWV9UdfPmVrqKqD3zvArV7cto3nsY9BtvCE95Vt5zrgN8CN4NgPXBt5s
 JSJrKlmesXQ/YqSjKSvSSpVFcIhPjApaBcYu+5DM71iPCa0w/yLgnMLR33ID6aPDDUR622
 rvIj1PF25LcdFfodFA7y+ZU/FOnuQlXvLIxw0ei3MBfBQuxwj3vs8RYRaqOlLg==
X-GPT-Reason: legitimate; This is a personal/technical email matching
 the intended mailbox (alastair@d-silva.org) and the sender
 (alastair@d-silva.org). The content is a specific technical patch
 for firmware compilation (sunxi: dram: a733), which aligns perfectly
 with the personal/professional domain of the recipient. There
 are no phishing indicators, no external URLs, and no marketing/scare
 tactics present; the message follows a standard development workflow
 for software patches.
From: Alastair D'Silva <alastair@d-silva.org>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Andre Przywara <andre.przywara@arm.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Daniel Golle <daniel@makrotopia.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Johan Jonker <jbx6244@gmail.com>
Subject: [PATCH v2 6/7] sunxi: dram: a733: Wire ARC PMU firmware into Kbuild
Date: Sun, 13 Dec 2026 09:24:51 +1100
Message-ID: <20261212222452.2930528-7-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212222452.2930528-1-alastair@d-silva.org>
References: <20261125231442.1266343-1-alastair@d-silva.org>
 <20261212222452.2930528-1-alastair@d-silva.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CONFIG_DRAM_SUN60I_A733_PMU and SPL Kbuild rules to compile the ARC EM4 PMU firmware into dram_sun60i_a733_pmu_fw.h.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 arch/arm/mach-sunxi/Kconfig  |  9 +++++++++
 arch/arm/mach-sunxi/Makefile | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/arch/arm/mach-sunxi/Kconfig b/arch/arm/mach-sunxi/Kconfig
index b7ee14c6678..94360881996 100644
--- a/arch/arm/mach-sunxi/Kconfig
+++ b/arch/arm/mach-sunxi/Kconfig
@@ -755,6 +755,15 @@ config DRAM_MBUS_CLK
 
 endif
 
+config DRAM_SUN60I_A733_PMU
+	bool "Allwinner A733 LPDDR5 ARC PMU firmware"
+	depends on ARCH_SUNXI
+	default y if DRAM_SUN60I_A733
+	help
+	  Build the freestanding ARC EM4 LPDDR5 PHY Management Unit (PMU)
+	  training firmware header (dram_sun60i_a733_pmu_fw.h) during SPL
+	  builds.
+
 config DRAM_ZQ
 	int "sunxi dram zq value"
 	depends on !MACH_SUN50I_H616
diff --git a/arch/arm/mach-sunxi/Makefile b/arch/arm/mach-sunxi/Makefile
index ff475d8fff5..54f7246cc5c 100644
--- a/arch/arm/mach-sunxi/Makefile
+++ b/arch/arm/mach-sunxi/Makefile
@@ -50,4 +50,37 @@ obj-$(CONFIG_DRAM_SUN50I_A133)	+= dram_sun50i_a133.o
 obj-$(CONFIG_DRAM_SUN50I_A133)	+= dram_timings/
 obj-$(CONFIG_MACH_SUN55I_A523)	+= dram_sun55i_a523.o dram_dw_helpers.o
 obj-$(CONFIG_DRAM_SUN55I_A523)	+= dram_timings/
+
+ifdef CONFIG_DRAM_SUN60I_A733_PMU
+PMU_FW_DIR := $(srctree)/arch/arm/mach-sunxi/pmu
+PMU_FW_SRCS := \
+	$(PMU_FW_DIR)/pmu_primitives.c \
+	$(PMU_FW_DIR)/pmu_clock.c \
+	$(PMU_FW_DIR)/pmu_telemetry.c \
+	$(PMU_FW_DIR)/pmu_cbt.c \
+	$(PMU_FW_DIR)/pmu_deskew.c \
+	$(PMU_FW_DIR)/pmu_eye.c \
+	$(PMU_FW_DIR)/pmu_train.c
+PMU_FW_HDRS := \
+	$(PMU_FW_DIR)/sunxi_pmu_abi.h \
+	$(PMU_FW_DIR)/dwc_ddrphy_pmu_regs.h \
+	$(PMU_FW_DIR)/pmu_fw.h \
+	$(PMU_FW_DIR)/pmu.ld
+
+quiet_cmd_pmu_fw = PMUFW   $@
+      cmd_pmu_fw = $(PYTHON3) -B $(PMU_FW_DIR)/build_pmu_fw.py \
+		   $(if $(ARC_CROSS_COMPILE),--cross-compile $(ARC_CROSS_COMPILE)) \
+		   $(if $(PMU_FW),--pmu-fw $(PMU_FW)) \
+		   $(if $(filter 1 y,$(BINMAN_ALLOW_MISSING) $(ALLOW_MISSING)),--allow-missing) \
+		   --src-dir $(PMU_FW_DIR) \
+		   --ld-script $(PMU_FW_DIR)/pmu.ld \
+		   --out $@ $(PMU_FW_SRCS)
+
+$(obj)/dram_sun60i_a733_pmu_fw.h: $(PMU_FW_DIR)/build_pmu_fw.py $(PMU_FW_SRCS) $(PMU_FW_HDRS) $(PMU_FW) FORCE
+	$(call if_changed,pmu_fw)
+
+always-y += dram_sun60i_a733_pmu_fw.h
+targets += dram_sun60i_a733_pmu_fw.h
+clean-files += dram_sun60i_a733_pmu_fw.h
+endif
 endif
-- 
2.53.0

