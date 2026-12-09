Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE82606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YhZ788Nt;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=A3RTvYGe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BD7B811EC;
	Wed,  9 Dec 2026 16:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6xvC7-IF-QCb; Wed,  9 Dec 2026 16:59:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 39769811FE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835575;
	b=nC93ABi8RlhQfmI5jVLNeiSDh7e5HwRP67ZnMcPB0tH1sPWxGyZeTApwMnPCSlh6Qq9r
	 XVC+rsPAFojmdswdnczuyjKjzEmEsVlnRKMqTYkGoGtlskwl9/YuaY/KLhQnTYinpjQ49
	 iJZaXu5Xg+CFpihJ6CK63IBtQofb9X0n/2+bWA6CypcR+sAwbvAP7ED6JNgrJS5KT1u/+
	 K5T2ORZSCwciWFn09uvhQ4hsctdocQbrJSURZeEYe4YotYYm/ArhQngHWXrVcD/f4pqxY
	 48hKeQ1rqPEaxke6GIJheMrufvXxUUc9AY8453Lw8R7lhxiRUUR9GoyqNKeipyYrhbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835575;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3L/zHU8A4xTZa0Eh/oB7w0G765xExsMEpheGUz3OPL4=;
	b=piINrdzzC0jf5AR7l05QHlv1Dti0FjFoRsShAPnOQvlkbnUPeLZG4OrPrfp7vUx/p6iD
	 Cjaf+02seNXjrYz+pek4TWUICDZILeDmSluwUlveP7e22KU+phPegE9IT/YBEuoITGmDd
	 nqvrzyS9Ofs6ay1mKNXkn5EOShk+smEl1Kau2JOO2/8/tNkOdkp51cyBU6VrGRrYoE7ya
	 M7v7tlF6p5QR76yp1r46sHfQU+66BNjXO3Oe5fZdc7NJ+BatxEWEy3A9ieLhjx2kSIyRL
	 2vtJGo9LhqnYV+dfT+s9XT0cG/ELjO5+G0gB1vXl/2ltXb5QWCuBOqXn9SbUW4mnTLw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835575;
	bh=3L/zHU8A4xTZa0Eh/oB7w0G765xExsMEpheGUz3OPL4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YhZ788NtCV7d+gB9d1b/OFRDbOWz9o7YeY3ui/WHPh9pSN1bRf8335vMQTVnvcmuD
	 tXRJi5IwdQos9oQKFXE0+CulPvPhL8FqaT9P32bhfxaWn+vJ1664cUsieAeB72rpm4
	 vQcg06yko1QUYgEagrpZofF2cW9glGVXQsr4rhaG21lk3Yozmfq3yWqnY+yluqiK6S
	 6rxUjwelI1fguNGiiZLoqDROHvs2cHzX9p2KpbtYW/W1Mrx5Ek+7zJ+N0vsfwr8UZv
	 TFeUAnRtKawfjSTJeRdEBYVwgkK2FShNrm2ItgYO6N5iHyIGwtjzGRV95BTKDFyUY3
	 vwfXqaKIP+LYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 39769811FE;
	Wed,  9 Dec 2026 16:59:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 148E82BD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EA938405C8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B0BDwFy1QJPP for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4382A40296
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.125.25.10
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.10;
 helo=smtp-190a.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=A3RTvYGe
Received: from smtp-190a.mail.infomaniak.ch (smtp-190a.mail.infomaniak.ch
 [185.125.25.10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4382A40296
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:25 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:4:17::246c])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2B35CgCz49G;
 Wed,  9 Dec 2026 17:59:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835563;
 bh=3L/zHU8A4xTZa0Eh/oB7w0G765xExsMEpheGUz3OPL4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=A3RTvYGeXva+PrF+Sb7SUmqGsZWfMNl/gODAQeJWaEwS9/PR9Un3uM42GiffOvF3H
 J0djDaOOjsuOAir5jeF+XdEhvse+KsBFyDKF0/R7fxERwHDwKce9uShMd/C/gHcpIS
 +rAMFmmtcrkNO10ZEArozMHsyw8O6qquBuoLRiudKpctHDP1H0ehdFJVdgWdpVlh74
 OgnA7KpS98Ln4WonM3JIQalgQGWeopCmG6h1Yr2ODDcwPMQ25Ccgxe3GVZ1YRzbGlz
 mK071QA6ZRgaN8aevX976lI/QgpgJ1Lz8NZKVmVcapE4W3VBzm8Oqpm7IiOlDoLLHQ
 ZILg2WuJZEFAg==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2B23MbczhGF; Wed,  9 Dec 2026 17:59:22 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:01 +0100
