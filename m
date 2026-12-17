Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9836D606A6A6
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YZQgnpAk;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=OsXx6jwq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 740BC822C7;
	Thu, 17 Dec 2026 17:41:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1uBEr6yt6m1R; Thu, 17 Dec 2026 17:41:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3AD4B8226A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529265;
	b=pXDc7SYJDGYyVOcn/Nfpd/lK+VoIklYP3Q0OHK43GooPDNaZ4EbOdLyd/J9tJYY2PGSV
	 eCgNCH4cxoQ8w09b+z5bnYHU4cUeOoJ70EXMItuxSrYqHj7swnYYtvrdx5MT/jJwmbKDQ
	 M6+5vzkwE8VwR1YG7/KLpdQDvV9X39+Uk6a69sTXkELq51jaxuf0rTJkgUvL0iSDhCv35
	 jIejHADFiq9UsfbyinsaBZbv9cQ81j4icQyq7UPbxQwseu6iJ26fxaRhQRZv8ooIcIgTB
	 ANcSr/Usupnm7ZDVR9pSc64hZTa7jRyck5hTzMvN+An0cdNtjGW3xKRb8qTzy/Rjmrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529265;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FY9rgonYCkLRbKY13b2mnvxuOpQOJW6unrL0GLROqTo=;
	b=XpzmS87ZRF30pT8g1uWwrJKKS5lBIzYG661fHLmN7hg6dhSGE7mxizwd9IU2mMlT5ywP
	 rYhMBB8B9ym2u11IApg2kiEieam5GN3Y2SlWFpWOE6aZdNnaaCF43JdSpbMP5MAB3vh76
	 h73NO7vTlSMSTtbpng+2Wn5cSjfH+xFQ9vUlr5VoDMWZ47QVDifP28vq2aB8TB5qxDyzT
	 B9qDT9loVdwPn+vRyxut4A3E60LA3l8PrnQ33zmPuX5+PDUchnfL3RDlgNR+ZJtuuGbbd
	 8K7STlKjsGjI8Ys6GYtNtCBgSlZynSwgNb14RmbYl2IPTkdnR7p5uacq+pDPmZV3pHQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529265;
	bh=FY9rgonYCkLRbKY13b2mnvxuOpQOJW6unrL0GLROqTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YZQgnpAk7dOPvLq8nN0+/0mfzk2H/wti6OfczAhqMcnE4gTF2AjIPVSMOeukRg9oZ
	 Q/IfCv4ByDqlMWBygqxOmgczsWU4GGja4kK72cXZV8MVeaPj6enUAPpzRmE0jlzsBL
	 R8fnGEhLgWCENfbePH9YdG+7Udg8dAsMR7FqqXiQG0USpXO6bfq5VwLm0p/N9QkxVJ
	 Nnril+eFOeEtTEVF15J2zZyI4D/fG9TWrfcUIuJLUu2llnBa0fMGmgrqdjS2TE3Abh
	 mGd27Wq+utZ6RDAHGqKUG2hdMXtsEXG9khdKItjVInEbG2yt1xquO2qsPiwQCmWxA6
	 LqkQMGGP75Emg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3AD4B8226A;
	Thu, 17 Dec 2026 17:41:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 41684D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 278684015E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KFWLcpYfM5HX for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:40:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E6CA640160
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=83.166.143.175
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.166.143.175;
 helo=smtp-8faf.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=OsXx6jwq
