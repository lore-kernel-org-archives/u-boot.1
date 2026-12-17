Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65497606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fzKvf7mn;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=QTrtoUho
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4141F41160;
	Thu, 17 Dec 2026 17:41:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cu5YB1B1V0c0; Thu, 17 Dec 2026 17:41:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7AB1641158
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529266;
	b=E7JdwhUQ2rtaVh7fWipmLxW/rJ5JacD6WhEOih/zVwPvInX3LESj2SycmFmK2kkVZIU7
	 SnmxsxfQcRpMKgnz48tHz78lHsfmcSpl3bIIKVyQJWMzSFqD8RTE2JxXS//63THftqpob
	 CROWYyWqpLeuohuJ5v2LHg+dn4ZfdpyIIy8no8ANmHQcnaR8JLXjhxrnpH6UNdDtsYufU
	 ZjEQstgTLV5yof0sw0G66hpOJVSxJfUhNmA5y0Oy7mSM4+gD2HTnMatbVjSb0bK8Il8QV
	 n7evRyHOOqqzlXVXeZxDWfFckARDXOrKNnzCE4TmJ2OExBcZ/NlVMuPenI79LgiI8dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529266;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Kuo2lnpzkee/L6tE3hzVpGgpoNLNAOb1ogkdF4Nr0Jc=;
	b=Summfq8CJSOMVChrr8TY0lliTPyYFO402dXOh0mJkQEiYfX1szRAasE5ygSZRbXrlI0/
	 nt3FmZESBm+oa1oKfn7+f8opMAQaSvqYGuWxQOKU419J7DwcaqHEgZHzPW6bnQgQZPiPn
	 nSHBuBx7chCzZN7MacMUeMbBIhjcG0H/1bulbBPBZkhKeUQF+mh4f3Pp2dcoRhobDwHn8
	 VRTkSu6A2MwV/rFmHmVhV3KyqMhja1cBgwhkmM3pB9ZpANbR6QrZ4h8e9RjY/tSrCykag
	 Ei5NR8HQkAlTHWNCMXNqpc62yoqUXsZ2GK9emoubPlJG57n9+bkjWWZlWcAHhZnezdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=QTrtoUho;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529266;
	bh=Kuo2lnpzkee/L6tE3hzVpGgpoNLNAOb1ogkdF4Nr0Jc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fzKvf7mnfsxJLI5jpCOio19ixAkxORdEQ+wIeCzcJ89J/RFfMP6CSFxyZz61a+yEj
	 yPnqBY23DW0vChuYKl99UbdbeR0KYkLSuxSdcTCAoX+lZd3ib+wOBzCBH3tqftOnk9
	 fHjUld2GFbyBO4ziwwlRCKyXVOWJloG4PO0rfa9/hiVQL+kbnV9EKEggo5vT3t2rbe
	 1JgKQEk/FMMOcdEYrDTk0CNsEFeyxev7V830m+TqRTcRSjGTQjHn2zLEDdXz6Agkei
	 rMqQQc3r4/8WuVRtmWzpGWwBwgwrble6UNtbCsAIbk+lL3NkauYyiv8I/EIJ423h35
	 qGV64Vr46WlJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7AB1641158;
	Thu, 17 Dec 2026 17:41:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 78F9D105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:41:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5E24841103
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:41:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TLXMkgq5wU66 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:41:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C0E1410DF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.125.25.9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.9;
 helo=smtp-1909.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=QTrtoUho
