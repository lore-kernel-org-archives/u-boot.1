Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A940606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E9Yb+5hE;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=nc84JpIG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F160740F8A;
	Fri, 18 Dec 2026 16:29:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 38zXZajvLUuu; Fri, 18 Dec 2026 16:29:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B2AD40FA8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797611367;
	b=kc5+oz6TZ3rKCjEG28e8pwCGQn9SZGUWQvtaWsqxl6WSd/Diu7CznCcF0gGzZND4ZbXi
	 wWVYahPwQF6yYCZLvesyjxQsLzzOgWRtbUutNhc70NCWOGrkure6GcxChsVg6bsiabjhk
	 NriICOZB5LtsyP4rqifnCCw1w128Mhh5Ovp1qsJSrK9ZW7Ej2rFRJhrAdpIl0edobW6Hs
	 zsCoLgp9qHHN0vtNF0CFEqNjLj3dtw4KJCkwdQmEjf3QNJdED8JLmT0aTNJm2sV4MWBIS
	 MfU04+x4uA6OcrA5HmfTZAkQyhqQS1vvZB3Jby2A75SDPt6QhFlo8s1x/bwIi123vlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611367;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qjo+IVMK+AHaMS6/aMHjo3SP4uzw8E8/+HmCGdMkR+Q=;
	b=bZz8s5l6wjyk1DTm5E+iiryWf/HqWlHYcZJDw9qw4tVGwfg1f9ZGzMyWVq3+yjlAvhLo
	 fdW9IQsyHRr1jj53insc/sXeDeeYy5MyajPYKL3Vf8ZhNDvpT6Goo9CUTiOqw2rwkoANM
	 9e7dH9QgQIGna3kTuLbQSvahMcUeUgD/vl1AmQDWGDsLlt8u3U/siajy/pxLoE4FMgLvq
	 EiWBKwviPU9S/t3yIHro6/qUkvYh/SBU4hdLqijutfBrlBQUFJfHyd5IU3TnbBZ/X6usR
	 sxrCvRGOshBOOoz3j2ATnUOa3FvfILm8bKoFRwbbwoODVtlfiHLyW0o4snNVfAl8eLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797611367;
	bh=qjo+IVMK+AHaMS6/aMHjo3SP4uzw8E8/+HmCGdMkR+Q=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E9Yb+5hEQD7pE+3er01v8OvnPppULAZoOEiTSgPELqEMFjUCgk48WM+cPLo4cPgXI
	 /fTUKxEWklZXEf8UqvbHztY6YtgQ5OGETmYiXXdDj8Ll0MGr3GJUArQlrTAGON1mkU
	 snFteNH1wkOWyDCB0cm74YPu8kSUaC2yM3yywU2vSVP9/kMOjU+8zQ/KqlPryn5eOL
	 6LwVnvOahSBlvROssraL/23otA6DrJ61o1EquAkeJwkWr52/8aWcZkUssioBE9qeX6
	 bTN7hIGM5cUhD2ffXd1hc+puomN3XlH8Dvwa4erypaFGLyxkpG/cnDthClhywdaJR5
	 qgE/JkeyL60sQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B2AD40FA8;
	Fri, 18 Dec 2026 16:29:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 784A6763
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6A2AB402CB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h7lPfJIHsagN for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:45:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3E8B240128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=80542ee0a=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=nc84JpIG
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3E8B240128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1797608704; x=1829144704;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=st1AHA+kEmXbE18Kb8rOm2u86o+ojlIqnGQBRmjPnbI=;
 b=nc84JpIGNxvIw5liqUxl6cu6jF3TMEBzTJ7+ujhv0DhQJcnVEqJr5hSi
 N7LvmAUYLiW5eNKq1k/PccE43ChEnZa6ZKmGrXreV7Rxo4/w7zyoXUkF2
 W/pyS9r5u2MkBwF/w+Y3Qh9bkV2KtAX5cv4B/wIGRf48uT6xXhsz7L31h
 7iqSQ84GLI/Sa+6DFXqhZ7UESaRA3xpgj6PMUrRprYHj5dnvsWiryMqM8
 HVUqqgF+bJULCVAmqeozJkhdSlKNh0gnC2tP/4PEbIPpS8Kc+qBA+NiZL
 Hkh7p7pucfl+BX8V1b8TF2EnwvfRxgIQoqaVVkG7jV6yMJy0BTAs+/KYu g==;
X-CSE-ConnectionGUID: LtXkLud3Rqa1D8zQh1Q3nw==
X-CSE-MsgGUID: WyOzrMbQSVWeg9bMMkLYqg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; d="scan'208";a="68111336"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 18 Dec 2026 08:45:02 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 18 Dec 2026 08:45:01 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 18 Dec 2026 08:44:59 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Bin Meng" <bin.meng@processmission.com>, Nathan Whitehorn
 <nwhitehorn@pa.msu.edu>, <jamie.gibbons@microchip.com>
Subject: [PATCH 1/3] board: microchip: mpfs_generic: skip dtbo processing on
 Discovery Kit
Date: Fri, 18 Dec 2026 15:52:17 +0000
Message-ID: <20261218155220.1990086-2-jamie.gibbons@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218155220.1990086-1-jamie.gibbons@microchip.com>
References: <20261218155220.1990086-1-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:29:21 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

board_late_init() calls mpfs_syscontroller_process_dtbo() to apply any
device tree overlay provided by the FPGA design through the system
controller. The MPFS Discovery Kit does not provide one, so there is
nothing to process on that board.

Check the root compatible for "microchip,mpfs-disco-kit" and skip the
call when it matches. All other boards keep the existing behaviour.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 board/microchip/mpfs_generic/mpfs_generic.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/board/microchip/mpfs_generic/mpfs_generic.c b/board/microchip/mpfs_generic/mpfs_generic.c
index a009e6c822b..5e66d8e94fb 100644
--- a/board/microchip/mpfs_generic/mpfs_generic.c
+++ b/board/microchip/mpfs_generic/mpfs_generic.c
@@ -205,7 +205,9 @@ int board_late_init(void)
 	mac_addr_valid = true;
 
 out:
-	mpfs_syscontroller_process_dtbo(sys_serv_priv);
+	/* The MPFS Discovery Kit has no overlay to process, so skip it there */
+	if (fdt_node_check_compatible(blob, 0, "microchip,mpfs-disco-kit"))
+		mpfs_syscontroller_process_dtbo(sys_serv_priv);
 #endif
 
 	return 0;
-- 
2.43.0

