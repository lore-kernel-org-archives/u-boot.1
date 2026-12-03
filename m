Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E3F606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NGZCnqmn;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=eTzXi41m
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 55B6740D11;
	Thu,  3 Dec 2026 14:04:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xDZylYEtLqXu; Thu,  3 Dec 2026 14:04:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BD66B40D1E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306672;
	b=a9RIbrF+MOFS6WrtowGul832fNovQYorZee3knARgY+JfdlRQ+pC5sTx6IJNnBX/UMjP
	 sWbH28P+sfyd9V9+0GiecquG8IrjmF/lvtBT0rNIQHIUGwrdOVXUnHYORtPXQBNrZpFk0
	 OuktgqusdLJR5QDCXDiDE9zrwIz3fWzKb5ATK8Khkr+YjYMx+WNLP70sLcGYGZe3ipMYL
	 CZYPcto2Twvvu0OoNIiowbS6LI69se4tvwGiyd1blboYDixWZXabfHNRNYF4XepGwy3Gg
	 ALIY4T+pDdTWmWuzEOuvM+Y+QKW3buN1LcBhcXJ39wku7KcZEWENaqwLhlYYV2E+Ngg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306672;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Infomaniak-Routing:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=s+BeURttCQWqRpJd17sDqeNNqzSj1WA8G7sypyx6dPE=;
	b=ZOw5SlGqU80BRKqEyRtiyN8NGEfSPSTKVgQdug4dHSRAm+6q6TjRD3QjRUVyWkJ/x7M3
	 WuVLEPbbcuOlXwDIf2ukXTYLlHmQPlu4tWKxEtqAYw/Ps88eNBE+X8xenL62U7/Fww0Yd
	 rE1OC84IdcF/qonWEtLbiLFg7DolZqHBmnszFmZd8tLgD5UHUQz9om9KTyOQ2e3gc/Hto
	 54M/hsAsCCjSV6KySp8ZjcjkeB9vdrvtFpDUZ/+Nzj9iu0Eo3mNfUF30BUMW22ZaDj/1m
	 PmGfbrVj1/2bJSR7ZNAxygyT/EpLmKbxvXsrHS2A6LGXqJb9sAcUGrlwdBZN1IgpnGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=eTzXi41m;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306672;
	bh=s+BeURttCQWqRpJd17sDqeNNqzSj1WA8G7sypyx6dPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NGZCnqmngHDu4ir+HAnBAM2O8nBhUC/7UrRDvsCYwNZUqwfAVfwrr0QPmKRtk6w1Y
	 JRm5XYKWHuA6dZWQiLEfm3ot3uM0uylWqh8/u+jXIM/1ruX89vsPfyB94nL2P4kXAd
	 dWzjBzH1YpV3EE/AS3RzWjy39jTVaN0widJ3MLf/GL6ZjZSAiywLGanquQ17svqhSF
	 0xFpLh1h89Rr+fNmeAjGOp6UFoU9fSuWR3g7sdPwyABpFXd+gG7Vr1ZSA1Q932LPkF
	 ukMPWJMnoc7eR48n9FZvOjbvc/e324DCnrYwY6ytAVAzS2JuZC/6CMD4FzOllAHdOZ
	 xKRY0m9dx5NDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD66B40D1E;
	Thu,  3 Dec 2026 14:04:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 720042C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6000740B1F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x3Dm9vZUQAun for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 690EB40B1C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:8e30::42a9"
