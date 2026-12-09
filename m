Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01048606A32F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bY8WyWa9;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=bpKpmxmb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A8C3640AC1;
	Wed,  9 Dec 2026 16:59:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z13wGcr87NDI; Wed,  9 Dec 2026 16:59:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A3DAE40AB0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835589;
	b=PTUeqvrYh0Q14BJDf4W0Mx/aMF4RjxNWXA54HAnD4lbuh/LicehxMjgqm/Ond0kAm2Z6
	 NB7sb7obPf3cC0CuR8YxipK+oMzb8rNbJNO4MNci6DLWtMpfsMWlTIcNBnis7rKJz/F4y
	 IHX7hlT7lvgZ0zoFjt3A9sGHCSR53SLtmU5rE54qw9WPxEkMFeLV4qZUkbKrZjs4qtAK5
	 vsdoIEaSSAkM74YigyfkerdGQBYMn0woSot6cJnWoAgi8yplB+A/WnL92nBhOKGEAIhCv
	 73dahboiWqFZ8GmfgDvVdSFiKcc0zLQwwSZ704/r/EMz/70YrcbxwZTo6Yli6f9bEKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835589;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hFE5ZGUQXyDvaLW2nwX3fGO4Y5S94gsa4aDePR/MJ40=;
	b=qjU6iwYHRWIy0ss7BMwmYOuHR6Wr2Tg+GE1Y99KnIlV3RI7Y9ZG5NUghZ9ibOO+nj62A
	 f/OtAS64Zpdk/DhLHnkQ718sUHcZTmvdpMtWVfC1UbYjCfPAs9bEHY+P3cWuFvApZTWvx
	 I6ItJeVFDYaLFLbpe/U7Rrn6j07LnvoZIZ40LJ1XHcihX7QL9q+UkvGaxnB7aBqdDjZZH
	 QEY9zI4ZSfrAfIAUcxRIIm0vsLoOGGCJpWPs7PBzOCoW7Yo62AzBItm32N12zZ5zN+7YT
	 iXpPl/9Aas9+UOAM6KoU7Hqvat+y6kznIfHuDsnbBk/ClS8sxRyVTyZVrLl34jOfC2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835589;
	bh=hFE5ZGUQXyDvaLW2nwX3fGO4Y5S94gsa4aDePR/MJ40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bY8WyWa9ZTHVTdh2YQbgEFV0P2SMwS3P7QFiKgqOpMPbnMMUDi6U9BD+hyhZH2WaO
	 C0oyOT98Da+mLqe1ApXpkCxbNIC5BLXH/PjnO84TWJDJWKN6giinWnem4WF1ilQmc6
	 fz1MgkkYJjMad/+vAwIA67A1kz3eZ8Y+6dRYZQAemiYnkAP2ZusOTFu7bd5JHW15C3
	 Pe54pttZNMGierAcma75cJxkBImiuX3PSzlXPVPfR3ldrqvsQFEuoINUKO6k4Zzz3M
	 zCmMsfPQEP+zKp5DsGh1E9YLc4x8CF4hjBRz0G9NcCTYMFyIMWhwbdjuL1MOsrJb1I
	 VEWE751X1FoPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3DAE40AB0;
	Wed,  9 Dec 2026 16:59:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 984DE9E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8A4ED608DA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pD_te60jwD3h for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 729B0608C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.125.25.12
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.12;
 helo=smtp-190c.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=bpKpmxmb
Received: from smtp-190c.mail.infomaniak.ch (smtp-190c.mail.infomaniak.ch
 [185.125.25.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 729B0608C7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:34 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2BD5xzpz7NS;
 Wed,  9 Dec 2026 17:59:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835572;
 bh=hFE5ZGUQXyDvaLW2nwX3fGO4Y5S94gsa4aDePR/MJ40=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=bpKpmxmbxBrjYJdPBbknGKL0x/6DZKEY5YSYWJeJwHsVK/Cfj4mvslRXcwpPLO4Q1
 ftxQTQ7neQMqlkmHzT6/8Jz40Wb068nY8eEeMLLst4lSWvAN696H1dGnopKnK6ZaCy
 9k/aHkz5oYQXiqYOEv9LMsdmON2MH+DJXACJkgDjpI/Gy7aPMoLMvoR0MBcfnFaiBD
 DCmp9Qw6n+jWF6lB2apINfKVVohrOR+SHO/cNnwbv3gQwcLrKEgSFaYpQGR45SzqOR
 ccymarXXy/Ma/dmIE28tWRY49sK8cEJr4EQ0cxpgwaMKLYqOLWgN7JcA5/+lgnEdnI
 3UhYoBzXzU4EQ==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2BC3rZSzfnK; Wed,  9 Dec 2026 17:59:31 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:08 +0100
Subject: [PATCH v2 12/13] binman: test: exercise public key only stored in
 OpenSSL engine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-12-1063ff54c402@cherry.de>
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
 tools/binman/ftest.py | 47 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 690ed0c53d68..c00c63e64dc9 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8681,6 +8681,28 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
                                                 'pubkey-img')
         self._CheckSign(fit, pubkey_img_dtb, 'test_key', 'image')
 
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
+        empty_dtb = os.path.join(self._indir, 'empty.dtb')
+        shutil.copy(empty_dtb, some_dtb)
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
@@ -8765,6 +8787,31 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
                                                 'pubkey-img')
         self._CheckSign(fit, pubkey_img_dtb, 'test_key', 'image')
 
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
+        empty_dtb = os.path.join(self._indir, 'empty.dtb')
+        shutil.copy(empty_dtb, some_dtb)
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

