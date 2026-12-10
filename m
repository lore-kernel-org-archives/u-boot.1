Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB8F606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hily4+Xj;
	dkim=pass (2048-bit key) header.d=praqsys-net.20260707.gappssmtp.com header.i=@praqsys-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P0IGvMIa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0AE2D83B10;
	Thu, 10 Dec 2026 02:06:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l5HSTl5NVhxM; Thu, 10 Dec 2026 02:06:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4459C83B16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868366;
	b=V/Mg8weBtMYz596JG98vc8BOubS7uGCgTqcTkQSo7gkH3CIvKId4/uF1Twih8/FQSAzz
	 i4VGwIH8/3gDXAchczo5Vf4LLwhKCtJAQkIf1F6AAhG2Cx7gHj/WekUl9wffS0m6qxJ5r
	 8rqxX8b6BrYmjNwF3m8prgObqM+KNyjKM/8hwxduR+yc2V8USOqz5cjNNz1ASOku/jsLz
	 tQhrN2KeqvVcRH+SU4iIa/E1SKcfgK/Z2IOuSdCqYBBorehjZEL/bYzS5MlSLp5ROZo4o
	 VVMNxbQUWjxBy7MAPkiOJtRrUqWWhAPaMaxcvPhNS3gJqhNts/fekfnaZAZt1AH5ZUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868366;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MEvJJ9w3VEt/ZoaY/+ennHfdoDKDjCc7iP+sHBIlPpc=;
	b=kKAOVdoGlm1u/D/EiibbX+RLxvwfmchF53HQ9xvarR417wYVRBJlnjRubCD09qpge67g
	 s/eXBx6Ww5c8+zkT1IUCtwmu6vXfNtH59BMB7mpjjQ3jyFWwM3wCp0PC32mP9mIwmfHf+
	 W0ZeJO9e52AxDmb83fAZOPqXWcxfy/DQrkf90o+0x6CQX2g8ogHhZg+PTFOTHpKOkxpZD
	 FK5vXyEjh1FG5gvNk7LeDddSDGLpJyFnUqwwrYZHEdncwxg6z30hOELNBmYtTQiEirjDU
	 dXGEdwgnThDZE7KV7KgmtBicbRvXYPgRORa2smakpJNU9zqBwqresCOpj4VwOK7SEGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=fail header.from=praqsys.net;
	dkim=pass header.d=praqsys-net.20260707.gappssmtp.com header.i=@praqsys-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P0IGvMIa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868366;
	bh=MEvJJ9w3VEt/ZoaY/+ennHfdoDKDjCc7iP+sHBIlPpc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hily4+XjS+aw5SE39VFzDXrh75ZQ68Q4QUI2lDfUi9N10/MiQKGahChxFg0/ctdhR
	 pE7PpBHifrPblnspBB2e+zJwQyEMBjL6ANSX/+LCqz+q0wcL4CVwyjTHEWt2Ci/0j9
	 Yn6wRb9l2+GNTiA3wUT2iFAweHDJfvBeR1SBGT7bxvlIlpQ+o+z7jnzuIYb5BsR7JJ
	 9A1QG+JJGlqdZS97UDnAXRb+ilESCqRnRXHdKuJSWKkmKoWJQ5HSBZPMW7owE6nA8v
	 CJdcEMy7bOuaJzDm45rLfGCNWzfgNZVja0U2Cc6uFXF3OcQreQBlgdVWouCwWnB2/l
	 Wq02VckiU5m3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4459C83B16;
	Thu, 10 Dec 2026 02:06:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 83DD02BD
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7564D83C04
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cAa3fyS-0jSB for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 01:41:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B732F83C00
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42e"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com;
 envelope-from=chris@praqsys.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=praqsys.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=praqsys-net.20260707.gappssmtp.com
 header.i=@praqsys-net.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=P0IGvMIa
