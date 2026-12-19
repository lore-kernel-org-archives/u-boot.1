Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DDA606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MMTJOVc9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2+Hnp3g
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5BDF8235F;
	Sat, 19 Dec 2026 07:24:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p2alPSEno6um; Sat, 19 Dec 2026 07:24:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 517DF8236C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665085;
	b=qyLG8oDXwVga8Latoi3fNnSysRPBLfdaL+ME1fZyO5qINjQyu9WyyRExpnyeW2N+zWeS
	 XB+v31d474ktJBtBeXWrxTe4Zz+dAmRs2vso0xKLnY4DQi5sU36R3S/KoPSjHg77jD02J
	 aHfiRw/GmPF/fDDpGUATv7YJA9xLx9wKXtwYh8KS9PRKWuBzxnnTCBw4dFPUQwTSw9Ot+
	 sEmlMyyJvzvFL2NtO7/cVbBUAEqXITI+8MyPf7YOWrVv3eMVqMEcEKrnh6moeVuaT0NmC
	 1H21Gb+rkZ3UbCnfNdTZCt2MnO6kOKdbHhliVSd7d5MEl3BdhQUitNcwgXW4U5WQeuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665085;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=e59ajm3Qx9vRfYQsCHsmWWVRA/VSDy8k/BRnQPvVZIY=;
	b=bKuTXMskuEbKqomu5mL5xyoSRPDgh2rKQLbjJuQlhTDExCkGnSCWPZpbepm3lq7D8U0A
	 DqwYxL4yFSFAMGgLd/145pa/Efqhq/r5J7sryh5fbVIjf8DwM9o+74JiLDhgFTcOzkJUn
	 n+fy77BdzHGvyVwYlt6tDvbShof9z53Sk9LpqfyMf6WcljEdh05fApDgUoYMd2JHhxHl7
	 hNtcMS/cqhRWrsx8rRdzfLkJT8JSOdDCgw9AhaqPfCeiyY/BkxxUJjwLr3pMZCtGfDYm9
	 rU9t4OaOm+TFr+WjimYQCIW9eCIdDpwgHDb3g71aRRF+bwxFXX99bDoRke39Gvh7WxA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665085;
	bh=e59ajm3Qx9vRfYQsCHsmWWVRA/VSDy8k/BRnQPvVZIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MMTJOVc9PJTexAL+ygKYoG2RGPElkjHvlVRaOQtJJ7wTIn9rvcPQpu0ilMusQgjzf
	 YLhK7orFFREJSDkYDzElhxnERCf02ZWmdtFDghr5Lq7wxa8CXV1wbFNWgDD+2YjEoq
	 0OI1ChEnkbnai0n71pJ156Spbhb1Y/fmkCZFLDe0YGZsbpbx4znM4Umoe8Xd5n4g+d
	 Y1cLV+YyAcoK7mxwDGM1CZdvpRdDI8yTuorku7qTEP69TMMGsPHDI6Rwk2t3FETiys
	 Q1fwIbvzMXK8Psq6quKFfeSecDxFQrA1l2LqxeY3afnHD6mR5tXjKMo5nJWYDjtXWv
	 OeqeuL5BUiz7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 517DF8236C;
	Sat, 19 Dec 2026 07:24:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0306AF3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DD3B9400EF
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vZGaqfQGPOLI for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 02:47:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3508940070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::82f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::82f; helo=mail-qt1-x82f.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=e2+Hnp3g
Received: from mail-qt1-x82f.google.com (mail-qt1-x82f.google.com
 [IPv6:2607:f8b0:4864:20::82f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3508940070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:13 +0000 (UTC)
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-560211b9935so25962641cf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797648432; x=1798253232;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e59ajm3Qx9vRfYQsCHsmWWVRA/VSDy8k/BRnQPvVZIY=;
 b=e2+Hnp3g/z5R57wP+fDTt9ISF8Lki4hjLMMd6n7PRmYxFhkbf8mY5K1BpnaEsaveAs
 cQ4Mwv922dPYWwFTKCXVnEqcm73vJIZgidkydABP6RhAj8Qwz954g6d8PinbxT8fNfoz
 KAZMDnxtKEsNbikTYHjcnAmPbv/50hU32U0ywg12r2/ZusLhX3hA9QgO8esxcR+jXN5Z
 pazxoHWEUmkZg9xT0sY5HfnC+iZc76qP0J07jhVGXaFHD4iPUFWN421mKZuy7lc9adsN
 64EXq0F5p/lTUtHU0QHbW1LiBFvJvGW8Iz046pDdTEROB4vC4F+dvxmnlDpvHD+S80YT
 0tRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797648433; x=1798253233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e59ajm3Qx9vRfYQsCHsmWWVRA/VSDy8k/BRnQPvVZIY=;
 b=OnMKhBDrjwmfBHW4XDyIk28M4uszqzPJB5U4AFb/c+cMkFmPTyvX9Cr5/gxd/RW8hY
 V5OwKNWnl5HfC4xbE0/P59Y1EBFv8cDyZGVKgoSo5faMcl1xPudKZJgD74n4Z/QvisiU
 mn9Z6VLEStOAY2HEAmpqja8VvyPs51TZ9QH+nlwJ+JsVto7TGhAvsOCuujLEehtGiEZB
 uyUUgqLzgptdCxtSarkf60+jEY7+tGMghn/aY4lpM26pAL2HzEKvM6SgyKwORnGXiIYf
 cRzxpdOzaYxQDfgna+tnUfpxAkdZM7vrADWIbLcIB/91oa1GzbAkvm38x/HZDzSNRCTV
 B2Ug==
X-Forwarded-Encrypted: i=1;
 AL+hErGZsfeik5DR+9agmQhj7h1+nXG/nWEYhB+tDPZtMGdOrxn3jqmHP/xvygtG6WZZX3DknWlg6Oo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHo7HnVGNXKuMAgXnqms2Zb8eLeCZsLf5vB0suRiKZK/62rpaDf
 nIifljUZKs7BUYg8iFBscyOW4Q5F/tymygSp5u3PVaekrs26Uf7uKyQJ
X-Gm-Gg: AZFdTZfCsBUBeYbv+bCPpmUvtY5HG+pNk30lVFFRi+WGKP4a+NbJqrTF+oT5YZH2gKA
 G0VcHvIuch4C8hM55fGemW2XIVvW2n/k/PQUxyhn3cJ2BRkkIfcEW8vG4jw+fFEdYKquZoU9B3Y
 E4Eur40Eok0be2A36A/Vs4b4jdBRT/2B/31YLdyd7nImghuVERlIvCV1gkPD1uEH4OJm8s2ZXkE
 kEumnB2SgTrDgfDc5mM1cJR4zuMCqlZJuSet1GW857BBVUfsOmAdgStaJY3vVu6vzSUyUga2kvG
 UvY4O2YEUbCPjsMlvQb1yIn+ZComCOYxg0vh3++7YPWb0Q67UhdVRGIZ6o06PgiuSud+qwqLajA
 SnLlznJWERWH+B7fBWOSPsczGZN6+9DRkZwOrnGPN1rTkkRh9sKKWqGC8d2o5UlxpuI8LG5SXjX
 EcYml/V5+izcEfGx/0ehEhtVbio7LZJCy87v8R0qzCIGfIpDpRmOWEjoe9L+dzylSv1sGcr6jFt
 6WDH9POlZH1yCHiLQ3cVKIbUrqL21ClWUu9YyEslrmdSLOARwu9swuKdk3WfR5eMOPZdFdgQg22
 VY55ybw+OfnZf4M78Hz0v9eF1F+inWqezBk/lpa3yobuVV7JbvhA9YwxCanxjUdc/K3tNuBbcho
 7
X-Received: by 2002:a05:622a:509:b0:55d:385e:2827 with SMTP id
 d75a77b69052e-5606a648cc0mr9508881cf.71.1797648432645; 
 Fri, 18 Dec 2026 18:47:12 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:7657])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a66d768sm4365171cf.20.2026.12.18.18.47.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:47:12 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas Karlman <jonas@kwiboo.se>, u-boot@lists.u-boot-project.org
