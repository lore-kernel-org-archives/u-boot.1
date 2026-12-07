Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C5D606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LkJL4y9b;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ViNMgrBi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC6F1606F5;
	Mon,  7 Dec 2026 13:15:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 59YEDy2JPXkm; Mon,  7 Dec 2026 13:15:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E3E960726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649354;
	b=lVxx1VK9JEyjUPJA+qkrmf479YkRPNa8MV112G2g9kf7Q4fOWXPQ7mqtDyNw+VobcK+Z
	 ZhKu0UfBJyxy+87/fQU1kJ5gZ6WdpdmEoh3/2A7gQvvLnDvR0l+b7H3DftOH1xHOURShG
	 S/iBQjAVbFUsms1ceIgFuzaWRAEGzWuu+JY0fnhcs9hXb5MlZppHOfmF/0oAcYieSmslJ
	 cImvGicC9jWbcRF9yiZYpDLsRpXoDAYWD5izJ1I+BxgMr9BFFXEzEnxItOXg3qPmJg4He
	 Krgp6cs7SDBt1clPR/hQ3b0HMvIDDBACEdnPgqgN3trTLi7CeEfJLUW11vdR+NilYRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=n3Zl1GOaiX+giXgc0rxZKV1ThfTWOLDp+NilfzSRzDg=;
	b=JRtxnsHSiTAIlA/jIe5CnZO7K0eHBmE6vbkTIqSIpp62kCjgzl82bXcbX8nYQLNAJWHn
	 9Um6kZglUz7Zkxi5HgLhMqz9iZujuzK9MPiNYX+ljRzK/nRLFGc8yCl2xS91Gp7MBHKET
	 uAK9A8pcKgVx4EEzPNXLagWOo7W3k7XL4PNpmqi9Psvee4W/v/u8h1TJaWpgqXlVYvvI9
	 fEivlcI9LniErPYnPMNCRMeOb1dqqf0fvWPbVhmuJivjyMPntVtKHNl3lg8Cr9ji9SbQu
	 aZHDoC2mWK9H4bH1Q2jCeLour9v6tII7tz1nSjfoVB0JDc1Nv3Pd6bvmBdpMfnFI/oQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649354;
	bh=n3Zl1GOaiX+giXgc0rxZKV1ThfTWOLDp+NilfzSRzDg=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LkJL4y9bJGdB/GD3IBSQRCENlzC6iLt9y4XGDSiHIu9M5Hk4QWw9TB/1rZ1QedYS6
	 MecpRd3Ru3Ff0moe/3VBkB2jBgE5U55S+J7BCoVWpG6eu62kfngDOtBOdBJOBSnN+I
	 WlwVOej4BVYpjeAUD5BNj2bGBwvAveddW6VwrNTDOLmdN6eJpwhZH+FoEwhYQstb+8
	 CaCBNIFiCQ5wu1YnIDD0S3eOtlrfRE0bztK5eNkd0Mc5047gm4KXdZATdxrxgdJEgE
	 J8xUO2l1UoaZof5tuS5bW9MnhX+zi+OtRz8LSlVoUbvESNG5iPSSIIK4xVxktyd/9l
	 tTWvoMebGbXrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E3E960726;
	Mon,  7 Dec 2026 13:15:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DEF5095F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D119B40692
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ybhiQOFfMsI for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:16:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1011F4068C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=7944e803c=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=ViNMgrBi
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1011F4068C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1796638595; x=1828174595;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=FJWmYxKrx9EL6bGmN3xc/wmREzBCxTzXxr3H2rsqA6s=;
 b=ViNMgrBiXsq4+l01Q4zHzb6MmzyEjjoF7Z4GUK69HMKrmDqi7ioxsVj4
 KTO+5tNz4IGTN03ucaP1tHH74+Rh2R/u1e9q8NlrixpY1Wm1srTRkdSY6
 MNp3kbqr/A9wFH1Ug+f6KyL0+c2bsVZoFZrJLZYkSF9jjZpWyFhqvGj6v
 7pzgEXcjKq5FcWqLQKPd7/UTg6uxd7GkeT7xyXYPm2K4m6CMBmyDnpzCU
 OEoHZYCdBXBHtt/ZJdJX6V2VZTY72XPCBBX4TL7Azl5arlLB51mbxjP4e
 HAo7p0Xi3zQxkeoLedkdfPWP1XFzWtcUG5P1LlRZ5pmy5bF1jt6U9vf8U g==;
X-CSE-ConnectionGUID: ss3iD3pKRrGPz8idUAA5ww==
X-CSE-MsgGUID: HA323N5LTre4ZH4FXgCwSw==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="78472484"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 03:15:33 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 03:15:33 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 03:15:31 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Tim Ouyang" <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, Yao Zi
 <me@ziyao.cc>, <jamie.gibbons@microchip.com>
Subject: [PATCH 4/6] riscv: cpu: mpfs: enable MPFS RNG support
Date: Mon, 7 Dec 2026 10:22:45 +0000
Message-ID: <20261207102247.66878-5-jamie.gibbons@microchip.com>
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

The hardware RNG is a SoC-level feature shared by MPFS devices, rather
than a board-specific option. Imply the MPFS RNG driver and driver-model
infrastructure from the common MPFS CPU Kconfig so that all MPFS
configurations enable support by default.

Keeping this in the CPU Kconfig avoids duplicating the settings across
individual MPFS defconfigs and ensures future MPFS boards inherit the
support automatically.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 arch/riscv/cpu/mpfs/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/riscv/cpu/mpfs/Kconfig b/arch/riscv/cpu/mpfs/Kconfig
index 8667ee6df64..2f1855019f3 100644
--- a/arch/riscv/cpu/mpfs/Kconfig
+++ b/arch/riscv/cpu/mpfs/Kconfig
@@ -33,3 +33,5 @@ config MICROCHIP_MPFS
 	imply MPFS_MBOX
 	imply MISC
 	imply MPFS_SYSCONTROLLER
+	imply DM_RNG
+	imply RNG_MPFS
-- 
2.43.0

