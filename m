Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8FD606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eyNbgBYk;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=QAuUwTKK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9D7040A98;
	Thu,  3 Dec 2026 14:04:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xHjL0DJnnlJ1; Thu,  3 Dec 2026 14:04:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E8CC140B0D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306659;
	b=Js2L1m2YRlzzqxOHSQP4hwSu2kBvXguDqD+fYBHgWQZf2ww8WLxZ8OFnZxjuHpCHbyj0
	 zL+xGtbSR9Z1lBnlJocvcaHAx4lTbv8cBF/D+EBJ9xSN+EKRRkQWPRxRU50m4P7vsJXp1
	 9akm/1LLgkV6giOtwuuTfVS1OliWe8LbCnuFWUeUxCA9n85ZqSIU/Q2F5epViX32+/6hz
	 1+7UnWKqsu8rP/28x3hADyrgLHw4EOxIVUgCeiDAb9zoSIzsdYcp2mFgQBPEfk7URjKrd
	 OiAitcfnRKEzct3zRdxakr+g/kEofjVLhaK6JASHE5kCRx8/R2jlkv96CQCAOGWGyfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306659;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Infomaniak-Routing:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Xb+EePHEbxJHDENjv24044pfb+NMEmCb8dxARMvah4A=;
	b=F9b+i73+jr7zSZrwXjIl14i70MIK2T6zgMdXvT8B8OTGiChPGSQH/zUAu74WKg97Tijg
	 FmT+3gFqdrhTiKys9IKQP9K+8sqQtfMhFERavxvFnJVM4uF+sZ3b6w3BeSZ4RgYXRjGqu
	 yHjxhDlGO0IgJM76sMqTLQjAI+ZxOZtNT7VXFh9Q7t9PhuDTrIxSaRowDWEgUYVT3RPtu
	 GeU2J2NSRqGVcNVIccwH+UagWxmIh95jGsT6XFoA3rSeqsbVWrSnD767ae82o4Tgv9Oij
	 2dP5mRJ51yL1qDQC25v6DIvTZCwPsCniil70SL9K2LW/lM+zGmfvrFyByGkyWkff03g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306659;
	bh=Xb+EePHEbxJHDENjv24044pfb+NMEmCb8dxARMvah4A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eyNbgBYkq7A/sUcq0QebK9fEXa1Bb2r0esdP8huyNxwy9vTspGvZylIhw0vIldnab
	 tA95Uyg6qr2xY7XbslLvgxpceLVd8GQ10SGoMQ/hsXCr7RPQP+A0ihGG0w3ydtS3hM
	 mYfoLkkISg6yXNw3Ntv+6cU/p3RkWNLvcV2gwX8HS0fmiKxTHgxhgYkZRJg64FQlEJ
	 LTQhpC3rN7Nm1n+TzsygyQzGGUojpIgzgUqTH0zHucBP+9MkyuW3Gh0cGa7xzNxLcv
	 uRZuTmBmyyNNmhQKQOti2Tsb8ARvii1rDnnRLUJoRU9GT5AfL/P2M6Hm0WrwmsqkS4
	 oNHRQC/mr8bHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8CC140B0D;
	Thu,  3 Dec 2026 14:04:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E4C8D3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB10D861BA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1SRU_nQSQPw8 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9E433861A6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:b8b8::42ab"
X-Greylist: delayed 14819 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 03 Dec 2026 14:04:14 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=QAuUwTKK
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:b8b8::42ab; helo=smtp-42ab.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Received: from smtp-42ab.mail.infomaniak.ch (smtp-42ab.mail.infomaniak.ch
 [IPv6:2001:1600:19:b8b8::42ab])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9E433861A6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:13 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZg4Bn3z19wr;
 Thu,  3 Dec 2026 15:04:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306651;
 bh=Xb+EePHEbxJHDENjv24044pfb+NMEmCb8dxARMvah4A=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=QAuUwTKKdWJsHPI66MrfmFe6RsJ4k8kFy4L2wcQEdV+EBRoV+8qQoN5aInM2hhG4X
 r/1uUMPwhoxUybRSZ94qVd/M/XNAw4ACJgoN77u+VWyTAqHq1080d2Ti2HnIO6yGrp
 d1IspWzMfWMLNEA4cfnaqHcgojG1zVjl7v9qswmggicTPmb5YBNQ3nCT8/jshTFsHS
 xkvhkGjOd1IoHGZ8V0l9GK1WY5L4L84dyDoMu3UMYhxBpXGUEzoLB9r7xDgwhHqII8
 MhdbfV/wkVXotzaWWa0svOqEzzJ70tn/xPWiVjHOcqztI2/xv4qdAqz7A4jbrRPLkK
 DU+DS/K7QZDSg==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZf35B9zhhb; Thu,  3 Dec 2026 15:04:10 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:40 +0100
Subject: [PATCH 02/10] binman: skip lzma-dependent tests when lzma is not
 installed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-2-eb7dcb980c12@cherry.de>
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

Fedora doesn't have lzma_alone (and it's unclear to me what it could be
replaced with). Those tests all build fdt/list_fdtmap.dts which uses
lzma compression for /binman/section/cbfs/u-boot-dtb, thus failing the
test as no data is produced when lzma is missing.

Skip the test if lzma is not installed.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 14d44091d97c..849b3260ee34 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -2918,6 +2918,9 @@ class TestFunctional(unittest.TestCase):
     def testListCmd(self):
         """Test listing the files in an image using an Fdtmap"""
         self._CheckLz4()
+        # /binman/section/cbfs/u-boot-dtb is compressed using lzma
+        bintool = self.comp_bintools['lzma_alone']
+        self._CheckBintool(bintool)
         data = self._DoReadFileRealDtb('fdt/list_fdtmap.dts')
 
         # lz4 compression size differs depending on the version
@@ -3056,6 +3059,9 @@ class TestFunctional(unittest.TestCase):
 
     def testExtractCbfsCompressed(self):
         """Test extracting CBFS compressed data"""
+        # /binman/section/cbfs/u-boot-dtb is compressed using lzma
+        bintool = self.comp_bintools['lzma_alone']
+        self._CheckBintool(bintool)
         data = self._RunExtractCmd('section/cbfs/u-boot-dtb')
         self.assertEqual(EXTRACT_DTB_SIZE, len(data))
 
@@ -3202,6 +3208,9 @@ class TestFunctional(unittest.TestCase):
     def testExtractAllEntries(self):
         """Test extracting all entries"""
         self._CheckLz4()
+        # /binman/section/cbfs/u-boot-dtb is compressed using lzma
+        bintool = self.comp_bintools['lzma_alone']
+        self._CheckBintool(bintool)
         self._CheckExtractOutput(decomp=True)
 
     def testExtractAllEntriesRaw(self):

-- 
2.56.1