Subject: [PATCH 2/4] rockchip: px30: Set the OTP to non-secure mode
Date: Sat, 19 Dec 2026 02:46:44 +0000
Message-ID: <20261219024646.401591-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219024646.401591-1-pmazzini@gmail.com>
References: <20261219024646.401591-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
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

SGRF_SOC_CON2 bit 13 selects secure or non-secure mode for the OTP. On
a PX30S (RK3326S) booted in MaskROM USB mode the BootROM leaves it set,
and every read of the OTP array returns 0xff.

Clear the bit in SPL.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 arch/arm/mach-rockchip/px30/px30.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm/mach-rockchip/px30/px30.c b/arch/arm/mach-rockchip/px30/px30.c
index 7e004558c9d..f56bee6f045 100644
--- a/arch/arm/mach-rockchip/px30/px30.c
+++ b/arch/arm/mach-rockchip/px30/px30.c
@@ -58,6 +58,8 @@ struct mm_region *mem_map = px30_mem_map;
 #define VIDEO_PHY_BASE			0xff2e0000
 #define SERVICE_CORE_ADDR		0xff508000
 #define DDR_FW_BASE			0xff534000
+#define SGRF_BASE			0xff11c000
+#define SGRF_SOC_CON2			(SGRF_BASE + 0x8)
 
 #define FW_DDR_CON			0x40
 
@@ -281,6 +283,9 @@ int arch_cpu_init(void)
 	/* Set cpu qos priority */
 	writel(QOS_PRIORITY_LEVEL(1, 1), SERVICE_CORE_ADDR + QOS_PRIORITY);
 
+	/* Set the OTP to non-secure mode */
+	rk_clrreg(SGRF_SOC_CON2, BIT(13));
+
 #if !defined(CONFIG_DEBUG_UART_BOARD_INIT) || \
 	(CONFIG_DEBUG_UART_BASE != 0xff160000) || \
 	(CONFIG_DEBUG_UART_CHANNEL != 0)
-- 
2.53.1

