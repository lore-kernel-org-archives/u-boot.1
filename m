Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB3E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LFoLbMdq;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L8jjb/SU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 38DC741097;
	Thu, 17 Dec 2026 13:15:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FOmLE9pgf6ll; Thu, 17 Dec 2026 13:15:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5CF77410AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513350;
	b=FIyVSdVD7NTECH/s9/K3FQkEcw3VPWeZXxn2mt47xi2lseOVzN/FX3kE3DpleDtG9rlF
	 jExuO7M8eLi/8sLiR9gLxUC/ybI5+oKeh9Ws3u4yiZsOGNaz65FqUxZwirL06Y/SaqQn/
	 fhqNlvdDhf2/jzmTuMKE56/K+zkw5nkfibobAm/UDOak7nogJ16ODb5WErFWweQMRWiZQ
	 5q83eS00LmWH9GvSBaFJPo0fbINj5mFN7D+OqOo+KBTRK3CV7Fd8vXPRaAFqqlron7zpm
	 3kYyejPuO3g33/hGqsUXFMreaoAQnnxLrETgnzOJYAUQOniIsnRZ4GAJ6+7Tk7IOjzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513350;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZvvO4ZsRaYwzaXkfJrZDd/FMx5BBjiZxqg2cbnX7Ym0=;
	b=L0P6G03O4K6V5Mwz69k7n/VvL3ppII9NgmYjNsDK3sUGi+/2K1CRk4t34X58KIPbTEgZ
	 sQr5tRZly8IkAsn9Z1nh0vfm8W4OekOIX5yNQ0IpLzYlTmNglSiFLIkDmT/bIvm1GzsdC
	 mxqbY3rHQgV71jqu6bz7pxnpitMrdH769hiLlwKEf9nmiGoHdUO8/LBlS1I1eR70K4c4b
	 djajtNYVX2Vmj/3s+6iGNRKAi6W3J9y6bxEwfdYqr6rfB+Wk8eEl3MJOyPdS+9qJBfbJc
	 Vo0rbX/GX1bEnr2LAqx63u3+X37KWmd6RxR2Z0j1OtvdIenL+nLSardFPcqsE3rfWOQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="L8jjb/SU";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797513350;
	bh=ZvvO4ZsRaYwzaXkfJrZDd/FMx5BBjiZxqg2cbnX7Ym0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LFoLbMdqb4M12riZ8Ox2jcTNYUqX+RVcZp32+nScEONW0Rv7APOivg5cEJmbCFais
	 tsu7c/vWOkxkWe30z6KH99DcOd9tvZcw2hyc7VoofctGcaOyMBMS93mjjn5eKoj0Cf
	 Bf+FM+j3tK+++12QV8XXT/HPHCO7PtXBFDFf4M8fysS/1xlduw3wtDoJ8L3UoKU5Xs
	 0PaGIjSuTz4afp+gZRJ9tA+Ti+x3wEO9kqeCzIbdHaAAmA/vMlKgptZ2G3vjaBGAwJ
	 3d6xbwAtFcLloazz2Gbshw//7ZtX9oRe8FGmLUVrw20n6dcdkwnzI7KxkDwyzYZCWo
	 weUl7tgPgSOYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CF77410AA;
	Thu, 17 Dec 2026 13:15:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BFD0111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7EEC64107E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4JxiVq_OKJ14 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:15:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 249C94107A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=L8jjb/SU
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 249C94107A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 556191A1AF7;
 Thu, 17 Dec 2026 13:15:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2C42E604ED;
 Thu, 17 Dec 2026 13:15:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 91364103C1D26; Thu, 17 Dec 2026 14:15:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797513338; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=ZvvO4ZsRaYwzaXkfJrZDd/FMx5BBjiZxqg2cbnX7Ym0=;
 b=L8jjb/SUDSuPvaSn2TDBktOT9m2bw4uoM3CNgrlHlFthUhGxbdssqlYRiRPemd6w+XGWiz
 zxKkg52zfPkJVretej3bPA6tEpLV7yN7oxOD7plkTOt3tuzlSoiWbBgaIrQOstixnT6ZJ/
 pXADtHSe534Q7rnbVNtIqV0UOUNyFUM67w1xpQHO0qYcXY/8H2pc9daufTw4WC8MBkpfBh
 I7ymykwvujqUge6ZZOt5DfvNpVXcEA1k86Z1Z5np3hxloyDB+bSElxcXH8F66LNV2lVpbu
 B3fHqeQqvPdgcWcrOlkuR+vb+FE3QTYEG7qXenMCCYQ6ERHC9A1/HQlRPNzfOA==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Thu, 17 Dec 2026 14:15:16 +0100
