Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B35E606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wgo0rLGk;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=WP2GjCYI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6823F61B84;
	Thu,  3 Dec 2026 14:04:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iVKJASXAbfbD; Thu,  3 Dec 2026 14:04:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7558E61B68
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306669;
	b=TxGDbhOlHlrDUsWW0IQZGEJLDR0LHaAPxkWrAvbUMejrWN9E+1AfVT9a42pRTqj61FqW
	 6s5syAi+T2/B0MeAk0zPc5ccij9I2RjCvnfyP4vFU1VvC6ZFcN7lXozFhhBHt2dHu8c9Z
	 wfX15oOQpKr9mUhHpH8hiRwAnlIryVGD58LZOc2Q7+jP5SjANG1X7i6+p6OxWINo/4D+9
	 LXmCaV4oArFBafraP1SuJsMr+L8Sg64+MpQ5ylG8prL9bkow3JubxgfEJ/L3PbSMBsBkJ
	 zk4UiihBkIAeuCbFvDlrssv9yuafoBQIISczshWXWnCTyKv0HbxHSsGZoxe4gUTaifQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306669;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mFgmwgrG61YnQcygfnEhIi1hz34Wvb8o4tIH8CPfFJs=;
	b=YPhBDuqsy9XBvcYY6dx9Zdpw+RhU8617wZXE8v1fYLhdgDDX2SZRVlg9esI8ZVUIK8ks
	 YsE22teYrnygWnJ221Tm4e0gHXKGQ0Rp5jJF9rh7pA3K2Klm6H9/FhlLNnoyI/0Zr9ZBl
	 dRPXF4vT0y0AWPDrxVGTAkOqW1AEumy9RpO+jaHMkvPaaoHsxFbfRM2ENoRqdQg4cjoae
	 ghOoNj3UNmGWXettfXhg7nq60qXF33LR4LZbP9BLBBu9mE1TUjYXs/eIETBpePmqlkVJV
	 2WfBCaAevy6+TiaRR5P3Ttj/TKfsoEKnXn4kvgm7oTDBpwTDMiW3ts+DwQETjJWWU3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306669;
	bh=mFgmwgrG61YnQcygfnEhIi1hz34Wvb8o4tIH8CPfFJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wgo0rLGkA+VJhnKLbm2OqYxiPgFy4OOaNnD8Rm0SA8699q+Lp2RK8imACrQ7rriSE
	 3GWiFnZnYDYFcqy2VvzDE81yE8SP33IF5DE3YR30k/4Sa5Pt+34QVT6er267RsG03w
	 yjmLUPAxxw8bFM+ehSTuS9jTN6mG+hmzM7fTb+vKjCK/8gMkNXGosbmUFUBN5hpp02
	 dpVmh1+iXLbKyQLGmEu9r1z5KKGVnTlS4wT5S0bI+40rz4O++OJ14vp8EU8TvpaE25
	 EJ8vQiSkL4aJJfbYX3eVf/ApnGmGkdgAEgZ/ksRs21hf2Rq7QLQVlnvAjNUm6DDGl4
	 SPkijjBEzn9Gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7558E61B68;
	Thu,  3 Dec 2026 14:04:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 96DC42C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7C7A7861E4
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dGlOw83481Lk for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8475B861D4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=83.166.143.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.166.143.171;
 helo=smtp-8fab.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=WP2GjCYI
Received: from smtp-8fab.mail.infomaniak.ch (smtp-8fab.mail.infomaniak.ch
 [83.166.143.171])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8475B861D4
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:18 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZn2zkGz19dH;
 Thu,  3 Dec 2026 15:04:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306657;
 bh=mFgmwgrG61YnQcygfnEhIi1hz34Wvb8o4tIH8CPfFJs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=WP2GjCYIABx9g61IQA6645s3ytDFtVTyLa0+j6YJ2upcaE4GqHZQ68iUOGaQjb2tA
 IFC1iDDq753jVJNZQz2pF9Fz6CxIiwtCRfTaZ173Xmv0cwX3k5HrBKNjXJXDZ/dSuR
 ThwCcTqzJihPcAneVXUBhmueeYvgNBD3E+cLgPY3wliFgpGxZAhDUp2tLD496fk5m8
 FDwm1VKSNy00unDQNvuU6nvUniCCCPfQgXWNS0nqcknzEwA6pzlT/iSCGyLC0VSavH
 paCVzjGv5j4J7uaXvntZJgt2oSjeJOB/KuoTK1og/NGRsn0cObj9Dhy3xOSIC5YN9U
 XjRSt+g2LXjaQ==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZl75Hdzfyk; Thu,  3 Dec 2026 15:04:15 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:45 +0100
Subject: [PATCH 07/10] binman: test: verify FIT signature with local keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-7-eb7dcb980c12@cherry.de>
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

When using OpenSSL engines to sign a FIT image, we not only test that a
signature exists, but that it is actually valid. This is something we
aren't currently doing when testing signing a FIT image with local keys,
so let's add this additional check.

For that, we need a certificate that goes with the private key used to
sign, it is generated with:

openssl req -new -x509 -days 36500 \
	-key tools/binman/test/fit/rsa2048.key -nodes \
	-out tools/binman/test/fit/rsa2048.crt

and when prompted, hit the Enter key.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py             | 31 +++++++++++++++++++++++++++++++
 tools/binman/test/fit/rsa2048.crt | 21 +++++++++++++++++++++
 2 files changed, 52 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index db3334de1619..985059eaad13 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8463,6 +8463,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         data = tools.read_file(self.TestFile("fit/rsa2048.key"))
         self._MakeInputFile("keys/rsa2048.key", data)
 
