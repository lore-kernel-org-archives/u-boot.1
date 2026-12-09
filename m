Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD11606A330
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TIB00Ri/;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=OpJo+K2G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 28D5081E50;
	Wed,  9 Dec 2026 16:59:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zKiIFYYfpvGj; Wed,  9 Dec 2026 16:59:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 667ED812A9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835591;
	b=A8ENDKSLmh4GxbjsVJ+Qbw9+UvzUN/vAqZF3Ege2/O3qVSxMQrRa0RU+y19gyrOPuoid
	 YVWmEcJhJtx9gyqRJI2Js32g4ZnXGHeWemNm4HS3k610043EzNvrTmCOF30Ua+Xq4fW5/
	 jzWTpGbAfoyKejn/L1Eh3hvCR5ejMb1V+bqn8qLo0LgI8lJgnEt1jxb9/sjuF5vpLKecf
	 1omlkP8jLSV0MsBzpMsVwfpam/VybOLcK6rz8Y1CJhdCSziUPSbV3XGDQmXIVXf/vTEOR
	 3DvHdbHaWkrvjbkBRUH/a+jj8rqUqDI/CguTOBe2MabP42fvmpFSO25FMGMc8m1ZuSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835591;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zhEKR1Qyk1EXRT4mqev9DoXC0JmptMOM59CaV31DIBA=;
	b=Pbxd6vU+M/NohqROKoA/djB7tiPOXMh3Nv4AxA0fPlctAyG6e4pRhPkNSwQkbGU2243w
	 DEKWHm3UO+HeDTbkQkkH/UXFEHvL7ZVf0V6cKOXaSRFsQdG86NcKdLgUe1vj9/em1evOa
	 8eaR3B3233avwKVVmzVYgnj6F6xlmq5c99dSKNFD8VBv8PK1Mb6t63YjzkoYHuGLmEZ5G
	 txgEsLPLuAaiU8YrZfPZT8MhPHItd+o9AgaoAl44kcHmGm64vEQB7sQ0woIALSSErjg7g
	 8HQ97rbsVEi1AOV8KxaDBul9a4IZfpUWTF4N5ZtpKsatUic5i6J/+imvkkZNDmx4pzg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835591;
	bh=zhEKR1Qyk1EXRT4mqev9DoXC0JmptMOM59CaV31DIBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TIB00Ri/MeC7u8wB86zZNDc7Y63Te/xX2FRnJiuQG9oegUeJVajqhpppWdroKBgvi
	 p4vexSXh9t11a1/U+cOGWstx8uTDYoXSYaNkZbGyHu0x+qfeiVKiFd67Fz1kmC1KFf
	 h/bPY+BpfSThMURKmUkuwM/N64yHLbHhjaNz0E0YUsgGirUHqg+2LU2sePKICCp0bL
	 pODCkY2bGG2v2+EjpOVi1zHdTIFeK/zx8hDvUSsCJGNim6nZ/7xU8k/Fv2piRZu4Rg
	 iZr2ufuQuuG5UJnappHB6wBsR1GmlO/6Ebarb8ux9aHw2iRGjoBrmYRo5ma0dg13JQ
	 jI9VJvT8jGLyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 667ED812A9;
	Wed,  9 Dec 2026 16:59:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A28DD1C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9440E60A6A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hoMzQemzUn3i for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8EDBA608C7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:5550::8fac"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:5550::8fac; helo=smtp-8fac.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=OpJo+K2G
Received: from smtp-8fac.mail.infomaniak.ch (smtp-8fac.mail.infomaniak.ch
 [IPv6:2001:1600:19:5550::8fac])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8EDBA608C7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:36 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:4:17::246c])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2BG2bXZz652;
 Wed,  9 Dec 2026 17:59:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835574;
 bh=zhEKR1Qyk1EXRT4mqev9DoXC0JmptMOM59CaV31DIBA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=OpJo+K2GM99JfFVyqUYkRv+XNMIJzPD+V+M3lHL/692M+lmLglZuFtMirSywl/Y9D
 k/piuYzfC9yRMTULdJCAlN99d/V4iFxa8wAQJsvmUfmzsPNc4x/NUKauSRyl3RL9V6
 FaAR4Ns2WojoRyUURKgs09pEOvyez9t5JSGC0ud4S3f3ZAoilSIjVFHcQRxkwGYZmb
 lyo3CSlDb40mySF+dn/wGhbMc+bVdvivE6/s3Y9vUFWZG+ivyYMEAjmVsOG2vswYLs
 ioO8pmHSdxNPFlwk+Mx/AlkYalp0rS3IZ3nCB2JCXKd8sKW4C2gfLQr7IiRgOLaUgw
 VmFhkYvap4UiA==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2BD5T0MzgNH; Wed,  9 Dec 2026 17:59:32 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:09 +0100
Subject: [PATCH v2 13/13] binman: test: do not link OpenSSL engine with libssl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-binman-test-misc-v2-13-1063ff54c402@cherry.de>
References: <20261209-binman-test-misc-v2-0-1063ff54c402@cherry.de>
In-Reply-To: <20261209-binman-test-misc-v2-0-1063ff54c402@cherry.de>
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>, 
 Ivan Mikhaylov <fr0st61te@gmail.com>, 
 Paul HENRYS <paul.henrys_ext@softathome.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Konrad Vité <konrad.vite@cherry.de>

The engine does not use libssl, so do not link it.

Signed-off-by: Konrad Vité <konrad.vite@cherry.de>
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/test/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/binman/test/Makefile b/tools/binman/test/Makefile
index 783bb4f62cd0..705e2446f46a 100644
--- a/tools/binman/test/Makefile
+++ b/tools/binman/test/Makefile
@@ -90,7 +90,7 @@ elf_sections_tee: CFLAGS += $(LDS_EFL_SECTIONS_TEE)
 elf_sections_tee: elf_sections_tee.c
 
 dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c
-	$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<
+	$(CC) -fPIC -shared -lcrypto -o $@ $<
 
 clean:
 	rm -f $(TARGETS)

-- 
2.56.1