Subject: [PATCH v2 4/4] binman: test: add code coverage for Xilinx Zynq
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-zynq7000-signature-v2-4-1a6a1e1db0fc@bootlin.com>
References: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
In-Reply-To: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 =?utf-8?q?K=C3=B6ry_Maicent?= <kory.maincent@bootlin.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes?= <jeremie.dautheribes@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, 
 Marek Vasut <marex@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8433;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=4bCCce2kbO1Hs2dvHt2K8PFmf7zh0rkVOB2rVS+60UY=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWQrP8izO3s5euOkoi1lv++zedgIHLi/55piePftsPMZ8
 ZfmiHkc6ChlYRDjYpAVU2S54J9aIrD4hHFKethEmDmsTCBDGLg4BWAi/PsYGT7st2jYP23u/gPl
 h+fNf/XgkEtmXckG29PpSl8S77EZNtxkZJjsr+74zO/xVum1TdMPXVOo8gj/E7z6s/ZGSYndS0W
 CwvgA
X-Developer-Key: i=thomas.bonnefille@bootlin.com; a=openpgp;
 fpr=D04F657410A3C83364675691DCB1F04923B3C43A
X-Last-TLS-Session-Version: TLSv1.3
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

Add tests to cover all new zynq specific code paths.

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
 tools/binman/ftest.py                              | 50 ++++++++++++++++++++++
 tools/binman/test/security/key_zynq.key            | 27 ++++++++++++
 .../test/security/xilinx_bootgen_sign_bad_arch.dts | 22 ++++++++++
 .../test/security/xilinx_bootgen_sign_no_pmufw.dts | 20 +++++++++
 .../test/security/xilinx_bootgen_sign_zynq.dts     | 21 +++++++++
 .../security/xilinx_bootgen_sign_zynq_invalid.dts  | 23 ++++++++++
 6 files changed, 163 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 567ffa96b2b..632a7fa0037 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -7516,6 +7516,24 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         self.assertTrue(attributes['core'] == "a53-0")
         self.assertTrue(attributes['encryption'] == "no")
 
+    def testXilinxBootgenSigningZynq(self):
+        """Test xilinx-bootgen etype with the Zynq-7000 architecture"""
+        bootgen = bintool.Bintool.create('bootgen')
+        self._CheckBintool(bootgen)
+        data = tools.read_file(self.TestFile("security/key_zynq.key"))
+        self._MakeInputFile("psk.pem", data)
+        self._MakeInputFile("ssk.pem", data)
+        self._SetupSplElf()
+        self._DoReadFileRealDtb('security/xilinx_bootgen_sign_zynq.dts')
+        image_fname = tools.get_output_filename('image.bin')
+
+        # Read authentication certificates and check if some certificates
+        # are shown
+        bootgen_out = bootgen.run_cmd("-arch", "zynq",
+                                      "-read", image_fname, "ac")
+
+        self.assertTrue("AUTHENTICATION CERTIFICATE" in bootgen_out)
+
     def testXilinxBootgenSigningEncryption(self):
         """Test xilinx-bootgen etype"""
         bootgen = bintool.Bintool.create('bootgen')
@@ -7564,6 +7582,38 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         self.assertRegex(err,
                          "Image 'image'.*missing bintools.*: bootgen")
 