+        x509_pubkey = 'fit/rsa2048.crt'
+        data = tools.read_file(self.TestFile(x509_pubkey))
+        self._MakeInputFile('rsa2048.crt', data)
+
         test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
         keys_subdir = os.path.join(self._indir, "keys")
         data = self._DoReadFileDtb(
@@ -8486,6 +8490,17 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature)
             self.assertIsNotNone(signature.props.get('value'))
 
+        fit = tools.get_output_filename('fit.fit')
+        some_dtb = tools.get_output_filename('source.dtb')
+        dtb_data = fdt.Fdt(some_dtb)
+        dtb_data.Scan()
+        signature_node = dtb_data.GetNode('/signature')
+        self.assertIsNone(signature_node,
+                          "source.dtb mustn't already have a signature node")
+        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa2048', '-k', self._indir,
+                  '-n', 'rsa2048', '-r', 'conf', some_dtb)
+        self._CheckSign(fit, some_dtb, 'rsa2048', 'conf')
+
     def testFitSignKeydir(self):
         """Test that the keydir EntryArg is passed to mkimage"""
         if not elf.ELF_TOOLS:
@@ -8493,6 +8508,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         data = tools.read_file(self.TestFile("fit/rsa2048.key"))
         self._MakeInputFile("keys/rsa2048.key", data)
 
+        x509_pubkey = 'fit/rsa2048.crt'
+        data = tools.read_file(self.TestFile(x509_pubkey))
+        self._MakeInputFile('keys/rsa2048.crt', data)
+
         test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
         keys_subdir = os.path.join(self._indir, "keys")
         entry_args = {
@@ -8511,6 +8530,18 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         signature = dtb.GetNode('/configurations/conf-uboot-1/signature')
         self.assertIsNotNone(signature.props.get('value'))
 
+        fit = tools.get_output_filename('fit.fit')
+        some_dtb = tools.get_output_filename('source.dtb')
+        dtb_data = fdt.Fdt(some_dtb)
+        dtb_data.Scan()
+        signature_node = dtb_data.GetNode('/signature')
+        self.assertIsNone(signature_node,
+                          "source.dtb mustn't already have a signature node")
+        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa2048',
+                  '-k', f"{self._indir}/keys",
+                  '-n', 'rsa2048', '-r', 'conf', some_dtb)
+        self._CheckSign(fit, some_dtb, 'rsa2048', 'conf')
+
     def testFitSignEngineSimple(self):
         """Test that image with FIT and signature nodes can be signed with an
            OpenSSL Engine"""
diff --git a/tools/binman/test/fit/rsa2048.crt b/tools/binman/test/fit/rsa2048.crt
new file mode 100644
index 000000000000..765d4a2702f2
--- /dev/null
+++ b/tools/binman/test/fit/rsa2048.crt
@@ -0,0 +1,21 @@
+-----BEGIN CERTIFICATE-----
+MIIDZzCCAk+gAwIBAgIUM8rV5BbpHXIuGWB1HGa3ceVl7LEwDQYJKoZIhvcNAQEL
+BQAwQjELMAkGA1UEBhMCWFgxFTATBgNVBAcMDERlZmF1bHQgQ2l0eTEcMBoGA1UE
+CgwTRGVmYXVsdCBDb21wYW55IEx0ZDAgFw0yNjA2MzAxMzI0NTBaGA8yMTI2MDYw
+NjEzMjQ1MFowQjELMAkGA1UEBhMCWFgxFTATBgNVBAcMDERlZmF1bHQgQ2l0eTEc
+MBoGA1UECgwTRGVmYXVsdCBDb21wYW55IEx0ZDCCASIwDQYJKoZIhvcNAQEBBQAD
+ggEPADCCAQoCggEBANVSJPYkAXwCNzHddMHmp0bG48xUVxcokf7gvrqhK3hhQEaL
+VsKWjzRTZrO7TwFPOTYnO/qF7P+a/MuEG8vdac/AyXm907FvWS9RDIotLDZuQzxU
+HRfWMawqwqPMCuD9ojxGSd+JpJzmO5raWrBQXC/ZEwXyO8gw3/UadMt0QJ4wVWBU
+VIWTMihwhIAcY+gZQ7FN/zErujTHhFc3MH73lG0ipNDkDP8o9UI5xBHkROtQFccX
+UjStiMmMcc7h1THF8OoVpu3rQTND9Hahm7nwLjLROtEj3yDiFU8FhqmKV1aNo1Cb
+UTFrhlpINWXTU5ewVb0ObzQ+p9bi1McKbie4KrkCAwEAAaNTMFEwHQYDVR0OBBYE
+FMO8uqyZV9TBMGh3tERS0WRxuCDPMB8GA1UdIwQYMBaAFMO8uqyZV9TBMGh3tERS
+0WRxuCDPMA8GA1UdEwEB/wQFMAMBAf8wDQYJKoZIhvcNAQELBQADggEBAAoFW67k
+WYMnYJ4AduJ7wUG0jHtTHygwvuJLa0ftybtXpGgO0zu79HEfvYQfZYK9RJ4jX/3R
+9XPFifOIacEx6c4ZXMVJZu6TL33na/qqfclJCGrtnC2HGY847TFQckR8Oia3rmTB
+SbNOcc3PIW4lU6BtQPm2JV78inmkxM+A3k1ZTAZtCzVWN4p6xbyZzwj1AoNBzLgy
+e5nKvehozKKM0R/4JL1YZ3HzAElu2WgCrdhZK7v09WVXi+1Z+E2Rm26GkvjrYnC2
+JawpXTuxMqz4ZP2+sYlVFB/PrKJVswCU+p2OSR1irxzPjKP6vsKd1FDjskW2Ycst
+Ej8HaazYJTco98w=
+-----END CERTIFICATE-----

-- 
2.56.1

