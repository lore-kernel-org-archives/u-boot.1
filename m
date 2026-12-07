Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC07F606A33F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N0bA2j8+;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=apN/wnNB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0DB2406BA;
	Mon,  7 Dec 2026 13:15:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C-OWa59s2uPs; Mon,  7 Dec 2026 13:15:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9493540975
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649358;
	b=aGB815HfNEaOvvVH1Ps9ecIXr5fmzQxhs9keyoknvAwqaIqYn3AFfgpkiti6UisvwfLE
	 gHfIorSDv32c3qNxx6Tw89fGbBdNxd+UiEyDdPIgfxEj1gnw0z/9OMduI17PSmssTgSNz
	 CxnoJkp/nANxzF5AZvnJLCB1ahmpKyk0nrpHQ2yqSxEFhEf7ZrRdi48uUKlhfDY2qEP/7
	 oWr2G1B1lPLDAnHP+6GBhO3xPfENFesMsaRtzjovWnPnA9PLxcjw57SDtwbyMzB+qMCfV
	 pFRXYiEfydePtVN6CNI0N6aruLP192MqLBGe0RWrQZbmHb7TUve59aQ+fv/liurp3+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lFn+OVeUKX9tHUCv6db8nBx8eBSPYNjchYUPz5IRXUc=;
	b=fQCDgCkQLCx1bd87yilkkMbaFpFII2PA6+wU/FPSBNbq1qfsTUy4j0m6f8ZdtJTnchN8
	 dj5A/xVO8WJd8sAA/Fi/2WpjmewrjORH6a6wyGk/Dux1Svc0malvuTzDowtFx+NGtjAdh
	 jsjlLFqr5AeednQeanH7vcfZx0nCbRWX6wg2/X6XGiisxhFLwhkUJ2YT0y8DFsJU09dyt
	 OXXt7/HS0SHTiQMxNjsILZf8y7kzcP/gneSTCZiwDBXrfxM5ghc4bY8TEUic5yCJJcB1N
	 ZQaMM4pZPTIAoZyUZTrqsFfCVDu52fKnJ/Ctpv/MshdFyfsWZqaOjmlcLfDud7zIL6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="apN/wnNB";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649358;
	bh=lFn+OVeUKX9tHUCv6db8nBx8eBSPYNjchYUPz5IRXUc=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N0bA2j8+mqumRXtzZy5RCLUOomjwOglPXTtdS4Ep3MkQxQ/vYHTZJC2+IBS95QiAf
	 AJ0K7DlKjDeWuJz68m0arla9YEbc4sh54ulFahjd0s5dOVSKkTuS/bpXGwENEtSExo
	 cpdjBAJPS1EQ1I/XgYRnD8JZ8zVyymvCfLCIZW22ijBTTX5NYII2Ud/PrHHI1KQPH2
	 yN0OIS5LwUpmZHsz0p2QyDQhXsOCK0eRuDpgO+5IkaExMKajSr6I5/aYfDvBsndEzR
	 wwZEuK89Vf1Ax5GBFgEiEE51KUYn2n70zz1vHRylePCgagGfpc8/dxr8nQ1zP6qfvo
	 cyBuqGCrgLFlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9493540975;
	Mon,  7 Dec 2026 13:15:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D0BE425C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B7564406A2
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rDQTQ1sqnv8L for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:16:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D93A4068C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=7944e803c=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=apN/wnNB
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1D93A4068C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1796638601; x=1828174601;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PPfkCBQyb9Sbth7sYrQakpaqp/crbY0yCrjDDUdBIKc=;
 b=apN/wnNB4ZNJ64INu3gPRpO6+mLrByQhXLQMpJAjz3tvot4lkSltXobj
 vNcbuhahnCT+3927c7ZBjTbiVbWMjzsILbPrkLpYVvblVPxRI/0RoeVKC
 HtIzfnmP7fhuAQpz9L2QKraG/VthTxInTn75LPW/ciXXHlP6w2+1TpfhO
 G6Z/zf1/B9obuxc9qfH/ptr26sYS8id5tLCAAJzSgo2S6+8fuywZreh9H
 HKc/A5c0p3W5hVcs22cYB9ozTImACYNq0NLxMbdcR+Ky8XHo4KrbrMAr9
 wV32DlKHAe+E+xpAgKvQM3MMDbbuwLUix8/2l43XomQIi43/DXFMSfHia w==;
X-CSE-ConnectionGUID: udQSJxE9SP6odwz5HsTAhQ==
X-CSE-MsgGUID: +WuGH7bnSjqwBIe0ZHRqGQ==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="67552992"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 03:15:37 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 03:15:37 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 03:15:35 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Tim Ouyang" <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, Yao Zi
 <me@ziyao.cc>, <jamie.gibbons@microchip.com>
Subject: [PATCH 6/6] configs: microchip_mpfs_generic: enable MMC I/O voltage
 switching and UHS support
Date: Mon, 7 Dec 2026 10:22:47 +0000
Message-ID: <20261207102247.66878-7-jamie.gibbons@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207102247.66878-1-jamie.gibbons@microchip.com>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable CONFIG_MMC_IO_VOLTAGE and CONFIG_MMC_UHS_SUPPORT in
microchip_mpfs_generic_defconfig to support SD card UHS modes on the
PolarFire SoC Icicle Kit.

Without these options, some SD cards fail during boot initialization due
to missing voltage switching support. Enabling both options fixes SD
card boot issues observed on the Icicle Kit.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 configs/microchip_mpfs_generic_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/microchip_mpfs_generic_defconfig b/configs/microchip_mpfs_generic_defconfig
index b39a7e2d7b6..6f95595462f 100644
--- a/configs/microchip_mpfs_generic_defconfig
+++ b/configs/microchip_mpfs_generic_defconfig
@@ -27,5 +27,7 @@ CONFIG_MULTI_DTB_FIT=y
 CONFIG_ENV_OVERWRITE_ETHADDR_ONCE=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_BOOTP_SEND_HOSTNAME=y
+CONFIG_MMC_IO_VOLTAGE=y
+CONFIG_MMC_UHS_SUPPORT=y
 CONFIG_DM_MTD=y
 CONFIG_SYSRESET=y
-- 
2.43.0

