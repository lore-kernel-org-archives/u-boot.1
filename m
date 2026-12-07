Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B28E606A31C
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 21:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qRoN+ye3;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GUpVPnEi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C65980E4E;
	Mon,  7 Dec 2026 21:40:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CKoXEfFATvSF; Mon,  7 Dec 2026 21:40:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 68E6980E4B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796679644;
	b=L93t95aN/8dyjneoy/m/5fEXWwjR/lEeQ0EEKxZoO9iYDqbCtb7uYo+U08YnFXlDLLaP
	 16LEdTK9o1tn1aegHXx0M5l+LyjqE542gKOE+mMOdfMb7fpAE0ue34qvYxjIBmwHKhuAc
	 FkKNEv6qRdmyRLvGC/87TZ7XZ3Sqs09kwB8wir3h9J0Y5esQTEWAmGy7L/E9z0xRD7KbC
	 tViExC5cKnXn8oaaIKRwGYkvRyQebpHwmHzMSHugszlZGRBTmoSTAVqgm7UXiAtAi9JBA
	 hsdu22nC4dXGBPZn/5+2qE+mFKmDkHNoRMhC5meGLvl89ZyomMoz5DdhfEwI7dRcItw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796679644;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+E1AaME0i58XI97MfKIXm/j6j+WeHGSFUjFCm4mdZHo=;
	b=OjBMTXa4dVmsqO0URXHP434/PUplKsGFG6Kppexau1aczbthO0WaYSzfY+cAcS0Kn+E8
	 BPDV9J3jZau1DdlCsPPxWdoEb8zHyVty2qegr6WiN/sj8brs+Ag7lpgGvWHbXJ8lx7McO
	 GY6tgSqrKNUZ9ACvCL/Ve/m88DlG8yE6C5fQ1A8RUCewI7SMuulBxGAPPPHBTufvvipZ5
	 dKjDbNilwTI2EnCnXFsWEXJb0DgIjGkKwb80CWKAprH87bJ7eYchdggXU0T0r1DTNku88
	 eXTUd1VszvbiPdy45zjs0tR0nPSgBLrW1Fx9akFEqwEpbtTAI0oC2ltdSBRiH+xLOog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GUpVPnEi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796679644;
	bh=+E1AaME0i58XI97MfKIXm/j6j+WeHGSFUjFCm4mdZHo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qRoN+ye3qOjZl0PzvWbvJt5ASSewc9rsyC9jj780Dl/cBG0u2O+I3aYXU+st+eYUU
	 QD+QqIvaBneQAUr1KdQ6Po9adyHG3u4pkDM4JHQj/Oo+E3yvNcjW7hwcNUluGUnuol
	 nto12Ic9a2vESibexrPdHtznXeke/yJaU9sqlJnLgaMp/bGYZorSfd2XQL5wwYeRFu
	 O/NzIwnHiTAQEY7sI+11LXHJDwcK1D9g0Ey+uly+SxBm9bDx60FlVJWbLtXxR0agtz
	 dswYFPn8d4lE6hkIPI3/wVF+iLy0YTazidPXW7N9iPRtvFbldixbWwFFziK3DiMNCt
	 FBiyQ0Ga0dCOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68E6980E4B;
	Mon,  7 Dec 2026 21:40:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D4B51BF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 21:40:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EAA5780E47
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 21:40:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gp3FlirkPKVQ for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 21:40:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A2DFE80E46
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.120
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.120;
 helo=smtp-relay-canonical-0.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=GUpVPnEi
Received: from smtp-relay-canonical-0.canonical.com
 (smtp-relay-canonical-0.canonical.com [185.125.188.120])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A2DFE80E46
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 21:40:40 +0000 (UTC)
Received: from LT03.fritz.box (ip-084-119-040-110.um24.pools.vodafone-ip.de
 [84.119.40.110])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 811FF42739; 
 Mon,  7 Dec 2026 21:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796679638;
 bh=+E1AaME0i58XI97MfKIXm/j6j+WeHGSFUjFCm4mdZHo=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=GUpVPnEiu7nzhGO2NxguCQtnCUH/+A9KPluBF5g3iqL442nRLgATRldGGvfqBzogL
 5LWPFZCL8xluUmmEAZ+xFVzXWqYe2dA7xHudDc4QZTx+cj0V8YLkrdAeXNqJIzjsdY
 n2jjeWHYDFWrRY6cOXZubK3j1Mvuuf5LH80LISXKUHlHTx95ORcGic2otBzhyjDHo5
 PeqvyN3Qoxsy6VgqlRikBN6jHP7nlcNfy6tRn52pXZhNwUtx+v5YvuKER2NQIX/ay6
 dcnqQDqDp/jv/ATK4ghK5V5GlaiR6qj6unnjMjecC5zQTQj5qjanvbFDX7cXzSGrtx
 anaoFBeZUq0pMm8q2TMuqfzaVlLoiHOQUOMpvU38rZWEmzjTpB9NMq1wiHXZDVcDYH
 +FidZlLPeuyBHwIKf0jMsg4Rc/jVUX5VMJ3rbX5JSqrnSTa3yhzaWQcrNFXqHLssXq
 r+tyfEZLWCNzNQn61bzqShhhjhCUSxPBqtMDInbAIRXoMKZHN+j3jFRux45/oT7gOJ
 m/cMBjnAHYXlExvSy78AjkdDbQtPjpmipLDd/rzpAE7MbUOWIroCA+tEtQlJb1voDd
 Vocv8E7yhD5NNIPJ4fIjCFaZvW51LEDEE6G+JhPA7LHlg/PbhUj3FulK70cU97hvrJ
 nnOUrxyC70H0BnBQaDL/VTu4=
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] riscv: remove IMAGE_SCN_ALIGN_1BYTES flag from EFI
 binaries
Date: Mon,  7 Dec 2026 22:40:34 +0100
Message-ID: <20261207214034.36839-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

IMAGE_SCN_ALIGN_1BYTES should only be used for object files according to
the PE-COFF specification and not in executables.

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 arch/riscv/lib/crt0_riscv_efi.S | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/lib/crt0_riscv_efi.S b/arch/riscv/lib/crt0_riscv_efi.S
index f170e4b26d6..9338f9716fe 100644
--- a/arch/riscv/lib/crt0_riscv_efi.S
+++ b/arch/riscv/lib/crt0_riscv_efi.S
@@ -141,8 +141,10 @@ section_table:
 	.long	0			/* PointerToLineNumbers */
 	.short	0			/* NumberOfRelocations */
 	.short	0			/* NumberOfLineNumbers */
-	.long	0x42100040		/* Characteristics (section flags) */
-
+	/* Characteristics (section flags) */
+	.long	(IMAGE_SCN_MEM_READ | \
+		 IMAGE_SCN_MEM_DISCARDABLE | \
+		 IMAGE_SCN_CNT_INITIALIZED_DATA)
 
 	.ascii	".text"
 	.byte	0
-- 
2.53.0

