Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA26606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Cbs5i/Zo;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=apH1xJ3+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94FBD40A89;
	Wed,  9 Dec 2026 16:59:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TI9rCxe5sEVU; Wed,  9 Dec 2026 16:59:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BDE3940659
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835583;
	b=HamaURQnYjwr2AjyzFxMrJxj/J6sZFYZAJtq1Vocda+NrixJOwpMXau90PWkFFT0vTcH
	 Ci+sZ6djtD9WZBlsxUIEJ9i2/57oxoz8h7MK4SrAY9evgN8R36X2tvTh87TMoNrWpkmTG
	 F2//cKToABdbOjzjBxfR19z1B7XTrGIIhsGx2oRvBUq7mPuTtu7p13gEFLchqrC3KbpaE
	 BPqouRQvNWO+MNsIVyEjuI5BYWExqNolZMGT2aYtVALoSw2+TmQW/w2gonSXGhNdnYT6s
	 5zZIqu3I6GUTWhavnpkldaL0LqT2uZp2iFsf/hssT7F958yIClyN8iVh0na4C8lgqYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yIf05HeaUof0i6abAiougmWDvcitQ+HRUfaVOdLO0O4=;
	b=gCEPpFZntVNvKYwsyob0eZFSibAIkvzu+athRLxkP378kQ1F7wpf+imRGOsJG9kZ4KzQ
	 pflJ0FBDT+EuMh0UVP2u+lq+xNa8EjZiqA7ApvFJ9JA8IHNdZBB4JNoR8yFpB9I5/xptM
	 SZddXsPelgOpCB33cEeGfLe9JD72L10EPP6KOxu6FdOr72/3wdcGMELz/eGrSU0yHSH+G
	 NmRio8dpa7pki5j2KfrMCTiLYFwczGTJbO9fb00ST6sKbcwaO3u+HkT24YriOK16sgE+Q
	 exGocOkbP7fWeDFQgMk+8svNa6llnJnWNTX2FLaGiP/qVUaFcsXqH7pK7N8cfg5/O4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=apH1xJ3+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835583;
	bh=yIf05HeaUof0i6abAiougmWDvcitQ+HRUfaVOdLO0O4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Cbs5i/ZoY5w+8LWZi/hYHpP4YirNF96wI71QDA/kNT9ZqW+jN0oWMYCH/T6Mgm7N6
	 gelMUpvoj33x+U5VSv2rgOn+OJ1av3lMhbEYJslCTFLW3v5BdDHiiabmjE5JsAt8Wq
	 MeOLXLNktEcW9IL0AFqv3Y6rjRAy5Zef/lVZ/HfswBFsF+Hv7jdkKkVm+tB3TNekls
	 BQl+dlML0rPgf/iTaIa0B5xiIYcSrCOQSzp0WG1YxhWcz83qMOz9uYYMBx2lYWH6fx
	 O0ANwuY8jCbAkCAleV0Tf58N6It/zgn6+wGoM/t8VqK4609JtkECNF3D51F7i/1qnh
	 qaaXIZ5msEMcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BDE3940659;
	Wed,  9 Dec 2026 16:59:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 069179E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E1408406F2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oK2Ej_xGwsxd for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB2D2405C8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:7ff8::bc0e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:7ff8::bc0e; helo=smtp-bc0e.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=apH1xJ3+