Subject: [PATCH v2 05/13] binman: test: remove dead code for _CheckPreload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-5-1063ff54c402@cherry.de>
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

unittest.TestCase.fail() raises a failureException (actually an
AssertionError), so the return False will never be reached.

Remove dead code and simplify implementation by simply calling
_CheckPreload. If it fails, then the test will magically fail and if it
doesn't, it means the test(s) passed and we don't need to do an
additional assert.

Fixes: b9b87d01efc4 ("binman: Authenticate the image when testing the preload signature")
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 3742b3cc6076..8d6d455f7795 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -782,8 +782,6 @@ class TestFunctional(unittest.TestCase):
                       padding, '-f', image)
         except:
             self.fail('Expected image signed with a pre-load')
-            return False
-        return True
 
     def testRun(self):
         """Test a basic run with valid args"""
@@ -5852,12 +5850,11 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             extra_indirs=[os.path.join(self._binman_dir, 'test')])[0]
 
         image_fname = tools.get_output_filename('image.bin')
-        is_signed = self._CheckPreload(image_fname, self.TestFile("dev.key"))
+        self._CheckPreload(image_fname, self.TestFile("dev.key"))
 
         self.assertEqual(PRE_LOAD_MAGIC, data[:len(PRE_LOAD_MAGIC)])
         self.assertEqual(PRE_LOAD_VERSION, data[4:4 + len(PRE_LOAD_VERSION)])
         self.assertEqual(PRE_LOAD_HDR_SIZE, data[8:8 + len(PRE_LOAD_HDR_SIZE)])
-        self.assertEqual(is_signed, True)
 
     def testPreLoadNoKey(self):
         """Test an image with a pre-load heade0r with missing key"""
@@ -5934,11 +5931,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             extra_indirs=[keys_subdir])[0]
 
         image_fname = tools.get_output_filename('image.bin')
-        is_signed = self._CheckPreload(image_fname, self.TestFile("dev.key"))
+        self._CheckPreload(image_fname, self.TestFile("dev.key"))
         self.assertEqual(PRE_LOAD_MAGIC, data[:len(PRE_LOAD_MAGIC)])
         self.assertEqual(PRE_LOAD_VERSION, data[4:4 + len(PRE_LOAD_VERSION)])
         self.assertEqual(PRE_LOAD_HDR_SIZE, data[8:8 + len(PRE_LOAD_HDR_SIZE)])
-        self.assertEqual(is_signed, True)
 
     def testPreLoadEcdsa(self):
         """Test an image with a pre-load header using ecdsa key"""
@@ -5950,13 +5946,11 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             extra_indirs=[os.path.join(self._binman_dir, 'test')])[0]
 
         image_fname = tools.get_output_filename('image.bin')
-        is_signed = self._CheckPreload(image_fname,
-                                       self.TestFile('ecdsa521.pem'),
-                                       'sha256,ecdsa521')
+        self._CheckPreload(image_fname, self.TestFile('ecdsa521.pem'),
+                           'sha256,ecdsa521')
         self.assertEqual(PRE_LOAD_MAGIC, data[:len(PRE_LOAD_MAGIC)])
         self.assertEqual(PRE_LOAD_VERSION, data[4:4 + len(PRE_LOAD_VERSION)])
         self.assertEqual(PRE_LOAD_HDR_SIZE, data[8:8 + len(PRE_LOAD_HDR_SIZE)])
-        self.assertEqual(is_signed, True)
 
     def testPreLoadEcdsaInvalidSha(self):
         """Test an image with a pre-load ecdsa header with an invalid hash"""

-- 
2.56.1