Received: from smtp-8faf.mail.infomaniak.ch (smtp-8faf.mail.infomaniak.ch
 [83.166.143.175])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E6CA640160
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:56 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch
 [10.4.36.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqykF6f8xz1wD6;
 Thu, 17 Dec 2026 18:40:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797529253;
 bh=FY9rgonYCkLRbKY13b2mnvxuOpQOJW6unrL0GLROqTo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=OsXx6jwqNTO7RdXL1lvvREqIy0i+I0sM0ibpRYGvwK7BKISs2Y/l3kymR8l+AN+rz
 /xaEuiagPya9y6t7YlMNDGhN5J7KJF7qqBFBnSHjf33O+DPICnHvfs0xJQaPpwgYEF
 WXpZfuZiOOUYwRbxPjNnn/FtLjbIer12Wn+5SQJJ3XPhWlV//TaC3+6E071ZNGKxUZ
 8ijKbQ/vue5GMKqwiK5/83UmwjjA6V7PiXqiXgWafYzytWzrZDi4eWutf2i1VmqHiP
 aixcADzOGO4feRYdvL0ZrPqQolHWuusIV/9kJLs8uBiXNpUwgBuntyrhnPy9SBBOfe
 Ndx5bcl2gry3Q==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jqykD4vq5zdgJ; Thu, 17 Dec 2026 18:40:52 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 17 Dec 2026 18:40:29 +0100
Subject: [PATCH next RFC 4/7] binman: test: factor out SoftHSM setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-openssl-providers-v1-4-c507643fc201@cherry.de>
References: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
In-Reply-To: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Eddie Kovsky <ekovsky@redhat.com>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, Yao Zi <me@ziyao.cc>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>, 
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

The two OpenSSL PKCS11 engine tests as well as the signed EFI capsule
test have the SoftHSM setup mostly duplicated and in the next commits
we'll add even more PKCS11 tests, so let's put the code into a function
to improve reuse.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 101 +++++++++++++++++++++++---------------------------
 1 file changed, 46 insertions(+), 55 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 4b1aa69c497e..cc6388707106 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -626,6 +626,40 @@ class TestFunctional(unittest.TestCase):
         """
         return self._DoReadFileDtb(fname, use_real_dtb)[0]
 
+    def _SetupSoftHSM(self, prefix, pin, private_key, pkey_label):
+        """Set up SoftHSM
+
+        Args:
+              prefix: unique identifier across binman test suite, (typically
+                      name of the function caller),
+              pin: pin to restrict access to token and private key,
+              private_key: path to private key,
+              pkey_label: label of the PKCS11 object to create,
+
+        Returns:
+            path to softhsm2.conf file to use for further interaction with PKC11
+        """
+        softhsm2_util = bintool.Bintool.create('softhsm2_util')
+        self._CheckBintool(softhsm2_util)
+
+        data = tools.read_file(self.TestFile('fit/softhsm2.conf'))
+        softhsm2_conf = self._MakeInputFile(f'{prefix}softhsm2.conf', data)
+        softhsm2_tokens_dir = self._MakeInputDir(f'{prefix}softhsm2.tokens')
+
+        with open(softhsm2_conf, 'a') as f:
+            f.write(f'directories.tokendir = {softhsm2_tokens_dir}')
+
+        with unittest.mock.patch.dict('os.environ',
+                                      {'SOFTHSM2_CONF': softhsm2_conf}):
+            softhsm2_util.run_cmd('--init-token', '--free', '--label',
+                                  'U-Boot token', '--pin', pin,
+                                  '--so-pin', '222222')
+            softhsm2_util.run_cmd('--import', private_key, '--token',
+                                  'U-Boot token', '--label', pkey_label,
+                                  '--id', '999999', '--pin', pin)
+
+        return softhsm2_conf
+
     @classmethod
     def _MakeInputFile(cls, fname, contents):
         """Create a new test input file, creating directories as needed
@@ -7713,20 +7747,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         data = tools.read_file(self.TestFile("security/key.pem"))
         cert_file = self._MakeInputFile("key.crt", data)
 
-        softhsm2_util = bintool.Bintool.create('softhsm2_util')
-        self._CheckBintool(softhsm2_util)
-
         pkcs11_tool = bintool.Bintool.create('pkcs11-tool')
         self._CheckBintool(pkcs11_tool)
 
-        prefix = "testPkcs11SignedCapsuleGen."
-        # Configure SoftHSMv2
-        data = tools.read_file(self.TestFile('fit/softhsm2.conf'))
-        softhsm2_conf = self._MakeInputFile(f'{prefix}softhsm2.conf', data)
-        softhsm2_tokens_dir = self._MakeInputDir(f'{prefix}softhsm2.tokens')
-
-        with open(softhsm2_conf, 'a') as f:
-            f.write(f'directories.tokendir = {softhsm2_tokens_dir}\n')
+        softhsm2_conf = self._SetupSoftHSM('testPkcs11SignedCapsuleGen.',
+                                           pin='1111',
+                                           private_key=private_key,
+                                           pkey_label='test_key')
 
         # Find the path to softhsm2 library
         p11_kit = bintool.Bintool.create('p11-kit')
@@ -7742,16 +7769,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         with unittest.mock.patch.dict('os.environ',
                                       {'SOFTHSM2_CONF': softhsm2_conf,
                                        'PKCS11_MODULE_PATH': softhsm2_lib}):
-                softhsm2_util.run_cmd('--init-token', '--free', '--label',
-                                      'U-Boot token', '--pin', '1111',
-                                      '--so-pin', '222222')
                 pkcs11_tool.run_cmd('--module', softhsm2_lib,
                                     '--write-object', cert_file, '--pin', '1111',
                                     '--type', 'cert', '--id', '999999', '--label',
                                     'test_cert', '--login')
-                softhsm2_util.run_cmd('--import', private_key, '--token',
-                                      'U-Boot token', '--label', 'test_key',
-                                      '--id', '999999', '--pin', '1111')
                 data = self._DoReadFile('capsule/signed_pkcs11.dts')
 
         self._CheckCapsule(data, signed_capsule=True)
@@ -8656,8 +8677,6 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
            PKCS11 OpenSSL Engine"""
         if not elf.ELF_TOOLS:
             self.skipTest('Python elftools not available')
-        softhsm2_util = bintool.Bintool.create('softhsm2_util')
-        self._CheckBintool(softhsm2_util)
 
         # Technically, if we get an mkimage from the distro built with engine
         # supported, instead of building it ourselves, and there's a pkcs11
@@ -8676,26 +8695,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.skipTest('PKCS11 engine setup not functional, '
                           'did you install libengine-pkcs11-openssl?')
 
-        prefix = "testFitSignPKCS11Simple."
-        # Configure SoftHSMv2
-        data = tools.read_file(self.TestFile('fit/softhsm2.conf'))
-        softhsm2_conf = self._MakeInputFile(f'{prefix}softhsm2.conf', data)
-        softhsm2_tokens_dir = self._MakeInputDir(f'{prefix}softhsm2.tokens')
-
-        with open(softhsm2_conf, 'a') as f:
-            f.write(f'directories.tokendir = {softhsm2_tokens_dir}\n')
-
         # Generate pubkey DTB with random RSA4096 key
         _, _, private_key, pubkey_dtb = self._PrepareSignEnv()
 
-        with unittest.mock.patch.dict('os.environ',
-                                      {'SOFTHSM2_CONF': softhsm2_conf}):
-            softhsm2_util.run_cmd('--init-token', '--free', '--label',
-                                  'U-Boot token', '--pin', '1111',
-                                  '--so-pin', '222222')
-            softhsm2_util.run_cmd('--import', private_key, '--token',
-                                  'U-Boot token', '--label', 'test_key',
-                                  '--id', '999999', '--pin', '1111')
+        softhsm2_conf = self._SetupSoftHSM('testFitSignPKCS11Simple.',
+                                           pin='1111',
+                                           private_key=private_key,
+                                           pkey_label='test_key')
 
         # Make sure the private key can only be accessed through the engine
         os.remove(private_key)
@@ -8770,8 +8776,6 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
            PKCS11 OpenSSL Engine with a specified object="""
         if not elf.ELF_TOOLS:
             self.skipTest('Python elftools not available')
-        softhsm2_util = bintool.Bintool.create('softhsm2_util')
-        self._CheckBintool(softhsm2_util)
 
         # Technically, if we get an mkimage from the distro built with engine
         # supported, instead of building it ourselves, and there's a pkcs11
@@ -8790,26 +8794,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.skipTest('PKCS11 engine setup not functional, '
                           'did you install libengine-pkcs11-openssl?')
 
-        prefix = "testFitSignPKCS11Object."
-        # Configure SoftHSMv2
-        data = tools.read_file(self.TestFile('fit/softhsm2.conf'))
-        softhsm2_conf = self._MakeInputFile(f'{prefix}softhsm2.conf', data)
-        softhsm2_tokens_dir = self._MakeInputDir(f'{prefix}softhsm2.tokens')
-
-        with open(softhsm2_conf, 'a') as f:
-            f.write(f'directories.tokendir = {softhsm2_tokens_dir}')
-
         # Generate pubkey DTB with random RSA4096 key
         _, _, private_key, pubkey_dtb = self._PrepareSignEnv()
 
-        with unittest.mock.patch.dict('os.environ',
-                                      {'SOFTHSM2_CONF': softhsm2_conf}):
-            softhsm2_util.run_cmd('--init-token', '--free', '--label',
-                                  'U-Boot prod token', '--pin', '1234',
-                                  '--so-pin', '222222')
-            softhsm2_util.run_cmd('--import', private_key, '--token',
-                                  'U-Boot prod token', '--label', 'prod',
-                                  '--id', '999999', '--pin', '1234')
+        softhsm2_conf = self._SetupSoftHSM('testFitSignPKCS11Object.',
+                                           pin='1234',
+                                           private_key=private_key,
+                                           pkey_label='prod')
 
         # Make sure the private key can only be accessed through the engine
         os.remove(private_key)

-- 
2.56.1

