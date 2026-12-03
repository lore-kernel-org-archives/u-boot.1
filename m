Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C83C606A337
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 09:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XLknFsPP;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=dMme1em3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4515E86342;
	Thu,  3 Dec 2026 09:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7_Ld_AzAjDIX; Thu,  3 Dec 2026 09:57:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71C8485E96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796291841;
	b=KjaHL3xJN9v96ZD42cakxymrtcnDurK7EAz/wCrWj4IMI/jjNYvfgBYeS/kG9HBSzXOG
	 MPeFUcjrTgoe0oH8YNpmdSS61DNta6JntFmo6diZ9J1CWJ1uyP5g57Bis2il2EJ8NVVWM
	 O+l9Zf64zyVUBihK89dkN6j407kkg9RFbmmlFDsfJEBxA2RX6ScqGZv+Ht8O2jmeqP6KX
	 vTwGnAuJ0ob8nHCt+5gpuGlRcU0e3xWB+DY8XwnbI4WOy9sY8ISp6tAv5u4ceWW4G9G1n
	 c4bSrO/9mF1dPFDq/+C2tGjfVbJruBf3BFVVqc0V2N9mrnU3JuLElt9Og9FtJdKvWHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796291841;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QDlUVxDAKdsuhOKyW1GRDpSPyrsevxqSBXNnsiNbuwk=;
	b=sbhnP2jVp9A7IHv1f+ntOM8haXqO9ksVIRb9TuOzUJ2DHUn1Pm4I5ov0fFARFYx1wqK4
	 WjKUL/UXan2YeUuYzTfGbStLfopEVXptvYVCdYZEWS9telO4b7YrdxiNrLfXwwNLoXF3N
	 SUSzMjaNqopC+3qIJLW/GIc/3o/35/xx4GTDyAi0skJENaF647wtXLeLbVp5rP/lKByu6
	 nLgtdOxyxlfvco/M+MqbjGU3d+Blv9pZBE0I9KMVODYpHgQKVILdaRZZrU/KrbeKRJsJJ
	 fGfL6A10oDAsGHXDIEtwI7bSxvagOTi61ttvqJWNHu2ZbRnd/m7Pk4QB6O7M2HgP11w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=dMme1em3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796291841;
	bh=QDlUVxDAKdsuhOKyW1GRDpSPyrsevxqSBXNnsiNbuwk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XLknFsPP5qtSfNaF5olfQpUn/qQSjZaIdSTjMgffN9t0vMPNKcJ04n392tOtEkUME
	 0ftXvekjRSwIsErdE1BI8JTNCqIAtAFqrpR5dKrqFfhNVrTYManV727ssQif+yI8io
	 jDVDnLtEG1aM9e7YYZsntUa0fgFlGHvWHlKL93yVHSnqYrFMzIFnEOl0t1xKUyaBcF
	 enDOHonirAflUfUFnpnDFTYnqavq86/1PTXYpKWWfPZXdafXwFsZugQ9AtSHGxECXi
	 LyN2llpOT8DjjSb/xq5vmkNaEqq46BxmxH6+Gz1Nh2q2WfP3EBbxBo366qacooz5zo
	 ahFlfjTvHK+Kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71C8485E96;
	Thu,  3 Dec 2026 09:57:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4558D3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2B52085EBE
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IPyW4DxCtWS0 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 09:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 54F9185EB4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=84.16.66.170
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=84.16.66.170;
 helo=smtp-42aa.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=dMme1em3
Received: from smtp-42aa.mail.infomaniak.ch (smtp-42aa.mail.infomaniak.ch
 [84.16.66.170])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 54F9185EB4
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:17 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jg95m1C5rzhcb;
 Thu,  3 Dec 2026 10:57:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796291835;
 bh=QDlUVxDAKdsuhOKyW1GRDpSPyrsevxqSBXNnsiNbuwk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=dMme1em30zW54gqVWyYcPsuSg6FfO7g9LjtK8Se4bVvp9JhCYKrq2yc+cZ/Q23qJk
 ojeBRE0JLGkUAEO2cSmbZSd8mIgWQ1vpKgBhWLF6V84gCmb3Sr2MrkIeInWsJCT7UR
 9VwW/xDkOM4bGJzpxGg9DBtbRCyiw/ryxv6VxMYNxXkm+k12l+rJdmnSpp80h/03GB
 lnsUDxCuYKiNWIyhVLXFUPAKiXxDucR60stXsiwVPAoA1tGdeKfV9KINQP41mEszGZ
 ur7cdKFn7WORkGsuCBYEwoJAD5iX31csxf7Pgi+LaCdjAjaEMndqIgAGgh6oJ1XrYz
 fgayFSjYkZUTg==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jg95k4Zw8zVMm; Thu,  3 Dec 2026 10:57:14 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 10:56:52 +0100
Subject: [PATCH 4/4] binman: test: mkimage without engine support must fail
 when requested to use one
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-openssl-no-engine-v1-4-bf7928ad90ac@cherry.de>
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
In-Reply-To: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
To: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org
Cc: Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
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

Add a test to make sure mkimage -N engine will fail whenever mkimage is
built without OpenSSL engine support as we do not want to be able to
silently fallback to a local key when an engine is requested.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 73551929bc84..14d44091d97c 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8520,6 +8520,50 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         tools.run('fit_check_sign', '-k', some_dtb,
                   '-f', tools.get_output_filename('fit.fit'))
 
+    def testFitSignEngineNotSupp(self):
+        """Test that attempting to sign an image with FIT with an OpenSSL Engine
+        fails when engines aren't supported
+
+        This is one way to exercise mkimage -N engine when mkimage is built
+        without engine support.
+        """
+        if not elf.ELF_TOOLS:
+            self.skipTest('Python elftools not available')
+
+        ossl_engines_path = TestFunctional._elf_testdir
+        try:
+            tools.run(ossl_engines_path + '/openssl-engine-supported')
+        except ValueError:
+            # We are expecting this to fail
+            pass
+        else:
+            self.skipTest('OpenSSL supports engines')
+
+        entry_args = {
+            'of-list': 'test-fdt1',
+            'default-dt': 'test-fdt1',
+            'atf-bl31-path': 'bl31.elf',
+        }
+
+        x509_pubkey = 'fit/dummy-rsa4096.crt'
+        data = tools.read_file(self.TestFile(x509_pubkey))
+        self._MakeInputFile('dev.crt', data)
+
+        test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
+        # Make OpenSSL find our dummy-rsa-engine engine
+        with unittest.mock.patch.dict('os.environ',
+                                      {'OPENSSL_ENGINES': ossl_engines_path}), \
+             self.assertRaises(ValueError,
+                               msg="_DoReadFileDtb didn't raise ValueError") as cm:
+            data = self._DoReadFileDtb(
+                'fit/signature_engine.dts',
+                entry_args=entry_args,
+                extra_indirs=[test_subdir])[0]
+
+        self.assertRegex(str(cm.exception),
+                         r".*rsa-sign compiled without engine support.*",
+                         "_DoReadFileDtb raised an exception with unexpected text")
+
     def testFitSignEncryptEngine(self):
         """Test that FIT image binman is requested to sign with engine does not
            request to encrypt as well"""

-- 
2.56.1