+    def testXilinxBootgenMissingZynq(self):
+        """Test xilinx-bootgen etype with the Zynq-7000 architecture"""
+        data = tools.read_file(self.TestFile("security/key_zynq.key"))
+        self._MakeInputFile("psk.pem", data)
+        self._MakeInputFile("ssk.pem", data)
+        self._SetupSplElf()
+        with terminal.capture() as (_, stderr):
+            self._DoTestFile('security/xilinx_bootgen_sign_zynq.dts',
+                             force_missing_bintools='bootgen')
+        err = stderr.getvalue()
+        self.assertRegex(err,
+                         "Image 'image'.*missing bintools.*: bootgen")
+
+    def testXilinxBootgenZynqOnlyProps(self):
+        """Test that ZynqMP-only properties are rejected for the zynq arch"""
+        with self.assertRaises(ValueError) as e:
+            self._DoReadFile('security/xilinx_bootgen_sign_zynq_invalid.dts')
+        self.assertIn("are only valid for arch 'zynqmp'", str(e.exception))
+
+    def testXilinxBootgenBadArch(self):
+        """Test that an unknown arch is rejected"""
+        with self.assertRaises(ValueError) as e:
+            self._DoReadFile('security/xilinx_bootgen_sign_bad_arch.dts')
+        self.assertIn("Unknown arch 'versal'", str(e.exception))
+
+    def testXilinxBootgenMissingPmufw(self):
+        """Test that a ZynqMP image without pmufw-filename is rejected"""
+        with self.assertRaises(ValueError) as e:
+            self._DoReadFile('security/xilinx_bootgen_sign_no_pmufw.dts')
+        self.assertIn("missing properties", str(e.exception))
+        self.assertIn("pmufw-filename", str(e.exception))
+
     def _GetCapsuleHeaders(self, data):
         """Get the capsule header contents
 
diff --git a/tools/binman/test/security/key_zynq.key b/tools/binman/test/security/key_zynq.key
new file mode 100644
index 00000000000..3ea74fbab2f
--- /dev/null
+++ b/tools/binman/test/security/key_zynq.key
@@ -0,0 +1,27 @@
+-----BEGIN RSA PRIVATE KEY-----
+MIIEowIBAAKCAQEA1TXx5mH5jK/V41vbAsVd5TkkB0vpR4oM6H6jZZhS3Rkt8WtL
+p6nLeSqo0Fk1cpX9Mlxl3XKpcItiroUQSq/T4Cf2V6yKwOiA6n1rFRo2Hjsrcq9g
+/9ELyqvg0+JKrZhWsN1kQzO6bDDVNue7Dt3I1rIFDaTrsnJInJuR8VqD+LbataXZ
+qpXufZDa7cdL2GyodZUUjqFPQYseX1OWF1TA20igFsJ3KNDElOVf3K1EAsQFgL2e
+ar+IZJKLWuKnMgdSiV7to5FtPAar++daVRunT623Ybl6X82z6KNjrY3YGFhNcx6j
+tX/r49kdNBxT2qjRXToyZyBRHjAqMYjo5922hQIDAQABAoIBAAJHeqT+EqlzaSpI
+sEVg13S1Jar7AZZYMTgTCva1igiGkellerT5qXZauCe9Ugryt8IUxOY8xzOg6dLp
+MQFkzLrqtjYnIqBaPdDpjZxR54ecYSQNici9mKTotP6wvpiQ8pHxr7J2zRlgZTRH
+hiCCrMtOwcGpHNmPYcj6zIeKNivkdWQ6cGzgNm+fViXmugKBM2xbsGoBhsnxCZZ7
+Z7vjPhKLfayRth2TaK04BEwIyNu6PZ8Dkm3S+F40nMV+AC5HTw8n6z2pA5JxznMo
+K0qf27jEbdkhhjUP+Wo/C/OFAl2eZ4TzWUU9JpqqCeVicEsY1tP2mMM3PDKGc+Ja
+Kzn64YkCgYEA/QOxVtd8xiwcAzfnlSFE6wLDksG6cZ5PS7P+GdWB9La26kSOgLLf
+Z3YcpR0py5RWkpktG1flVFP39wfa44sfyrnAButQ1EzCRhjEYBa8xzVejfdYYmkq
+mFODrjSiSPKwcGidMMckE/nbJ1YorWwiCUvLC6ki+4tXKf9BGNhjapcCgYEA17oD
+UYIstgcKGT8TjE7k6xeTcxShGuBieFpS072Ie9+7M17JcYp+UZWyS009gH+Fwr/s
+J0Ey/dscb7PRSaIEqUI3UxO52Waz+MXZj209C6MWnwXBloYcgaTccdvJuccZaWDP
+vL5bpJESFuvjC4ovPXqfrcDe5cK3BM2UqMHM10MCgYAEH4dITwKtiBJ8yvBvMbeZ
+zNW7EoUjTN0l8qz1ZtFTV5brgmqAFmolmXsmBa+kraorgWuGwovuL+AemnYqtx2x
+hA1pD3SlwQp5cfXhSv2QkYIU9i7ui6AyE0pWEG2Ems/dRRcqsFQaLzwvC+xlxxlW
+5XFNo1f6mW62NH6vFPepyQKBgDP4D8yW+4Zuc7RZSbBHYUZxS4gxtA3xeEdeGw3/
+Xt3YrBRYBVdg8cVdtrIFTYejMOoVqiJaxpn5KwSN4SFH8q+D0CgnXGJPJ5QKtbqj
+qk0fYNe2X0iPzlY9DQ4w0Iv8ttZ4CBOEGDew6xayhOPGylKZM9Z73DaljcmObP2q
+klpZAoGBAMrb9WM4n7Brd+nRDAkLtaoCYz/bhHy9HEIR0EmAd+k+AEbhEdFE3vbL
+thvww6FrUoxN3GCfLgYtYeGO1kk+r0jFe6GEHaFchwPvHUSw2y4PiW33TWaIuhL5
+zW+Dr7wDdEAyQFxHWZ0QWatmVMiLfFJRb1ETcMaO4SthkonA16jD
+-----END RSA PRIVATE KEY-----
diff --git a/tools/binman/test/security/xilinx_bootgen_sign_bad_arch.dts b/tools/binman/test/security/xilinx_bootgen_sign_bad_arch.dts
new file mode 100644
index 00000000000..44d3ed4c05f
--- /dev/null
+++ b/tools/binman/test/security/xilinx_bootgen_sign_bad_arch.dts
@@ -0,0 +1,22 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		xilinx-bootgen {
+			arch = "versal";
+			pmufw-filename = "pmu-firmware.elf";
+			psk-key-name-hint = "psk";
+			ssk-key-name-hint = "ssk";
+
+			u-boot-spl-nodtb {
+			};
+			u-boot-spl-dtb {
+			};
+		};
+	};
+};
diff --git a/tools/binman/test/security/xilinx_bootgen_sign_no_pmufw.dts b/tools/binman/test/security/xilinx_bootgen_sign_no_pmufw.dts
new file mode 100644
index 00000000000..fb077b716a5
--- /dev/null
+++ b/tools/binman/test/security/xilinx_bootgen_sign_no_pmufw.dts
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		xilinx-bootgen {
+			psk-key-name-hint = "psk";
+			ssk-key-name-hint = "ssk";
+
+			u-boot-spl-nodtb {
+			};
+			u-boot-spl-dtb {
+			};
+		};
+	};
+};
diff --git a/tools/binman/test/security/xilinx_bootgen_sign_zynq.dts b/tools/binman/test/security/xilinx_bootgen_sign_zynq.dts
new file mode 100644
index 00000000000..28184f490ce
--- /dev/null
+++ b/tools/binman/test/security/xilinx_bootgen_sign_zynq.dts
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		xilinx-bootgen {
+			arch = "zynq";
+			psk-key-name-hint = "psk";
+			ssk-key-name-hint = "ssk";
+
+			u-boot-spl-nodtb {
+			};
+			u-boot-spl-dtb {
+			};
+		};
+	};
+};
diff --git a/tools/binman/test/security/xilinx_bootgen_sign_zynq_invalid.dts b/tools/binman/test/security/xilinx_bootgen_sign_zynq_invalid.dts
new file mode 100644
index 00000000000..f5a12c594b1
--- /dev/null
+++ b/tools/binman/test/security/xilinx_bootgen_sign_zynq_invalid.dts
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		xilinx-bootgen {
+			arch = "zynq";
+			auth-params = "ppk_select=0", "spk_id=0x00000000";
+			pmufw-filename = "pmu-firmware.elf";
+			psk-key-name-hint = "psk";
+			ssk-key-name-hint = "ssk";
+
+			u-boot-spl-nodtb {
+			};
+			u-boot-spl-dtb {
+			};
+		};
+	};
+};

-- 
2.56.1

