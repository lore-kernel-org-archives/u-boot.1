Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9E5606A330
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QlJDiY46;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=KcTRS8L+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86651408AC;
	Mon,  7 Dec 2026 13:15:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bZWmDEeAfTKE; Mon,  7 Dec 2026 13:15:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D37F640910
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649356;
	b=dtn9O8V6rmAIVRXkWIlaeHOfRh86lthj/qw3wkc9c3v3zQ0R58s0ToSdoG9+IMBbR6KQ
	 bHLGSFg4/LLVltDCg8viBncjAZUz/WC5fT+iEJopfP3dLK4qxTuTBWTldGtpPiFCU1vO0
	 +/JnsOGmh1u6mhM8CgwQOAOMaj8IPLRH4tjQ7FQAfCC2T7VdfTeElk13u57mZPpXedxYW
	 T3OL5r1pCYit0q+Wzh2Erkki5GSjYGyUeYxkdED4/blU2tVaawdRQI/sicUCh/Io9AnWK
	 dmyyN1s1SlM8828iWVtl+fkygbqDaNoyVl9luuCUFsqGdMA+yIqnkwcwD80u1Q1E0IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CCsmfyEeppG2+a4SExCh0P+BIZoe2h73t2zImYy0gLg=;
	b=IDUn43eEdnfJ54G1dKwpYrLmuYsdTOzOvPyHJfqO2AO6Sq6ywRrk9PwGZJaYgSTZgELZ
	 tWxyETIcr7cLYI3+ZBZ316dkosDi835FMLIZBF+QzO8gFQ9JxjWLL1LnkYsrv009CdwM1
	 qhdu0J5dZOnGnMlUxhnd2UOtSMy83muKZcKlxowVCvbv0glBxstMFhy8pLEdkJq98IX+x
	 D2j4R472I4AJmTJA22Q3w3PeYSfYD1Q8Wg1nTkbzxnsq8VUvtWKBbUQHa+QFZIOvE7lck
	 eizSh6xFBayIcwkhnveJDD/Q/6xfeYYSjDs9aKSQesdryp6wLtArGZ70nbAld/NB3ZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=KcTRS8L+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649356;
	bh=CCsmfyEeppG2+a4SExCh0P+BIZoe2h73t2zImYy0gLg=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QlJDiY46m9ms+KKQ4F0xFF0P8OZtfHRiDZ/POL7MLjG4d5SuYXnS6ebEu+ZlycxGN
	 gNSJI4AEQ8Oyp8q2/jOc/E6KlPrenUaA6dWiUVZV7qHJ80s/uyohDC9DrJ8BoYxZl8
	 G0Jn5hxheZ7C32Q7rVijltKu4NlMoekijQap5Ddua1hhvA8vLpdXkO4c7Ws5CSkRd/
	 9Pn2edhJout0hjc7T5qGS4CHzAfNTVqzcymYS9LC944IxvVkHd8qWaLLYpFPpD7I+f
	 ph8c0CwxCRwO/3v1h75I7TswgJQTM88bPvmscgWY7+m+R1Ivh/gGffQHdZSX10tSDF
	 OX+R4kIJxjuFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D37F640910;
	Mon,  7 Dec 2026 13:15:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6F6395F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E51DD4069C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QRuZHaiVLX3R for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:16:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BFFC40692
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.154.123
X-Greylist: delayed 62 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 07 Dec 2026 10:16:39 UTC
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=KcTRS8L+
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.154.123;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=7944e803c=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.154.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3BFFC40692
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1796638599; x=1828174599;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=r9tkofO1ULVqt7IJJ4pzEeB6SYa8w4Cmy5JtUBGJZEQ=;
 b=KcTRS8L+orb5GghF2eQ1wr1woQqzTn5enzeix7/YhdcY2kTSMDZvVk5D
 Vr9CkJ/4KF109lgjTi0JKoYGxhi5APnP58DZQVu1yjuvyQbCCzwmrolri
 2b3IPNvR8m/SnxyfKeKbao+mUe+Ln1DigvutGEGekafPzJUh8J2E82B8x
 kFjDywoc5Mniur2LCulL1tdw+u4bSU+r6Z5zWa+wTf9sd2nW+FShpts3n
 9U1nJ+vTWxQxXrV0Bf+JD0/x9DFQg716TfRz3GsVKVXl4U+9IVnNPcQYy
 PNhvzIBEXlynevFpYB7ucETbG/GwdVT2ndLwo9csDc7FYHP8nI/e4W8Yo w==;
X-CSE-ConnectionGUID: 78RG0VgFSO23VkgWqwtsZQ==
X-CSE-MsgGUID: V8AskTY6SUSYX7gbcqhEPw==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; d="scan'208";a="234573187"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 07 Dec 2026 03:15:36 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 03:15:35 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 03:15:33 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Tim Ouyang" <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, Yao Zi
 <me@ziyao.cc>, <jamie.gibbons@microchip.com>
Subject: [PATCH 5/6] configs: microchip_mpfs_generic: remove RNG configs
Date: Mon, 7 Dec 2026 10:22:46 +0000
Message-ID: <20261207102247.66878-6-jamie.gibbons@microchip.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RNG is now enabled in the MPFS CPU kconfig. Remove redunant RNG related
configs.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 configs/microchip_mpfs_generic_defconfig | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/configs/microchip_mpfs_generic_defconfig b/configs/microchip_mpfs_generic_defconfig
index 0a91dee022d..b39a7e2d7b6 100644
--- a/configs/microchip_mpfs_generic_defconfig
+++ b/configs/microchip_mpfs_generic_defconfig
@@ -20,7 +20,6 @@ CONFIG_SYS_PBSIZE=282
 CONFIG_DISPLAY_CPUINFO=y
 CONFIG_DISPLAY_BOARDINFO=y
 CONFIG_SYS_PROMPT="RISC-V # "
-CONFIG_CMD_RNG=y
 CONFIG_OF_UPSTREAM=y
 CONFIG_OF_BOARD=y
 CONFIG_OF_LIST="microchip/mpfs-icicle-kit microchip/mpfs-sev-kit"
@@ -29,6 +28,4 @@ CONFIG_ENV_OVERWRITE_ETHADDR_ONCE=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_BOOTP_SEND_HOSTNAME=y
 CONFIG_DM_MTD=y
-CONFIG_DM_RNG=y
-CONFIG_RNG_MPFS=y
 CONFIG_SYSRESET=y
-- 
2.43.0

