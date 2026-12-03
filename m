Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722C4606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=icuFpYne;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=G09Vutib
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3598840D26;
	Thu,  3 Dec 2026 14:04:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gaNdDCPm41kH; Thu,  3 Dec 2026 14:04:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E97D240D19
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306671;
	b=CSEq4yrLPyATDoOONPWPO2D00raqXduqYChIKcA3XjP2ezpyIcIVw1NTdyn978+QWxVw
	 DYfar/Ozpxwm2okvWrnM4jDwekeTLD+mcOCsqbe1WhD60tj7AaauDMq1IGICPtYAD2XzM
	 oS5wlS9ODv4LfI1YkwhZYUFb+XaCSuYY+H2L7foPtL9UHMU0VmVv+asORK6h6+k682+0Y
	 FQXy5UUkwR/yZt5qdJYEt0s3vA6jji+KT/whHFp7dUt2ZRfPkGXRTk03LLFjfxQjC6r73
	 mwyTZTeEQhU1B60v4QPpIeJ/AGXDd7xPVHmCMoPYo8zUJyqRiQTHCj2UkNG4HDBmyNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306671;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fGJkqeQI7niLUhWA/XVq1y5NhrsWLoWjyznKeyTVGac=;
	b=r65dcCF8PzJMZQGg6z+dvHfMDV7I78KtSsEZaTzNUAXiZ9bP1cvlIZOQeYsKhDFLjQQa
	 nHyc7+r1aglgUsmupafY5VYmst5TuEVmzaSYGaNYGkudtG/bRG8MX7hpl19+2LXz3vUlw
	 VtSuxtMs3j3Dlx6rsGoU58goQIKz7gdq5TXtXyZUpfPRkdsDl9XAgIyyQpoudbIk8OkTh
	 wQkl7vtpJjyvOAw2cLN6KSvovgfTZWEuLDbEvzuU15M9M2HBgGExXv/kkiviACCD07tlX
	 nU/pwmEir8/G6cTv67c9hpULSDeD8A0RZqiJFoEYXDb/Isymy7n08YV/siyvWYr3upQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306671;
	bh=fGJkqeQI7niLUhWA/XVq1y5NhrsWLoWjyznKeyTVGac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=icuFpYne/7/knXVW1XrJ5NqR9ybm1dZXzrCS8iSusJU4Yn8Xk0h8Ac6jx7qFjB6PE
	 4QbwRuaBojrumIv4cGzdeUYiz++SdrT8ZU0aII1d+K6MScOArZP19gxiU9HxkhZIVT
	 mephdrX+cUKqdDZTYKauyqIjsv71SrsuI3iX3vmNtVPGcsctXhWqN378Tq3cx/Vgic
	 IU/7NPh7mqp5VQH8p8yqJywOOjQxih5OOCIFfpAtjITtjXw/sJtYNu/BZjWQXUYUE5
	 Z6K3LAG1Hib38wBi/QojMmCCVWqIJ9BErLB8jDRfdea7vmXTN6KvaBrpYrcL3NEKKc
	 Tfc2mYYtCaTZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E97D240D19;
	Thu,  3 Dec 2026 14:04:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 57174109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5488F861F2
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CEPhRF_RVGD4 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 13FFE861E7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:b8b8::bc0b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:b8b8::bc0b; helo=smtp-bc0b.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=G09Vutib
Received: from smtp-bc0b.mail.infomaniak.ch (smtp-bc0b.mail.infomaniak.ch
 [IPv6:2001:1600:19:b8b8::bc0b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 13FFE861E7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:20 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZp2tZ1z19J5;
 Thu,  3 Dec 2026 15:04:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306658;
 bh=fGJkqeQI7niLUhWA/XVq1y5NhrsWLoWjyznKeyTVGac=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=G09Vutibw1ce7km1URMQqgybgy6g2Inet0w9Lmqj3irvjM1IgSLobpPSIozeoRq0J
 01S55m1Y4HxhlzK9YlYM0ugAOQgaL+8RJQb9nJjZYhhMI+QH5Pwlxz/MFw4PQeo0JI
 UdNxL759u9XfeKR4vBlQK9MEH5+QYAfusGKfjHBY8VhKn7WrbLDmyq68mmSSxG4u9O
 MQfPR0MqSRtlckxK/ZlPBnnnMwhv6ZfEpw4iolhDMABezZIpiwoNjbC5ZZ3ZdR5v2g
 6+Z58qKOQ3vl0BQ3PnugCav9N6vP5TChSr9w0tgpsptRlQUSVs7xaBg3BjIRYQxdXL
 8GWCr2sMPnF0g==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZn27Vjzfsk; Thu,  3 Dec 2026 15:04:17 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:46 +0100
Subject: [PATCH 08/10] binman: test: check image signatures for signed FIT
 images
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-8-eb7dcb980c12@cherry.de>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

The FIT images generated in these tests actually have both
per-configuration-node and per-image-node signatures, so we can test all
are properly signed in the same test by simply adding an additional
check with only the "required" property of the control DTB changed to
"image" and run self._CheckSign again with the new control DTB.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 73 ++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 64 insertions(+), 9 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 985059eaad13..194665090d6d 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8491,15 +8491,20 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature.props.get('value'))
 
         fit = tools.get_output_filename('fit.fit')
-        some_dtb = tools.get_output_filename('source.dtb')
-        dtb_data = fdt.Fdt(some_dtb)
+        orig_dtb = tools.get_output_filename('source.dtb')
+        dtb_data = fdt.Fdt(orig_dtb)
         dtb_data.Scan()
         signature_node = dtb_data.GetNode('/signature')
         self.assertIsNone(signature_node,
                           "source.dtb mustn't already have a signature node")
-        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa2048', '-k', self._indir,
-                  '-n', 'rsa2048', '-r', 'conf', some_dtb)
-        self._CheckSign(fit, some_dtb, 'rsa2048', 'conf')
+        for required in ('conf', 'image'):
+            # Copy a DTB without a signature node to make sure we aren't
+            # relying on leftovers.
+            some_dtb = tools.get_output_filename(f'source-{required}.dtb')
+            shutil.copy(orig_dtb, some_dtb)
+            tools.run('fdt_add_pubkey', '-a', 'sha256,rsa2048', '-k',
+                      self._indir, '-n', 'rsa2048', '-r', required, some_dtb)
+            self._CheckSign(fit, some_dtb, 'rsa2048', required)
 
     def testFitSignKeydir(self):
         """Test that the keydir EntryArg is passed to mkimage"""