Received: from smtp-1909.mail.infomaniak.ch (smtp-1909.mail.infomaniak.ch
 [185.125.25.9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2C0E1410DF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:58 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch
 [10.4.36.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqykJ6DZmzBf;
 Thu, 17 Dec 2026 18:40:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797529256;
 bh=Kuo2lnpzkee/L6tE3hzVpGgpoNLNAOb1ogkdF4Nr0Jc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=QTrtoUhoIHQV4w7hcRLiKqun3Bik9bYpJ92tizzgXGY8HemII/QddJ3gXcRKzloe0
 auDp+70etsOjtcx3HawWYCSz45K/m1U7e9wedUob/oVzuKbzdlNENhE9WUkoKblLja
 i7qebTmV2MejMSj68M6zfiX/+BRrsx36vyayBv1CimWBFX7fz5iAZ05TeBZeBvLea8
 GaNxIgt6RT1bpwL3iyUy5nnSQhQmEq+VQK7Qw3bR9KSXnwCP+6TJUxD/Hv0GfyBREx
 7YQxkOeW2M0num6jL0aLzF1B21glLiQ3zRim1t0yAvWbLQS9Z6q8zRCsNayogj646p
 ivbWJKX34rdOQ==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jqykH2w9SzdpV; Thu, 17 Dec 2026 18:40:55 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 17 Dec 2026 18:40:31 +0100
Subject: [PATCH next RFC 6/7] binman: test: test signing FIT with OpenSSL
 providers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-openssl-providers-v1-6-c507643fc201@cherry.de>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

Add tests that sign a FIT with an OpenSSL provider and verify the
signature with fit_check_sign.

For a simple RSA OpenSSL provider, a dummy provider with a hardcoded RSA
4096 private key is made available. It can only be selected if the
provider is detected by OpenSSL, which works by setting the
OPENSSL_MODULES environment variable.

For a simple PKCS11 provider, SoftHSMv2 is used, which allows to do
PKCS11 without specific hardware. The keypairs and tokens are generated
on the fly.

The provider URI is provided via the keydir entry_arg which follows what
would be done by the root Makefile when passing KEYDIR.

We need the pkcs11 provider brought by pkcs11-provider package on
Ubuntu, it'll be added to the Dockerfile in a later commit. If the
OpenSSL PKCS11 provider setup is improper, we skip instead of failing.

The binman tests currently don't exercise the certificate coming from
the provider as I don't know how we could differentiate a public key
gotten directly from the provider, or derived from a certificate gotten
from the provider.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py                              | 174 +++++++++++++++++++++
 tools/binman/test/fit/openssl_provider.conf        |  15 ++
 tools/binman/test/fit/openssl_provider_dummy.conf  |  16 ++
 tools/binman/test/fit/signature_provider.dts       |  98 ++++++++++++
 .../binman/test/fit/signature_provider_pkcs11.dts  |  98 ++++++++++++
 5 files changed, 401 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index cc6388707106..5dd30c043820 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8876,6 +8876,180 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
                       '-k', 'pkcs11:object=prod')
         self._CheckSign(fit, some_dtb, 'test_key', 'conf')
 
+    def testFitSignProviderSimple(self):
+        """Test that image with FIT and signature nodes can be signed with an
+           OpenSSL Provider"""
+        if not elf.ELF_TOOLS:
+            self.skipTest('Python elftools not available')
+        openssl = bintool.Bintool.create('openssl')
+        self._CheckBintool(openssl)
+        try:
+            openssl.run_cmd('list', '-providers')
+        except ValueError:
+            self.skipTest('OpenSSL does not support providers')
+        entry_args = {
+            'of-list': 'test-fdt1',
+            'default-dt': 'test-fdt1',
+            'atf-bl31-path': 'bl31.elf',
+            'keydir': 'dummy-provider:'
+        }
+
+        data = tools.read_file(self.TestFile('fit/dummy-rsa4096.crt'))
+        self._MakeInputFile('rsa.crt', data)
+
+        test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
+        ossl_providers_path = TestFunctional._elf_testdir
+        # Make OpenSSL find our dummy-provider provider
+        ossl_conf = self.TestFile('fit/openssl_provider_dummy.conf')
+        with unittest.mock.patch.dict('os.environ',
+                                      {'OPENSSL_CONF': ossl_conf,
+                                       'OPENSSL_MODULES': ossl_providers_path}):
+            data = self._DoReadFileDtb(
+                'fit/signature_provider.dts',
+                entry_args=entry_args,
+                extra_indirs=[test_subdir])[0]
+
+        dtb = fdt.Fdt.FromData(data)
+        dtb.Scan()
+
+        path = '/configurations/conf-uboot-1'
+        conf = dtb.GetNode(path)
+        self.assertIsNotNone(conf, f"{path} node not found")
+        signature = conf.FindNode('signature')
+        self.assertIsNotNone(signature, f"{path}/signature node not found")
+        self.assertIsNotNone(signature.props.get('value'),
+                             f"'value' property not found in node {path}/signature")
+
+        path = '/images'
+        images = dtb.GetNode(path)
+        self.assertIsNotNone(images, f"{path} node not found")
+        for subnode in images.subnodes:
+            signature = subnode.FindNode('signature')
+            self.assertIsNotNone(signature,
+                                 f"{subnode.path}/signature not found")
+            self.assertIsNotNone(signature.props.get('value'),
+                                 f"'value' property not found in node {subnode.path}/signature")
+
+        fit = tools.get_output_filename('fit.fit')
+        pubkey_cnf_dtb = self._PreparePubkeyDTB('rsa', self._indir,
+                                                'sha256,rsa4096', 'conf',
+                                                'pubkey-cnf')
+        self._CheckSign(fit, pubkey_cnf_dtb, 'rsa', 'conf')
+        pubkey_img_dtb = self._PreparePubkeyDTB('rsa', self._indir,
+                                                'sha256,rsa4096', 'image',
+                                                'pubkey-img')
+        self._CheckSign(fit, pubkey_img_dtb, 'rsa', 'image')
+
+    def _testFitSignPKCS11Provider(self, prefix, entry_keydir, pkey_label):
+        """Test that image with FIT and signature nodes can be signed with a PKCS11 OpenSSL Provider
+
+        Args:
+            prefix: unique identifier across binman test suite, (typically name
+                    of the function caller),
+            entry_keydir: PKCS11 URI as passed to mkimage -k,
+            pkey_label: label of the PKCS11 object,
+        """
+        if not elf.ELF_TOOLS:
+            self.skipTest('Python elftools not available')
+
+        openssl = bintool.Bintool.create('openssl')
+        self._CheckBintool(openssl)
+        try:
+            openssl.run_cmd('list', '-providers')
+        except ValueError:
+            self.skipTest('OpenSSL does not support providers')
+        try:
+            openssl.run_cmd('list', '-providers', '-provider', 'pkcs11')
+        except ValueError:
+            self.skipTest('PKCS11 provider setup not functional, '
+                          'did you install pkcs11-provider?')
+
+        # Generate pubkey DTB with random RSA4096 key
+        _, _, private_key, pubkey_dtb = self._PrepareSignEnv()
+
+        softhsm2_conf = self._SetupSoftHSM(prefix,
+                                           pin='1111',
+                                           private_key=private_key,
+                                           pkey_label=pkey_label)
+
+        # Make sure the private key can only be accessed through the engine
+        os.remove(private_key)
+
+        entry_args = {
+            'of-list': 'test-fdt1',
+            'default-dt': 'test-fdt1',
+            'atf-bl31-path': 'bl31.elf',
+            'keydir': entry_keydir
+        }
+
+        test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
+
+        # Make OpenSSL use softhsm2 provider
+        ossl_conf = self.TestFile('fit/openssl_provider.conf')
+        with unittest.mock.patch.dict('os.environ',
+                                      {'OPENSSL_CONF': ossl_conf,
+                                       'SOFTHSM2_CONF': softhsm2_conf}):
+            data = self._DoReadFileDtb(
+                'fit/signature_provider_pkcs11.dts',
+                entry_args=entry_args,
+                extra_indirs=[test_subdir])[0]
+
+        dtb = fdt.Fdt.FromData(data)
+        dtb.Scan()
+
+        path = '/configurations/conf-uboot-1'
+        conf = dtb.GetNode(path)
+        self.assertIsNotNone(conf, f"{path} node not found")
+        signature = conf.FindNode('signature')
+        self.assertIsNotNone(signature, f"{path}/signature node not found")
+        self.assertIsNotNone(signature.props.get('value'),
+                             f"'value' property not found in node {path}/signature")
+
+        path = '/images'
+        images = dtb.GetNode(path)
+        self.assertIsNotNone(images, f"{path} node not found")
+        for subnode in images.subnodes:
+            signature = subnode.FindNode('signature')
+            self.assertIsNotNone(signature,
+                                 f"{subnode.path}/signature node not found")
+            self.assertIsNotNone(signature.props.get('value'),
+                                 f"'value' property not found in node {subnode.path}/signature")
+
+        fit = tools.get_output_filename('fit.fit')
+        self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
+
+        keydir = os.path.dirname(pubkey_dtb)
+        pubkey_img_dtb = self._PreparePubkeyDTB('test_key', keydir,
+                                                'sha256,rsa4096', 'image',
+                                                'pubkey-img')
+        self._CheckSign(fit, pubkey_img_dtb, 'test_key', 'image')
+
+        # Exercise public key only stored in provider by removing it and
+        # regenerating the DTB storing the public key with fdt_add_pubkey.
+        # The new DTB must verify the FIT signed previously with the matching
+        # private key.
+        public_key = os.path.join(keydir, 'test_key.crt')
+        os.remove(public_key)
+
+        with unittest.mock.patch.dict('os.environ',
+                                      {'OPENSSL_CONF': ossl_conf,
+                                       'SOFTHSM2_CONF': softhsm2_conf}):
+            pubkey_cnf_dtb = self._PreparePubkeyDTB('test_key', entry_keydir,
+                                                    'sha256,rsa4096', 'conf')
+        self._CheckSign(fit, pubkey_cnf_dtb, 'test_key', 'conf')
+
+    def testFitSignPKCS11ProviderSimple(self):
+        """Test that image with FIT and signature nodes can be signed with a
+           PKCS11 OpenSSL Provider"""
+        self._testFitSignPKCS11Provider('testFitSignPKCS11ProviderSimple.',
+                                        'pkcs11:', 'test_key')
+
+    def testFitSignPKCS11ProviderObject(self):
+        """Test that image with FIT and signature nodes can be signed with a
+           PKCS11 OpenSSL Provider with a specified object="""
+        self._testFitSignPKCS11Provider('testFitSignPKCS11ProviderObject.',
+                                        'pkcs11:object=prod', 'prod')
+
     def testFitSignKeyNotFound(self):
         """Test that missing keys raise an error"""
         if not elf.ELF_TOOLS:
diff --git a/tools/binman/test/fit/openssl_provider.conf b/tools/binman/test/fit/openssl_provider.conf
new file mode 100644
index 000000000000..2ed1cc79b21a
--- /dev/null
+++ b/tools/binman/test/fit/openssl_provider.conf
@@ -0,0 +1,15 @@
+openssl_conf = openssl_init
+
+[openssl_init]
+providers = providers_section
+
+[providers_section]
+default = default_provider
+pkcs11 = pkcs11_provider
+
+[default_provider]
+activate = 1
+
+[pkcs11_provider]
+activate = 1
+pkcs11-module-token-pin = 1111
diff --git a/tools/binman/test/fit/openssl_provider_dummy.conf b/tools/binman/test/fit/openssl_provider_dummy.conf
new file mode 100644
index 000000000000..4a43d469a8aa
--- /dev/null
+++ b/tools/binman/test/fit/openssl_provider_dummy.conf
@@ -0,0 +1,16 @@
+openssl_conf = openssl_init
+
+[openssl_init]
+providers = providers_section
+
+[providers_section]
+default = default_provider
+dummy-provider = dummy_provider
+
+[default_provider]
+activate = 1
+
+[dummy_provider]
+# module = /path/to/binman/test/dummy-provider.so
+# or OPENSSL_MODULES=/path/to/binman/test/ in your env
+activate = 1
diff --git a/tools/binman/test/fit/signature_provider.dts b/tools/binman/test/fit/signature_provider.dts
new file mode 100644
index 000000000000..83e886ba165a
--- /dev/null
+++ b/tools/binman/test/fit/signature_provider.dts
@@ -0,0 +1,98 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		fit {
+			description = "test desc";
+			#address-cells = <1>;
+			fit,fdt-list = "of-list";
+			fit,sign;
+
+			images {
+				u-boot {
+					description = "test u-boot";
+					type = "standalone";
+					arch = "arm64";
+					os = "u-boot";
+					compression = "none";
+					load = <0x00002000>;
+					entry = <0x00002000>;
+
+					u-boot-nodtb {
+					};
+
+					hash {
+						algo = "sha256";
+					};
+
+					signature {
+						algo = "sha256,rsa4096";
+						key-name-hint = "rsa";
+					};
+				};
+				@atf-SEQ {
+					fit,operation = "split-elf";
+					description = "test tf-a";
+					type = "firmware";
+					arch = "arm64";
+					os = "arm-trusted-firmware";
+					compression = "none";
+					fit,load;
+					fit,entry;
+					fit,data;
+
+					atf-bl31 {
+					};
+
+					hash {
+						algo = "sha256";
+					};
+
+					signature {
+						algo = "sha256,rsa4096";
+						key-name-hint = "rsa";
+					};
+				};
+				@fdt-SEQ {
+					description = "test fdt";
+					type = "flat_dt";
+					compression = "none";
+
+					hash {
+						algo = "sha256";
+					};
+
+					signature {
+						algo = "sha256,rsa4096";
+						key-name-hint = "rsa";
+					};
+				};
+			};
+
+			configurations {
+				default = "@conf-uboot-DEFAULT-SEQ";
+				@conf-uboot-SEQ {
+					description = "uboot config";
+					fdt = "fdt-SEQ";
+					fit,firmware = "u-boot";
+					fit,loadables;
+
+					hash {
+						algo = "sha256";
+					};
+
+					signature {
+						algo = "sha256,rsa4096";
+						key-name-hint = "rsa";
+						sign-images = "firmware", "loadables", "fdt";
+					};
+				};
+			};
+		};
+	};
+};
diff --git a/tools/binman/test/fit/signature_provider_pkcs11.dts b/tools/binman/test/fit/signature_provider_pkcs11.dts
new file mode 100644
index 000000000000..2fac8297b3cf
--- /dev/null
+++ b/tools/binman/test/fit/signature_provider_pkcs11.dts
@@ -0,0 +1,98 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		fit {
+			description = "test desc";
+			#address-cells = <1>;
+			fit,fdt-list = "of-list";
+			fit,sign;
+
+			images {
+				u-boot {
+					description = "test u-boot";
+					type = "standalone";
+					arch = "arm64";
+					os = "u-boot";
+					compression = "none";
+					load = <0x00002000>;
+					entry = <0x00002000>;
+
+					u-boot-nodtb {
+					};
+
+					hash {
+						algo = "sha256";
+					};
+
+					signature {
+						algo = "sha256,rsa4096";
+						key-name-hint = "test_key";
+					};
+				};
+				@atf-SEQ {
+					fit,operation = "split-elf";
+					description = "test tf-a";
+					type = "firmware";
+					arch = "arm64";
+					os = "arm-trusted-firmware";
+					compression = "none";
+					fit,load;
+					fit,entry;
+					fit,data;
+
+					atf-bl31 {
+					};
+
+					hash {
+						algo = "sha256";
+					};
+
+					signature {
+						algo = "sha256,rsa4096";
+						key-name-hint = "test_key";
+					};
+				};
+				@fdt-SEQ {
+					description = "test fdt";
+					type = "flat_dt";
+					compression = "none";
+
+					hash {
+						algo = "sha256";
+					};
+
+					signature {
+						algo = "sha256,rsa4096";
+						key-name-hint = "test_key";
+					};
+				};
+			};
+
+			configurations {
+				default = "@conf-uboot-DEFAULT-SEQ";
+				@conf-uboot-SEQ {
+					description = "uboot config";
+					fdt = "fdt-SEQ";
+					fit,firmware = "u-boot";
+					fit,loadables;
+
+					hash {
+						algo = "sha256";
+					};
+
+					signature {
+						algo = "sha256,rsa4096";
+						key-name-hint = "test_key";
+						sign-images = "firmware", "loadables", "fdt";
+					};
+				};
+			};
+		};
+	};
+};

-- 
2.56.1

