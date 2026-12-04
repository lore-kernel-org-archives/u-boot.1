Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAF3606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rxAEpuJZ;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=MmBsLcEc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D690740EB2;
	Fri,  4 Dec 2026 18:53:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QjyyJuQceXGq; Fri,  4 Dec 2026 18:53:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 24F8940ED1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796410414;
	b=aWMgGefDE5JjBit9ieOniFwBTPtozC6TN0cPTrrXCHVcS1azSXVprWnAnrb7AFXQkz+o
	 87GHotfMec7iipNN0uEMZdjyDNyi7TMHBOTmoZ+onjLacO/XkqObtaGYFYYRamZjywCQQ
	 rCPHs3cB/YjUR53JSB+wrMTt4sVVLsA1XS4Q3tP2pBy0e2y3K/xcPUgPjV4lcZa/t2kkt
	 riASWJfe5921B2PgcI93/pZ4Q98aQSjD1NhMYlQUov7cmmKPUfHWV7Ubs3THVTrbqz6BL
	 LwQ+JT/Y8AVRXjGvMXI/rZDx8ojgqXHKmB5aaYLdreUn10hZrKRy5QI4G+DdDw1abpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796410414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QDlUVxDAKdsuhOKyW1GRDpSPyrsevxqSBXNnsiNbuwk=;
	b=Sfa+fguX+2Hg5siniPBFwTG7R4ohJrphHMDOKp6uJ12KDChIAfForm+uBbQkZL4r5YHv
	 9UMVCMRwguNKOl6I/3K4all1rHax8oaeQBT0qAEATL9gJdDFUd/jyU0vP6rqXNRlFnAJr
	 fyY/iV43pSAZ45zbQUPupYz0edgHGv+tFp0vFlGWAPEzkOc0CAMSmB4zL+E/n+pAC/pd8
	 EYJX5a/BxaJsNCpaW3L0kGdWXmEhti64/f/tiGdopwhmzAzEfE6SCXyfdbVFu5Y/LTSB8
	 augGwvMU4D4T99t/WABIEiYDNUhSo6ktgfrPzCZgK7oZVvm7GaC9I31C1mrmz0layKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796410414;
	bh=QDlUVxDAKdsuhOKyW1GRDpSPyrsevxqSBXNnsiNbuwk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rxAEpuJZ3jB2+vbZNv/Sp+SdBYKyEnIAMPznh8JTVXe/3D8ZF/v/DNsHklT7kYRxk
	 eXu6OiU9A2ABIoGkX4ArtZvjw04UiLuUsnCfB3MoXlsidnF/2hKTh0RIeUscoptRd0
	 UBDgwzEm1nNPQFBivMTsNe49y5Kg494zxOCG0kBPx70AmoZa1iOwXx2gmJB8Xp3iKd
	 OLAyXemjn2THVm06Ew8ybBuxv60PVF+V25TeuiiX8wjCfQBEb4HWxcsJcXBdf7QNuE
	 TEgIwha6AIXfYshH9XvM6RP8O//mvpCZp7hsifD2B/guHHoq/g7MgdTl4XrdpUDkqB
	 6XEncVyppcilQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24F8940ED1;
	Fri,  4 Dec 2026 18:53:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 26DF1158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 05CE981FEF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 83GCCx8-Evr7 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:53:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DDE8381F7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=84.16.66.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=84.16.66.172;
 helo=smtp-42ac.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=MmBsLcEc
Received: from smtp-42ac.mail.infomaniak.ch (smtp-42ac.mail.infomaniak.ch
 [84.16.66.172])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DDE8381F7E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:23 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh0xs5CjfzJg8;
 Fri,  4 Dec 2026 19:53:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796410401;
 bh=QDlUVxDAKdsuhOKyW1GRDpSPyrsevxqSBXNnsiNbuwk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=MmBsLcEc13es8rrSvN1fzFCqXKYe/HRCrq1rORzMnhvHenuaLwXrNOfWnRTuSGBwQ
 o6CrqXhOuj2yuYFVkdHPmnDypM4C3fdIqpih+Qc+8MBkDRxwjjILCdCb6QRVBQ7N3X
 8LlwM4yYn193410uVP1iija5k67i4hebxP/FcqjBTHcZOSfWDsHMWugCQMMWVbM9SW
 S0Ys/Jgl1IlfKUPSnjcgV+MFHufA6qDtHQRYivjiAtYD1niO8BhKH0EATofFR08f9s
 bxi/7VTRk1NI/UBtATODbPkne4nUtG6K94+LVUqtKUEDXbubTemhheq24eEo10AR3p
 HKmK9hn5jWgQg==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh0xr0rSKzvLf; Fri,  4 Dec 2026 19:53:20 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 19:53:02 +0100
Subject: [PATCH v2 5/5] binman: test: mkimage without engine support must
 fail when requested to use one
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-openssl-no-engine-v2-5-b93d0d3f1986@cherry.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
In-Reply-To: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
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