Received: from mail-pf1-x42e.google.com (mail-pf1-x42e.google.com
 [IPv6:2607:f8b0:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B732F83C00
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:20 +0000 (UTC)
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so1310001b3a.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 17:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=praqsys-net.20260707.gappssmtp.com; s=20260707; t=1796866880; x=1797471680;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MEvJJ9w3VEt/ZoaY/+ennHfdoDKDjCc7iP+sHBIlPpc=;
 b=P0IGvMIa2O/1ge3daVDcRtjEwhYQMxX7K7h1/Cpd8lAdDlHrcVHJFQqyTfY9F3Qsye
 fhpSTaDToZm6eO0OLrGhzER8aC6vd/uOwy22n3C0i/bgBnJIeY8X9Z+NIxG3sFf6uAwg
 FqrMgS7sa3wdRZ3FUkr43iG6hmb2l5WmkH+AvzT36itjolw2lIMylObp0HRybcnTm2Yv
 dH0i+uL6wkvgprkw3DdM4lb90JVdSFMm/Ht5sYgC85eX6ZmN+fVLeLwtFDNzVabymAkG
 9MvF96gSrZOQTssm9Ieq7Skf0L+yf24LUq8qHiuMR56xde7Le5Z4hl/eiq8+LZZfjDCh
 oxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796866880; x=1797471680;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MEvJJ9w3VEt/ZoaY/+ennHfdoDKDjCc7iP+sHBIlPpc=;
 b=YCrV/s2a2KVQ2S4kN8ebkVk5XGyVf068TapOJcg+E7c9uZpt0Uuoj1qmSi8zSx56ET
 iLKaSYSLC7dQ3vsspxj+vK40t5qukhFERjALWQQMrqLZ0Of57JC3QniNeyGwaDACXvA4
 RkviodilGtXjUnHkRxcB3dIjuosDhIzJ9LkG6GJIiXyY72q1x7Bh34rgfZJL2JuHEFYx
 CQM9Yn0AGVMM0L6PUtcnkNHoV1OPW2WMyYd4PzKXYsh+vZa1XI8ZoBLE+R8aPM9abe0M
 58U5TnFdb+4zCNfz7hzO1HYeGRouSaifcYsFafS7MmZ9bgJahnJUlk4sUQLFWG1kacSa
 MmGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHXOPjNxxG8lv83Ols4CLJkcq+NweSVXYUyXeM/aPYOFfDWqkoWfpAL3NjDXsC8BiRhav5LpzY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHefmx5bTvscktI0vdAVTZgHA8ZYJ0gZwuGq4znYVM6j0Lz5zn3
 q3YGcf1+Xv0+A7VWijqFWRnVQC6lT1hl/XBgmFbPJUOkf6Fdjox6hiBBneyk/KUtayzC
X-Gm-Gg: AZFdTZfLiFcAn0xfrpkdEwRCM0iCycLyBcKYk2SzosLHtE8a0nv9tBMsiewrVq0JY3v
 yLOHmXV603qRFPheWM2+WLgnC1bXbEaBZfphOnRuFKtENycMlU/ZZlLFy2rYxn0RWFnkdmv3CNU
 CfkkGmA00QEY97pPKuk6XHSAJRJPCOQowmdHGDY9mWy8qttasRarTur7zS4RblSobPYibyadb8s
 Y6+EBjF+y9YP89ADFJs+NK8fw6R9zBtPNVMovpLqg1E6Q7fjreq2WKrBlOO3+pTFgrIRQgwvLg8
 ILdtx1rzph99zCAvixvcqdfNzVl1gqDgP6g3e1/2YKkQ7oPsLNB043ygri2TeINkiQA5VunvTD7
 GNwlRM7LZH6f1eQtS+kyJIinMMk2MbAS6me+s4ZCey8/2OYiLsA1R+SS7WsDROzE63qyBIfrLNs
 PRNi4YJr30wd6mh8ixxvBuhavbYbpWFFLVfdkwvwcsoFJWPAU4LmeB2yaGuV5Q568xpHHC7nvmz
 K/qlBcVIXv+Nu3T9o25/lH97z38bxc+jnegT/EW/H9NWo9Jqtvb4Nm4VxeH4tOvNSkGSCe7SN4s
 NsV4NuQy68WxuRFEh224/ldJc0OG91Fj0oYIxgM=
X-Received: by 2002:a17:90b:2644:b0:3b0:9781:ee8b with SMTP id
 98e67ed59e1d1-3b86f3864fbmr4649040a91.26.1796866879739; 
 Wed, 09 Dec 2026 17:41:19 -0800 (PST)
Received: from malchior.. ([79.127.233.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89f5f7155sm701643a91.0.2026.12.09.17.41.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 17:41:19 -0800 (PST)
From: Chris Slothouber <chris@praqsys.net>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Chris Slothouber <chris@praqsys.net>, Tom Rini <trini@konsulko.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 1/2] rockchip: rk3328: Make WDT and TSADC trigger a first
 global reset
Date: Wed,  9 Dec 2026 17:37:32 -0800
Message-Id: <20261210013733.576688-2-chris@praqsys.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261210013733.576688-1-chris@praqsys.net>
References: <20261210013733.576688-1-chris@praqsys.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:55 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3328 the watchdog and the TSADC trigger a second global reset by
default (CRU_GLB_CNT_TH bits 15 and 14 clear). According to the RK3328
TRM, that reset covers all logic except the GRF and the GPIOs, so pin
muxing, the SD card's power switch and the I/O voltage settings keep the
state the OS gave them. On a Libre Computer ROC-RK3328-CC booting from
SD, the board then never came back after a watchdog reset: no TPL
output, the board dark until power cycled. That defeats the watchdog.

Set both bits in arch_cpu_init() so that the watchdog and the TSADC
trigger a first global reset, which resets all logic. PX30 does the same
in arch_cpu_init() since commit 4b564460023a ("rockchip: px30: make
watchdog and tsadc trigger a first global reset"), and RK3399 sets the
equivalent bit in U-Boot and TF-A.

Tested on a ROC-RK3328-CC (2 GiB) booting from SD, with this change on
v2026.01 (rk3328.c is identical in master):
- at the U-Boot prompt after a cold boot, CRU_GLB_CNT_TH reads
  0x3a98c064 (reset value 0x3a980064);
- with the Linux watchdog feeder stopped, the board reset and booted on
  its own 3 times out of 3; after a kernel panic with panic=0, 2 out of
  2; CRU_GLB_RST_ST read 0x4 after each;
- normal reboots are unchanged (CRU_GLB_RST_ST 0x1).
Before the change the board stayed dark after each of the three
watchdog resets we saw.

Signed-off-by: Chris Slothouber <chris@praqsys.net>
---
 arch/arm/mach-rockchip/rk3328/rk3328.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm/mach-rockchip/rk3328/rk3328.c b/arch/arm/mach-rockchip/rk3328/rk3328.c
index 12ad17d9e8b..af574aa762a 100644
--- a/arch/arm/mach-rockchip/rk3328/rk3328.c
+++ b/arch/arm/mach-rockchip/rk3328/rk3328.c
@@ -5,10 +5,13 @@
 
 #include <init.h>
 #include <asm/arch-rockchip/bootrom.h>
+#include <asm/arch-rockchip/cru_rk3328.h>
 #include <asm/arch-rockchip/hardware.h>
 #include <asm/arch-rockchip/grf_rk3328.h>
 #include <asm/arch-rockchip/uart.h>
 #include <asm/armv8/mmu.h>
+#include <asm/io.h>
+#include <linux/bitops.h>
 
 #define CRU_BASE		0xFF440000
 #define GRF_BASE		0xFF100000
@@ -63,10 +66,21 @@ struct mm_region *mem_map = rk3328_mem_map;
 int arch_cpu_init(void)
 {
 #ifdef CONFIG_XPL_BUILD
+	struct rk3328_cru *cru = (struct rk3328_cru *)CRU_BASE;
 	u32 reg;
 
 	/* We do some SoC one time setting here. */
 
+	/*
+	 * Make the watchdog and TSADC trigger a first global reset
+	 * (CRU_GLB_CNT_TH wdt_glb_srst_ctrl, tsadc_glb_srst_ctrl). The default,
+	 * a second global reset, leaves the GRF and the GPIOs as they were, so
+	 * e.g. the SD card's power switch and I/O settings keep the state the
+	 * OS gave them and the BootROM may fail to load from the card: the board
+	 * hangs instead of rebooting. PX30 and RK3399 do the same.
+	 */
+	setbits_le32(&cru->glb_cnt_th, BIT(15) | BIT(14));
+
 	/* Disable the ddr secure region setting to make it non-secure */
 	rk_setreg(FW_DDR_CON_REG, 0x200);
 
-- 
2.39.5