@@ -8590,10 +8595,20 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature.props.get('value'))
 
         fit = tools.get_output_filename('fit.fit')
-        some_dtb = tools.get_output_filename('source.dtb')
-        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', self._indir,
-                  '-n', 'dev', '-r', 'conf', some_dtb)
-        self._CheckSign(fit, some_dtb, 'dev', 'conf')
+        orig_dtb = tools.get_output_filename('source.dtb')
+        dtb_data = fdt.Fdt(orig_dtb)
+        dtb_data.Scan()
+        signature_node = dtb_data.GetNode('/signature')
+        self.assertIsNone(signature_node,
+                          "source.dtb mustn't already have a signature node")
+        for required in ('conf', 'image'):
+            # Copy a DTB without a signature node to make sure we aren't
+            # relying on leftovers.
+            some_dtb = tools.get_output_filename(f'source-{required}.dtb')
+            shutil.copy(orig_dtb, some_dtb)
+            tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k',
+                      self._indir, '-n', 'dev', '-r', required, some_dtb)
+            self._CheckSign(fit, some_dtb, 'dev', required)
 
     def testFitSignEngineNotSupp(self):
         """Test that attempting to sign an image with FIT with an OpenSSL Engine
@@ -8748,6 +8763,26 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         fit = tools.get_output_filename('fit.fit')
         self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
 
+        # While it's the same basename as pubkey_dtb, this one points to
+        # source.dtb file generated by self._DoReadFileDtb() from this function
+        # and not from self._PrepareSignEnv(). This one doesn't have (yet) a
+        # signature node.
+        orig_dtb = tools.get_output_filename('source.dtb')
+        dtb_data = fdt.Fdt(orig_dtb)
+        dtb_data.Scan()
+        signature_node = dtb_data.GetNode('/signature')
+        self.assertIsNone(signature_node,
+                          "source.dtb mustn't already have a signature node")
+        # Copy a DTB without a signature node to make sure we aren't
+        # relying on leftovers.
+        some_dtb = tools.get_output_filename('source-image.dtb')
+        shutil.copy(orig_dtb, some_dtb)
+        # The generated key is stored next to pubkey_dtb
+        keydir = os.path.dirname(pubkey_dtb)
+        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', keydir,
+                  '-n', 'test_key', '-r', 'image', some_dtb)
+        self._CheckSign(fit, some_dtb, 'test_key', 'image')
+
     def testFitSignPKCS11Object(self):
         """Test that image with FIT and signature nodes can be signed with a
            PKCS11 OpenSSL Engine with a specified object="""
@@ -8837,6 +8872,26 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         fit = tools.get_output_filename('fit.fit')
         self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
 
+        # While it's the same basename as pubkey_dtb, this one points to
+        # source.dtb file generated by self._DoReadFileDtb() from this function
+        # and not from self._PrepareSignEnv(). This one doesn't have (yet) a
+        # signature node.
+        orig_dtb = tools.get_output_filename('source.dtb')
+        dtb_data = fdt.Fdt(orig_dtb)
+        dtb_data.Scan()
+        signature_node = dtb_data.GetNode('/signature')
+        self.assertIsNone(signature_node,
+                          "source.dtb mustn't already have a signature node")
+        # Copy a DTB without a signature node to make sure we aren't
+        # relying on leftovers.
+        some_dtb = tools.get_output_filename('source-image.dtb')
+        shutil.copy(orig_dtb, some_dtb)
+        # The generated key is stored next to pubkey_dtb
+        keydir = os.path.dirname(pubkey_dtb)
+        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', keydir,
+                  '-n', 'test_key', '-r', 'image', some_dtb)
+        self._CheckSign(fit, some_dtb, 'test_key', 'image')
+
     def testFitSignKeyNotFound(self):
         """Test that missing keys raise an error"""
         if not elf.ELF_TOOLS:

-- 
2.56.1