X-Greylist: delayed 14343 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 03 Dec 2026 14:04:22 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=eTzXi41m
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:8e30::42a9; helo=smtp-42a9.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Received: from smtp-42a9.mail.infomaniak.ch (smtp-42a9.mail.infomaniak.ch
 [IPv6:2001:1600:19:8e30::42a9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 690EB40B1C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:21 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZq4vqSz1B0y;
 Thu,  3 Dec 2026 15:04:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306659;
 bh=s+BeURttCQWqRpJd17sDqeNNqzSj1WA8G7sypyx6dPE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=eTzXi41mvCjxeMxwifRIDMWjGgM5x8dQAzokTZoeP1W3hL8XakjyXPJ4gfc7QOFXB
 YccGyJI0WB6uwM6btvQlN1rJ94tvkl9Yej+P9Ac7hrG9fD83qouOpFE2jh+EvxA9H4
 EQ5JF+tBoBoE0iEq6Zk9sMW1UXdYCdH17a1Tcl4l+tNys/7cjyx501qK9dSWshHuUJ
 X/APl2xo+TTECSO+XZztzLcjcKRiOWer0VGPnE0GT5povyu8VsM+yEwQ3AkrIQPGM+
 vndYshQgVINK4h59W1/0yMyor7RTy+WrlDRBFpW5StDyAKeScppdyYIMhmktkbcd3a
 3oBHHGtUbEi1A==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZp1qBKzbKN; Thu,  3 Dec 2026 15:04:18 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:47 +0100
Subject: [PATCH 09/10] binman: test: exercise public key only stored in
 OpenSSL engine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-9-eb7dcb980c12@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
In-Reply-To: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
 Aristo Chen <aristo.chen@canonical.com>, 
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

Some OpenSSL engines have the ability to store a public key.
lib/rsa/rsa-sign.c is actually capable of returning a public key only
accessible through engines, if it is passed the engine to use (and the
optional key_dir as "argument" to the engine, similarly to how private
keys through engines are handled).

This adds two tests for the PKCS11 engine to exercise this path by
simply requesting mkimage to re-sign a FIT and generate a DTB with the
public key gotten from the engine, and then verifying this new DTB can
verify the signature from the re-signed FIT. It's technically the wrong
location for this test as we're only calling mkimage to generate files
and not binman, but the whole infrastructure is already setup in this
test so I'm shamelessly reusing it instead of re-implementing it in
mkimage-specific tests.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 194665090d6d..8b6b92c49714 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8783,6 +8783,27 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
                   '-n', 'test_key', '-r', 'image', some_dtb)
         self._CheckSign(fit, some_dtb, 'test_key', 'image')
 
+        # Exercise public key only stored in engine by removing it from disk and
+        # re-signing with a blank pubkey_dtb to store the public key.
+        # This is necessary because only mkimage supports specifying an engine,
+        # fdt_add_pubkey for example does not allow that.
+        # We don't care too much about the fact that the FIT is technically
+        # already signed with the same private key, because we only care about
+        # checking that the public key from the engine can be used to verify
+        # what's signed with the associated private key.
+        public_key = os.path.join(keydir, 'test_key.crt')
+        os.remove(public_key)
+
+        some_dtb = tools.get_output_filename('source-pubkey-in-engine.dtb')
+        shutil.copy(orig_dtb, some_dtb)
+        with unittest.mock.patch.dict('os.environ',
+                                      {'OPENSSL_CONF': ossl_conf,
+                                       'SOFTHSM2_CONF': softhsm2_conf}):
+            tools.run('mkimage', '-K', some_dtb, '-F', fit, '-r',
+                      # Match fit,engine in FIT node
+                      '-N', 'pkcs11')
+        self._CheckSign(fit, some_dtb, 'test_key', 'conf')
+
     def testFitSignPKCS11Object(self):
         """Test that image with FIT and signature nodes can be signed with a
            PKCS11 OpenSSL Engine with a specified object="""
@@ -8892,6 +8913,30 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
                   '-n', 'test_key', '-r', 'image', some_dtb)
         self._CheckSign(fit, some_dtb, 'test_key', 'image')
 
+        # Exercise public key only stored in engine by removing it from disk and
+        # re-signing with a blank pubkey_dtb to store the public key.
+        # This is necessary because only mkimage supports specifying an engine,
+        # fdt_add_pubkey for example does not allow that.
+        # We don't care too much about the fact that the FIT is technically
+        # already signed with the same private key, because we only care about
+        # checking that the public key from the engine can be used to verify
+        # what's signed with the associated private key.
+        public_key = os.path.join(keydir, 'test_key.crt')
+        os.remove(public_key)
+
+        some_dtb = tools.get_output_filename('source-pubkey-in-engine.dtb')
+        shutil.copy(orig_dtb, some_dtb)
+        with unittest.mock.patch.dict('os.environ',
+                                      {'OPENSSL_CONF': ossl_conf,
+                                       'SOFTHSM2_CONF': softhsm2_conf,
+                                       'MKIMAGE_SIGN_PIN': '1234'}):
+            tools.run('mkimage', '-K', some_dtb, '-F', fit, '-r',
+                      # Match fit,engine in FIT node
+                      '-N', 'pkcs11',
+                      # Match fit,engine-keydir in FIT node
+                      '-k', 'pkcs11:object=prod')
+        self._CheckSign(fit, some_dtb, 'test_key', 'conf')
+
     def testFitSignKeyNotFound(self):
         """Test that missing keys raise an error"""
         if not elf.ELF_TOOLS:

-- 
2.56.1