Received: from smtp-bc0e.mail.infomaniak.ch (smtp-bc0e.mail.infomaniak.ch
 [IPv6:2001:1600:19:7ff8::bc0e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB2D2405C8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:31 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2B91lg6z6tg;
 Wed,  9 Dec 2026 17:59:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835568;
 bh=yIf05HeaUof0i6abAiougmWDvcitQ+HRUfaVOdLO0O4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=apH1xJ3+pnNKPOisVrayjvr9RWhwWNcol/CmFNjpZqirLi5qbSeReP5dZtDAaNXKC
 djlaJSJJdfYzI3QtR1sqdE3hyU26VmuwdfqBz9BwJFwsUInP6tlYH/E1J+qgvcbfSu
 r+UqvCnfqR1Qoz159Ed8tGiricos1pTxj2VQsFYf0ogsIsQaqxpOmTaKCsbEzKmUrx
 Q6DQXgB33YcAzUDLHLkDLExkAWrYIt0R7Lska5RJNRjyCT40SwkUN10xqu1S7Jc6Um
 MoM9EQT6iAqolyquL13L3uVJrvdfiBesrCyfBfYJaeyUMayAWOhN2l91B7klAMRlM6
 xEa3kaJLqK9Ew==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2B74fyCzdmy; Wed,  9 Dec 2026 17:59:27 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:05 +0100
Subject: [PATCH v2 09/13] binman: test: add wrapper to generate a DTB with
 a pubkey
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-9-1063ff54c402@cherry.de>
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

In the next commits, more tests for signature verification will be added
and the creation of a simple DTB with a pubkey is repeated a lot.

To avoid checking whether a device tree does not already have a
signature node before running fdt_add_pubkey, simply use an empty DTB.

Move existing callers of fdt_add_pubkey to use this new wrapper.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 834275064743..cb0e99908640 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -138,6 +138,8 @@ WIN_CERT_TYPE_EFI_GUID = '4aafd29d-68df-49ee-8aa9-347d375665a7'
 # Empty capsule GUIDs
 EMPTY_CAPSULE_ACCEPT_GUID = '0c996046-bcc0-4d04-85ec-e1fcedf1c6f8'
 EMPTY_CAPSULE_REVERT_GUID = 'acd58b4b-c0e8-475f-99b5-6b3f7e07aaf0'
+# Empty DTB generated with echo -n '/dts-v1/; / {};' | dtc -I dts -O dtb | python -c 'import sys; print(sys.stdin.buffer.read())'
+EMPTY_DTB = b'\xd0\r\xfe\xed\x00\x00\x00H\x00\x00\x008\x00\x00\x00H\x00\x00\x00(\x00\x00\x00\x11\x00\x00\x00\x10\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x10\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x01\x00\x00\x00\x00\x00\x00\x00\x02\x00\x00\x00\t'
 
 class TestFunctional(unittest.TestCase):
     """Functional tests for binman
@@ -174,6 +176,7 @@ class TestFunctional(unittest.TestCase):
         TestFunctional._MakeInputFile('blobfile', BLOB_DATA)
         TestFunctional._MakeInputFile('me.bin', ME_DATA)
         TestFunctional._MakeInputFile('vga.bin', VGA_DATA)
+        TestFunctional._MakeInputFile('empty.dtb', EMPTY_DTB)
         cls._ResetDtbs()
 
         TestFunctional._MakeInputFile('u-boot-br.bin', PPC_MPC85XX_BR_DATA)
@@ -7018,6 +7021,16 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self._DoTestFile('mkimage/missing_multiple.dts', allow_missing=False)
         self.assertIn("not found in input path", str(e.exception))
 
+    def _PreparePubkeyDTB(self, keyname, keydir, algo, required, filename="pubkey"):
+        empty_dtb = os.path.join(self._indir, 'empty.dtb')
+        pubkey_dtb = tools.get_output_filename(f'{filename}.dtb')
+        shutil.copy(empty_dtb, pubkey_dtb)
+
+        tools.run('fdt_add_pubkey', '-a', algo, '-k', keydir,
+                  '-n', keyname, '-r', required, pubkey_dtb)
+
+        return pubkey_dtb
+
     def _PrepareSignEnv(self, dts='fit/sign.dts'):
         """Prepare sign environment
 
@@ -7034,7 +7047,6 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         data = self._DoReadFileRealDtb(dts)
         updated_fname = tools.get_output_filename('image-updated.bin')
         tools.write_file(updated_fname, data)
-        dtb = tools.get_output_filename('source.dtb')
         private_key = tools.get_output_filename('test_key.key')
         public_key = tools.get_output_filename('test_key.crt')
         fit = tools.get_output_filename('fit.fit')
@@ -7043,9 +7055,9 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         tools.run('openssl', 'req', '-batch' , '-newkey', 'rsa:4096',
                   '-sha256', '-new',  '-nodes',  '-x509', '-keyout',
                   private_key, '-out', public_key)
-        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', key_dir,
-                  '-n', 'test_key', '-r', 'conf', dtb)
 
+        dtb = self._PreparePubkeyDTB('test_key', key_dir, 'sha256,rsa4096',
+                                     'conf')
         return fit, updated_fname, private_key, dtb
 
     def testSignSimple(self):
@@ -8534,10 +8546,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature.props.get('value'))
 
         fit = tools.get_output_filename('fit.fit')
-        some_dtb = tools.get_output_filename('source.dtb')
-        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', self._indir,
-                  '-n', 'dev', '-r', 'conf', some_dtb)
-        self._CheckSign(fit, some_dtb, 'dev', 'conf')
+        pubkey_cnf_dtb = self._PreparePubkeyDTB('dev', self._indir,
+                                                'sha256,rsa4096', 'conf',
+                                                'pubkey-cnf')
+        self._CheckSign(fit, pubkey_cnf_dtb, 'dev', 'conf')
 
     def testFitSignEncryptEngine(self):
         """Test that FIT image binman is requested to sign with engine does not

-- 
2.56.1

