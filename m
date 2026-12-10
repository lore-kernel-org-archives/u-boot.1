Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62065606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 21:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ofq7Ujwu;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=B8BL/FD3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D44160B27;
	Thu, 10 Dec 2026 21:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4i6LQHg1T0Cs; Thu, 10 Dec 2026 21:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7531460B79
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796939686;
	b=CqLgZ5k6OvUmosM2cYBU7TPoJPAH3Jdn08SPM5wWAVOJZYBPcyyW/AuzVE2izUc7Eaam
	 85J3TrIVYIVfFbF2A/T1dMSquJmb3WXi23VAV/POMAtZ8h3Ww7S0iorX9B2JJ6F3Wd3ib
	 IJHIDcu+C6W427pWQbHRhrxhMOfuN/BQnCdJjdBtVOBUTc499mErpgoqboVC0hmmCQ9i3
	 NvDrR0vBk3U/hB4JFP2OcdLhT6Rm2TiBXDpL59qqzne1vut8nZwq7HW9mk7c6vlIF1Bcj
	 CxFUd1LZ/wtnn2HZ+1fwLcJmqInPRsN6xx68yMfMW6biQ2Vz+EBTH2iuT/xmM64fbQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796939686;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MceKh3dTZYUP3NjyLASXgBmyHf/xaFSrIJojZ+fRIUo=;
	b=fz4MAEJhvv9ga4CsQIRP7Me2mI/L3IuVRr9WMacF4pTm3MCueoKPUcizphTt2MTzBQqW
	 yCY5a7AEwwx2RvFikGS8zgMBhiVoozB8aquzAMTcVBWwa3qTQLIv/3Lqp1qttEf5zRf0g
	 kMceXsEB5+FhY/mk6pybzT/6gZy1y4qeznJ/32BJTK4YOnkIbuSdaFDVsPV/hOQbG+mZH
	 9siXfgE1beSTL1/QuiSKDD0pUIcrU79kwirFBb5GNv50n9vmITxuUhnOhRuZk6PhP/G7l
	 X2nNcbdp05tXQYvyrzxCUYIZ7GzExG2meifgbMa55zyQyJTJT1pf72sLPysA/SSSlbg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b="B8BL/FD3";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796939686;
	bh=MceKh3dTZYUP3NjyLASXgBmyHf/xaFSrIJojZ+fRIUo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ofq7UjwuXHUIw3Fa3l8IcNHH0nMFRGf8jXqIDZCsHaCyrhjj7wKpbLaWLjHAmlfqP
	 LNyrg3K+YhItYTYd4E5T0yAz+4chIztOt3rPenxHpMovlTYxh14HFPmxZJ8iLZJC8j
	 vJfVaQAcSLlZMDqmZLIlsB0SxGdq7oHG6dUZIty2QkSVGZr+6tKsPnd9COD82zYeC6
	 3KTe8cx4Mk9ipYns9roAjZBKgjTH6wzWNsVFP0U1fD+xyz4+s9D7vrFF1ab3nSTEtH
	 xszFprJM47KqBBDIQpFPKLMdn0xXKCvD1MNde8zVJvyGvWDXxqLP9TPoFV5fH2tBlz
	 Y5k1kV2obL9bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7531460B79;
	Thu, 10 Dec 2026 21:54:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 13667426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0576D60B51
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pIjXesznyHkb for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 21:54:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A850C60AA4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:b8b8::190b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:b8b8::190b; helo=smtp-190b.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=B8BL/FD3
Received: from smtp-190b.mail.infomaniak.ch (smtp-190b.mail.infomaniak.ch
 [IPv6:2001:1600:19:b8b8::190b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A850C60AA4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:39 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlmhF124kzfcm;
 Thu, 10 Dec 2026 22:54:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796939676;
 bh=MceKh3dTZYUP3NjyLASXgBmyHf/xaFSrIJojZ+fRIUo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=B8BL/FD3fEcjN5ApWfqp86PqZ2y9vr0C7r1vSC6MFozCBAVUIUxfXAQ0hQZHJY2Mq
 rZ/rvTsBJAB9iEpL8RKWg8FjlxZJEBNu3t7nWE6ltPtGy6G30yOnTYeWj2s3SjI81E
 OJTSEXdST/Nihj+xWCfigzYe+KcyAwafTMsswhiDn1yVJi+xayYB+XD3EV2HL4LCFl
 bmoo0ODU2TPHP0leXjclnL0zgvCvl0BEKvriUHTc2cqOOlv8pH7KGzHTAph+NImkhy
 TDwP3Wlzn+2R2D6KkZltnaHPeg/My3xHY/f4B6DGDuo7EhqJwsW7xQAYUHR+FHtzGO
 hviG8XsAxJ8nA==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlmhC5G7PzZ8F; Thu, 10 Dec 2026 22:54:35 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 10 Dec 2026 22:54:23 +0100
Subject: [PATCH v3 5/5] binman: test: mkimage without engine support must
 fail when requested to use one
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-openssl-no-engine-v3-5-8c7778864ed3@cherry.de>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
In-Reply-To: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 tools/binman/ftest.py | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 73551929bc84..339cfee1e680 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8520,6 +8520,48 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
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
+        data = tools.read_file(self.TestFile('fit/dummy-rsa4096.crt'))
+        self._MakeInputFile('dev.crt', data)
+
+        test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
+        # Make OpenSSL find our dummy-rsa-engine engine
+        with unittest.mock.patch.dict('os.environ',
+                                      {'OPENSSL_ENGINES': ossl_engines_path}), \
+                self.assertRaises(ValueError,
+                                  msg="_DoReadFileDtb didn't raise ValueError") as cm:
+            self._DoReadFileDtb('fit/signature_engine.dts',
+                                entry_args=entry_args,
+                                extra_indirs=[test_subdir])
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

