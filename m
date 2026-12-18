Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A93D606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SW+YRFd/;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Uv3OZg6j
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB48C60FE0;
	Fri, 18 Dec 2026 16:29:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 45_689kbPdTm; Fri, 18 Dec 2026 16:29:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB882606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797611365;
	b=X43hFVluahuuP3vlINBtsMdWYL+OVfEuMlce9LP2MCnF3vP/+SanuzsxL2G7m8LQHgyH
	 G3Kx6QWHGlB34vaOQvqhTBpxSRuu/gkOrm5FIrtHV8rzKLOXpokA671vivcIrGonH0F/l
	 6v6gBDZzTKcyk6kdR5P4osDWZoAR1163JxjlJPOdIekWwtARPce4zvOowicqsE4vFoEAx
	 IzRvQqT+D21NPjAGpObjREsKmZMnkLrgbuk+VjrlBwt9J1ZsjW1EVVTep3sVxgri2lG9C
	 BnNPGGEQQyGsuxCjVaOV7tyXJsLzs5vLHSaKWWlSws68mqkYXI3uVsRdT9A1wHHGXGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611365;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eQjZXXYMcr0XQxucIkX13Bw2/B3Qji4ho9Vo+SyyNAo=;
	b=PCj7jW2NMvzdEazSYDCP2mTkYJO4Fp3VJt5irzGcgfoFUaVdS2GsI4PfAbvpooUmvGWF
	 HXgKGnctypfTSGMGTd0xJu1Ynia+8WlcOSib+OeC+cfymdT9byL63up21csl1t5zSPu78
	 ++UlcHPFXRLYVzIpTJj9AkMIB5vi20ip+X4klkHpSgsS21VWZE+xcy00SmKv4MagCimEL
	 1XDFjD3Sb94LSXS9D1STjYgqKdr64l8R+SHD2Nf28UEm7XC+SkhGTnxtLdQmtpodwPNtV
	 0dUqmeGz7PL6krv4oVYQ9ZGxOhG/KlS94+WB8WF/jwiFajz6P1ZBkGQynuWuBEuPY2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797611365;
	bh=eQjZXXYMcr0XQxucIkX13Bw2/B3Qji4ho9Vo+SyyNAo=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SW+YRFd/KVCFcWOyeo7sfJ0eCnIEG9cXXZm6Ncw0snibQJyKCkavZ2WekItDCLDHc
	 u4cGszdd7e3GBGoKv6SFxj3zcfJPw9jhrcOXk9hQQJl6U5lDVeYf1Bzn1RhdtbfwR9
	 LHtPI5WRoDwg0REzMOjJaRm7e2KZSQt9RCtaYpvjv/Xlj0iNFkZJGeL7rDidMnL5Pl
	 VDfZeFxrGpPyAk19pNwaEjqSUpzAgFEWteAKgvpbzd01AC+yyASZw02zNynPa/iSvy
	 QynzV5yZO0wV+YlOZcOyEUwkXW6KMmfmV66MbvOFTxgVnt8lF518FxREBhSyQl2Lv9
	 voS79gWWd5E9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB882606F1;
	Fri, 18 Dec 2026 16:29:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D35925C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5319D40BE1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4PLS5BpfKjgu for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:45:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 89D1F40BC9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.154.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.154.123;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=80542ee0a=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=Uv3OZg6j
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.154.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 89D1F40BC9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1797608704; x=1829144704;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=SjPMIRgVIQdZW573Bm8pUgPC+wPobjN/hRCb3+58Ums=;
 b=Uv3OZg6jT1rbugCXrr185EGxVfa2KrOPIexrqeEbdYU11o7KU7h03yxJ
 kCh5OivGzNPvBiNzL9nUOMFkcLG8gxOvKbrqjH0wNVeebiiPwf3NpuhoR
 bowsJBs6KbI/6vE7LaMTmCbefPq3TC0NuzB6oD/Zk4fLor7h+oJxKUFxO
 18su5VK5PPp6iPFWYhTiRuiNPS3Rwql0a9PEGj3umhyESHWX5Qh2vRgOw
 lrdEP/PL4/U62JyIeVOZcdV82U5uCh7TK6x4COUTVWTa7H4lPuWkQJEGm
 tEMrWXx25FPecz9MpgIiAJuThRxtlPhkcMNSfYI0Z8BJP26GljoOkp83f A==;
X-CSE-ConnectionGUID: rKvXAAtkSgWeN14T3tVyTg==
X-CSE-MsgGUID: QTugDJ57RDSL2ydP9b9qxA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; d="scan'208";a="68311464"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:45:03 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 18 Dec 2026 08:45:02 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 18 Dec 2026 08:45:01 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Bin Meng" <bin.meng@processmission.com>, Nathan Whitehorn
 <nwhitehorn@pa.msu.edu>, <jamie.gibbons@microchip.com>
Subject: [PATCH 2/3] configs: microchip_mpfs_generic: add MPFS Discovery Kit
 devicetree
Date: Fri, 18 Dec 2026 15:52:18 +0000
Message-ID: <20261218155220.1990086-3-jamie.gibbons@microchip.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The generic MPFS defconfig builds a multi-DTB FIT from CONFIG_OF_LIST
and selects the matching devicetree at boot using the compatible
provided by the HSS. Add the MPFS Discovery Kit devicetree to support
this board. The microchip/mpfs-disco-kit.dts, is already provided
by the upstream devicetree sources.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 configs/microchip_mpfs_generic_defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configs/microchip_mpfs_generic_defconfig b/configs/microchip_mpfs_generic_defconfig
index 6f95595462f..3400a819662 100644
--- a/configs/microchip_mpfs_generic_defconfig
+++ b/configs/microchip_mpfs_generic_defconfig
@@ -22,7 +22,7 @@ CONFIG_DISPLAY_BOARDINFO=y
 CONFIG_SYS_PROMPT="RISC-V # "
 CONFIG_OF_UPSTREAM=y
 CONFIG_OF_BOARD=y
-CONFIG_OF_LIST="microchip/mpfs-icicle-kit microchip/mpfs-sev-kit"
+CONFIG_OF_LIST="microchip/mpfs-disco-kit microchip/mpfs-icicle-kit microchip/mpfs-sev-kit"
 CONFIG_MULTI_DTB_FIT=y
 CONFIG_ENV_OVERWRITE_ETHADDR_ONCE=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
-- 
2.43.0

