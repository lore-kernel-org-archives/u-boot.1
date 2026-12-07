Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A5B606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A7gRuVyA;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=RRapaE2H
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D20F26072F;
	Mon,  7 Dec 2026 13:15:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CpwZsmEeuhtJ; Mon,  7 Dec 2026 13:15:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2100E606E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649348;
	b=XilKyd/WSPqyZXaMe0qbjeJNcFZ2RbpXVl2s0636s3OUctLWpOlqBtvfW2nYTAl/O+WM
	 RohCsIFjwi8II6AAPGSsD6WQgAi/HEhXanv0+1QXMQXqDm7ImXp5U1fg7uC4FSH4M2RpI
	 bAXRQRExcfIZlnwKrU5Lc66tuvqb/OoLD2QUiL69nMNlAAirrIiMC0AnPtqQZ48bTVh2g
	 Yv6dO2rWk950UVU3GDcSEeZaboJBr3aSff1GuijyjxtAWdiMaU7+I77LZbJTLICZAfVd1
	 iFErg30XgokgNcIHUH/ekfM1exI/DG3uU7/8sJjRuc0gTOUCt/beWz1BRnWtluDvjJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HDW61y9puoo0j5hrRULI0Ls34NWaLqmMIZkq8AJaBCQ=;
	b=ML/kQppwHojmM6VALHANBMgh0QQNIDAoFK5WpW9WBZiWuSnHaInVh2qr3UFCPTCtPBRy
	 D5UWrnsVcS9284l6U5aU88RZW6tQbcGUZ7gHGY2B//olYVHhUWT0dx08yk1QZbgKu+zbI
	 uIz17J0u22aPQF1c++9r3VlmoT9EWmkCDHXooPWahszP4spYCqncAhlpXlSGwOxA7/sXv
	 bLdP1voXiZj27hpi3Xv+Nnqsmm66Z2P/chZ2O5itIGIcClohA3RUJWdcww6JMKWr6jJjN
	 J2IFoc1shDAF40e+DPPNZ4WqO+IdLF0scIbWT9W+vaLXsHz6Yj812NqHZHieuAnTqGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649348;
	bh=HDW61y9puoo0j5hrRULI0Ls34NWaLqmMIZkq8AJaBCQ=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A7gRuVyAMpHgFH5xMu81xkL5n6YrKUddOU5XmBvjWq+i0pfEo7494c6PLqzyWiJZo
	 cDxCy7RtWSts8uVo6UsIMuh3JmcUBDyOD2SbtqaYiMHmqUTa5whEmdife3UQOMB4sS
	 jM1UF7ZecOCmLMcBzcQijcwOrAdAugOt9tSBk61hYD+PgiPbbeKAP3yB/ctLHiy+2F
	 gC0wr97bxHxyqhTw5IKPSu8idCi3TZjGRA1lnVaQMG/AerxUu+dUZrboIoIlHOxPjU
	 LRDprxkXCeqbw/h/mnlTUurOE0ADTGpfBOhkdhE7tgsMWjiMszGEd1LIlsJXc3x0Ta
	 CIsmXIqm43o5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2100E606E0;
	Mon,  7 Dec 2026 13:15:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AA750372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C66B4068C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iBX0MhXYTdgt for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:16:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 92EDC40692
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=7944e803c=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=RRapaE2H
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 92EDC40692
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1796638592; x=1828174592;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=g83SxfCnGk2oNGb9MPnle8bs2plsNEIajvh8tq8/VtQ=;
 b=RRapaE2H3K+SLxDcG1wl0fIQo85Pw8mI6qDV6ddLRBxsYQK8MnXvKUKS
 Ra9DKVT5+BEzIxcpTyiXyIWND3hJwcjmTS8gDdY2cn2wdw1GPkbNFNazf
 Pk9E8pPZe4+jCCYVMztZoqBOAy8Xermra5Fpav6iU8adY/z0a/7xndptp
 /UDkHGM1aEKbJ83AzJCodk+2dIoY1eIhJ/WBmOESwsbuia3JjXFXTazQB
 r52sK6ETI1pYipRPMaprXKjHcYvNlOAkTXB2FP43XoW4FRl7AVcaU2LAh
 rlfDX2hAwLeTvnJZy6uynq+q3yqv/2X92t/52QqaQwRPQjgIKhECyh0ei Q==;
X-CSE-ConnectionGUID: x3E+cFieTgebzR3Ez5851g==
X-CSE-MsgGUID: frt9fKKZQkSW5r4atZ3kLA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="78472481"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 07 Dec 2026 03:15:28 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 03:15:27 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 03:15:26 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Tim Ouyang" <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, Yao Zi
 <me@ziyao.cc>, <jamie.gibbons@microchip.com>
Subject: [PATCH 1/6] configs: remove SYS_MEM_TOP_HIDE address
Date: Mon, 7 Dec 2026 10:22:42 +0000
Message-ID: <20261207102247.66878-2-jamie.gibbons@microchip.com>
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

Updated device tree is taking care of this exclusion. Remove exclusion
of this memory from the top of RAM from the defconfig.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 configs/microchip_mpfs_generic_defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/configs/microchip_mpfs_generic_defconfig b/configs/microchip_mpfs_generic_defconfig
index e3d794f08b9..0a91dee022d 100644
--- a/configs/microchip_mpfs_generic_defconfig
+++ b/configs/microchip_mpfs_generic_defconfig
@@ -7,7 +7,6 @@ CONFIG_ENV_SIZE=0x2000
 CONFIG_DEFAULT_DEVICE_TREE="microchip/mpfs-icicle-kit"
 CONFIG_OF_LIBFDT_OVERLAY=y
 CONFIG_SYS_LOAD_ADDR=0x80200000
-CONFIG_SYS_MEM_TOP_HIDE=0x400000
 # CONFIG_DEBUG_UART is not set
 CONFIG_TARGET_MICROCHIP_GENERIC=y
 CONFIG_ARCH_RV64I=y
-- 
2.43.0

