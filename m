Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A179E606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mJsDu6jP;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=aZJ1qjnq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 52B0D8122C;
	Wed,  9 Dec 2026 16:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sh_ND1zyl5DI; Wed,  9 Dec 2026 16:59:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C7C31811F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835569;
	b=am1IkQ0T0EUOiCeVg/JxccncjQDd+IvADWdcFfuisuJFFBay14L6bbpxb8PVJO+4ymvU
	 HQ55GLsLeRIeLIVY38tMOVdsqlbR5GAkPv7eaAnvRQfazSz2vF8WVt8fKBdy2A0NK3j+/
	 1fLd7wng2UxEwWzwPtTOFCSpiNMaT/8szigx1mWz5Bv7pgFyTuzfnFqjiigSpCk2HkM59
	 fWyNLzxpeZSwwoiXv3gZ+X5mRuYUSn09VqZmX+vuOnA6rSkKm6l3INpbgIdj4310U1KDF
	 YxJiwJWyZddwB1cnR5Au1Da+lVnHdBRYhsU/qoU5yaGJW3pcay0CcGuXCetY2dSgjyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835569;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5dyDrwDmR/hS0AZIS2AV7gvPjRhVvuQ8b+SiOIWRxc8=;
	b=ccjN2XgdxMTWhxhCeR3qHFST626PH1TaTyJsO3Op1OFs6TS6czD/fOFNwvfk+DZtD7SC
	 2ynwlLBMcHnyhmQmmCDG/a6WAwdT40q3UHuLga7eFNrR1t+VeLhWwWUukDdYrYttQOG86
	 AOZaI7JRXKV1leArikKj1GoGN37roSP9Y1c4k0JriWedJjrzzef4X4f17FDchGcLTYhTn
	 CimMPB0LqgAMoN8E5/YGXOGf2oc4UCwlQzxQFsx1OqbQ7M9KIfzqw6Uyfkzp5ilYtmMjC
	 QhD+MkUMUJMbIymOQNuVfwvLdMrAIwb844xN7onKEWDPDioqa8yTDg3m/jtAzPNoq2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835568;
	bh=5dyDrwDmR/hS0AZIS2AV7gvPjRhVvuQ8b+SiOIWRxc8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mJsDu6jPwnMfZC8PO6x7IhY/8O7OivTYbPjSJPNsCUb+D0KN3UoPIkcP4fdgTIttE
	 HrOcaHocKBkWUWU3iF/X+3DvkoeczyLeRj0iqYau6YLzBg9y9ytGwDxNhTf8k/lBe6
	 GYd/ouHBNxdG39s5FjtAMCk8CKLOI77WldKvL0iIj7mZUpTQ5fLyjXz4wsVBbYKS8O
	 8P8v4ViYd5v4NmnwbYtH2Me7cECTeIX9BjhIP20teOz7KlCOBYvA3zDE4JJsl7S7G1
	 uFEtPYfeFyT4aC7tZzEc/sZR1JWyqIq2pT0bMYwxQ57XnQZirfL8TOdivtpFCQ9cYw
	 +YjERs6tAaEkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7C31811F0;
	Wed,  9 Dec 2026 16:59:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C0651C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3DCC4400B8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8CFNDsJ3oWp9 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A2F9D40048
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.125.25.8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.8;
 helo=smtp-1908.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=aZJ1qjnq
Received: from smtp-1908.mail.infomaniak.ch (smtp-1908.mail.infomaniak.ch
 [185.125.25.8])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2F9D40048
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:21 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl29z6WbQz7F7;
 Wed,  9 Dec 2026 17:59:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835559;
 bh=5dyDrwDmR/hS0AZIS2AV7gvPjRhVvuQ8b+SiOIWRxc8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=aZJ1qjnqIPgLbzYyYmpQ6vAPmWMt9aeGuyT4jAIaai0O8PJiMIPOJOIQmcIW03cAi
 GScgRsrTAPgAcAV/A8GzAwSD5GtPSRI028Hf5/Ka9Ki6vuoLiJzHLkLyrTkzv/50vB
 6JRrw6gnumERS4iW3AGvr3PLk1fkWfcNS+blvlE2uE7pGQUeH+WzFPrtXkOe2I4aro
 X5IOlnfQnB124sFoT7zPNH+XRE50f84w5bQTBc2rMXHAUfduokll9NQ0AWO6CDyPwy
 eqpDxmfbCtgfKnFblC9WhXt3ueBGPw3IHK5omPIhb0EsaCV5BQyFPWJoeV3T9ergvs
 IQAICgeMf5GxA==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl29y4Zdxzggk; Wed,  9 Dec 2026 17:59:18 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:58:58 +0100
Subject: [PATCH v2 02/13] binman: skip lzma-dependent tests when lzma is
 not installed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-2-1063ff54c402@cherry.de>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 567ffa96b2b4..369648c41dad 100644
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

