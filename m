Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43C2606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AvKlukrz;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=PrCQ/Yam
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B18B40A7A;
	Wed,  9 Dec 2026 16:59:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SENX0dood4wr; Wed,  9 Dec 2026 16:59:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 94C254062C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835577;
	b=H9vd8ZnQ8gtyLxI7ZmSjX26Ud3a05b1oem1B6aDNKRXqCvrwmUgiYUGUni6DPO5yARbL
	 wcCnxOZaZ05zH0U2xvsI49hEnrhawjUk+uDDt+G0gNJO67vhAjDbBjVX7OfPAduDI1EdT
	 dPGUhmh6ptEkDV5d2o9kiQKkP3F1sloktk5OJt+Mr5XY4CnGXvAL2sLkx50IHnBSRuN5J
	 UkzOqj4nHVl0nOmEiEEpeg9Bmi/VQxOrfVHIjQ9hXRAgryBBVcrTfcsxf9W6L7pF6w6fs
	 ylO6YZe33jUZ+c+5KMFxgUrevowtIJvGEs2K/yaza2rbA8cZkhYw36+irKmDqpjdAbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PD6Uih6Z1KDZXNCK6fwWIH20MBUOsA5Peuw0cLFXaf4=;
	b=C7nCwSFIJLW8KwU5xB9tVaYFoH/o2l4JHm9AquzM1zkO286EpP0q8VnWjoPlMCKNDSP/
	 IZVub1KXP1eNlJCWFlB2++qS1/M+zD4BSa/iXICsm6QuTZjTUqd6FYXx4yBM7ip5UXSCN
	 xsXMDB2XgJVpfYRIpG5V7xNeFKyFrExJBYk16KgdEjcR9Sz0sQwXDv1ON5DH5X0HymTbM
	 uNQKIVGEGE4TtSynO6yE22qI+NEFvmWfcgVEb4NdOcjCgOyOG65yG5ZuBeDAJwmwDIOw1
	 AowCZeHgzZu+QfITyIjKEjcsz47znBd2vHUIrGKh9VW5TKnK6vA7/DefvFIlUArIgKw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835577;
	bh=PD6Uih6Z1KDZXNCK6fwWIH20MBUOsA5Peuw0cLFXaf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AvKlukrzRlocz7exapWz4LiufdtnelXNzkcq1vwRNiSt6PHMtMgDue9b5PtlENlIA
	 ix7yCcllc9s4bU9A5fYwgyf1U72CA+ujescn2dJvLjwnl9s2aMCQUZh9+L60T8Kkvh
	 i85McRnqCfFm4PkgujIyqSRpsYizy/TeUJIJB1GOHfu0dLQ76sQhdc/pSUIYg2PK/h
	 ggNXdbO/HVaXIFP8Q4fg3zYiBwVUUIe6F2VrF4ZJcND1yd0kzJXCMon0GPHHyOfoTM
	 najvCX6iXZ92smfoLxNVzMDr7G6h9zx7eSXhqcWTjx0h2hgem5rdg2gInQua1vEXfn
	 s5HZARsNrTHpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94C254062C;
	Wed,  9 Dec 2026 16:59:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C0B34DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0E200400B8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xutf3nVUMbga for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CEBED40048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:fff0::42af"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:fff0::42af; helo=smtp-42af.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=PrCQ/Yam
Received: from smtp-42af.mail.infomaniak.ch (smtp-42af.mail.infomaniak.ch
 [IPv6:2001:1600:19:fff0::42af])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CEBED40048
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:27 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2B50p7Jzy32;
 Wed,  9 Dec 2026 17:59:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835564;
 bh=PD6Uih6Z1KDZXNCK6fwWIH20MBUOsA5Peuw0cLFXaf4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=PrCQ/YamVqI7obbd2WpCvuUPEl2H5qReEarDOh5PO+Zid1mT6tRZSJdoT0QXtA/Su
 hC45FFFWJO7NUuvSVPHaOgwmNbuL6qikzdU674LX8nZgtCHTIwP3X7Y0yZ0lVzVcy8
 QOswU5Czs1Yxw+Qj35iQYfvhZnq7mUgMcqcutAPBVvr+alUckZh0izzdrpn/lMZjcO
 u5ZsgT44+3ZqG5yzGEIUBEu5sIv79nGiRyFEt6cQzHP+4EYfxlWVSGyw7jCwLxOlb3
 Jo8h56wOkOAGsYaNd3tMNKYig5n2tpMVCGhIf/dX9kEv3Hw0ovh3s7HC+9CD6NsuuT
 SI2kLYKxzSjTg==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2B35ZMMzfQV; Wed,  9 Dec 2026 17:59:23 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:02 +0100
Subject: [PATCH v2 06/13] binman: test: remove dead code for _CheckSign
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-6-1063ff54c402@cherry.de>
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

From: Quentin Schulz <quentin.schulz@cherry.de>

unittest.TestCase.fail() raises a failureException (actually an
AssertionError), so the return False will never be reached.

Remove dead code and simplify implementation by simply calling
_CheckSign. If it fails, then the test will magically fail and if it
doesn't, it means the test(s) passed and we don't need to do an
additional assert.

Fixes: 5b34efe86588 ("binman: add tests for sign option")
Reported-by: David Lechner <dlechner@baylibre.com>
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 8d6d455f7795..2d8bc30b64bb 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -772,8 +772,6 @@ class TestFunctional(unittest.TestCase):
             tools.run('fit_check_sign', '-k', key, '-f', fit)
         except:
             self.fail('Expected signed FIT container')
-            return False
-        return True
 
     def _CheckPreload(self, image, key, algo="sha256,rsa2048",
                       padding="pkcs-1.5"):
@@ -7023,19 +7021,15 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
 
     def testSignSimple(self):
         """Test that a FIT container can be signed in image"""
-        is_signed = False
         fit, fname, private_key, dtb = self._PrepareSignEnv()
 
         # do sign with private key
         control.SignEntries(fname, None, private_key, 'sha256,rsa4096',
                             ['fit'])
-        is_signed = self._CheckSign(fit, dtb)
-
-        self.assertEqual(is_signed, True)
+        self._CheckSign(fit, dtb)
 
     def testSignExactFIT(self):
         """Test that a FIT container can be signed and replaced in image"""
-        is_signed = False
         fit, fname, private_key, dtb = self._PrepareSignEnv()
 
         # Make sure we propagate the toolpath, since mkimage may not be on PATH
@@ -7047,13 +7041,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         # do sign with private key
         self._DoBinman(*args, 'sign', '-i', fname, '-k', private_key, '-a',
                        'sha256,rsa4096', '-f', fit, 'fit')
-        is_signed = self._CheckSign(fit, dtb)
-
-        self.assertEqual(is_signed, True)
+        self._CheckSign(fit, dtb)
 
     def testSignNonFit(self):
         """Test a non-FIT entry cannot be signed"""
-        is_signed = False
         fit, fname, private_key, _ = self._PrepareSignEnv(
             'security/sign_non_fit.dts')
 

-- 
2.56.1

