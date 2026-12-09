Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC915606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=liGeNaNp;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=L98cNvGU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69F90812BA;
	Wed,  9 Dec 2026 16:59:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3UElZ0JAQI0s; Wed,  9 Dec 2026 16:59:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2995F81297
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835581;
	b=SjEgJ0UcOreaKJccEaEIKDDOfd//OTrU9DC5hv5eF2kK8ZPUwqtvJoqPmW+K3+mbqvTs
	 5njYlUV68C5+7R6ydkqDi8EFcK9S7UCK0WiCUx/6VpaXJSFAGo0axIHhXPcE4jPASMbqz
	 xW/jh6ehazYKqM2hYaR0JsKosA7VtY5x/YzXgkb7vGZ/eM0pu+LkD2ocLQ+Xm+87fhTRp
	 f5l5lYbJEfioHmEoseGkIWHPVB+GTyU4WlOK0gVntBNZ6C9mgrf4Fdm/v0TzuH3ZaRu3O
	 +7+Cxw1wHa+R3nk0ufHOjtWaUzSaSbXuG7rqNKefft9HRnHLeoWlF7Fu5NkxyObFeJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835581;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SqzcohhJK/ZI61smpq+bd8hry+wvCp7UaAxWPHKp5KQ=;
	b=IJtMmF0rsDlXJACSqhb9pmA46Sa3nru8IU9jRR2vUh6+tqAIN8A97KahgEQNqZnlfdRc
	 ysC7NC9yOQZ+mNDy6COLYUb9jhlK1nA+oxiKd3S32pbQ2nhq9w+umAA3+Ha70A/uGOHa6
	 M62s9aYQaSI09UIxmk5HSopSftqjq4n10EhGM7iW19Yo8il0z0Phiep0j9TBwg5s++ZIm
	 C0EAnzvb85HRCp/VuTElk0E+BCXaZKrujMD1dPx0lydiDPUEFOdyYv4me/S1yt6wy926/
	 CJcEPEPCrS4A8dIJlYejByPwVKfyipzWOGLFVRaZszli3F3bnk8FnBacaAQyK39F7mw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=L98cNvGU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835581;
	bh=SqzcohhJK/ZI61smpq+bd8hry+wvCp7UaAxWPHKp5KQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=liGeNaNpLLmsHOcTJ+MxDR9XR++oZV0/zxFJawgHpWVRt8EC4mMXDL3k/Rx6u2nQ9
	 4NjwdHcv9c4Q23QOrRUKy8tkkrpQ+IKJUwIblc94jXTLtbxGhgCD85VGByRXOno2ib
	 nlRkfcoveweOCZ3H4wrB+eNj5eDF8/wKTCh2vGuoB5uKTGk72tCHWB2N7n05a3Ft63
	 A4cFfknUJiYaic+NcJxrujZC5UiQBf7qW/loOWHxDILqftJTL9ud/SB2JHK717M+Qi
	 nwdRUwFVLsmW8GIvoUh8e5IbG0vL4n/qaM7iaXM1wV76LCvdSopMm8rIN8i3pr5UCu
	 1qAz2oEi9iyWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2995F81297;
	Wed,  9 Dec 2026 16:59:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C4AC2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 317A08122D
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NUIeA7Xq12S0 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF7A8811DD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:5550::8fac"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:5550::8fac; helo=smtp-8fac.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=L98cNvGU
Received: from smtp-8fac.mail.infomaniak.ch (smtp-8fac.mail.infomaniak.ch
 [IPv6:2001:1600:19:5550::8fac])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DF7A8811DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:30 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2B75LQLz37p;
 Wed,  9 Dec 2026 17:59:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835567;
 bh=SqzcohhJK/ZI61smpq+bd8hry+wvCp7UaAxWPHKp5KQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=L98cNvGU76KLU3GNsaKZELSHaGEhKVvAKtSCIhc9uDUA2Pz1CvTAScufBuz5josWr
 ww7ya/R5tGcUytE27aYFAkqWEZtML7H7taNIEUWWW/RoGl0K9MUtfxd08fAOkqGJw0
 8iABIorWRrFVyRepeZ8NJpCIpchMKHyrCm9q8lmt7w7333px+8YO1JfpGKXFAgfJvI
 pnj2X0hFINOys/k4caqZvRZfRa6JZoTjedLEKwxIlNAjlABcCTShwR5tQGq1cXUkTC
 gREYyrvzX0BV3okeu75jfLpKy6sp24dOY3RBDzVIQfyIM0b5Brig1Lig73az3UVH22
 cwYfsNUNoBPLw==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2B60q5yzgBr; Wed,  9 Dec 2026 17:59:26 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:04 +0100
Subject: [PATCH v2 08/13] binman: test: migrate FIT signature check to use
 _CheckSign
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-8-1063ff54c402@cherry.de>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

Be consistent across FIT signature check tests and reuse the same
logic to validate the FIT is properly signed by calling self._CheckSign.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 72fb4bed22ed..834275064743 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8533,11 +8533,11 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature)
             self.assertIsNotNone(signature.props.get('value'))
 
+        fit = tools.get_output_filename('fit.fit')
         some_dtb = tools.get_output_filename('source.dtb')
         tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', self._indir,
                   '-n', 'dev', '-r', 'conf', some_dtb)
-        tools.run('fit_check_sign', '-k', some_dtb,
-                  '-f', tools.get_output_filename('fit.fit'))
+        self._CheckSign(fit, some_dtb, 'dev', 'conf')
 
     def testFitSignEncryptEngine(self):
         """Test that FIT image binman is requested to sign with engine does not
@@ -8634,8 +8634,8 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature)
             self.assertIsNotNone(signature.props.get('value'))
 
-        tools.run('fit_check_sign', '-k', pubkey_dtb,
-                  '-f', tools.get_output_filename('fit.fit'))
+        fit = tools.get_output_filename('fit.fit')
+        self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
 
     def testFitSignPKCS11Object(self):
         """Test that image with FIT and signature nodes can be signed with a
@@ -8712,8 +8712,8 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature)
             self.assertIsNotNone(signature.props.get('value'))
 
-        tools.run('fit_check_sign', '-k', pubkey_dtb,
-                  '-f', tools.get_output_filename('fit.fit'))
+        fit = tools.get_output_filename('fit.fit')
+        self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
 
     def testFitSignKeyNotFound(self):
         """Test that missing keys raise an error"""

-- 
2.56.1

