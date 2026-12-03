Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABFB606A330
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ah8RIkNF;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=mERPTY98
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5F8F616D7;
	Thu,  3 Dec 2026 14:04:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PnZptqUwnJWK; Thu,  3 Dec 2026 14:04:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 47C44615B5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306657;
	b=LFOL9BtzHcy9vYQeS3/aoJDPhBu6/QGloTU0bP2HWPANhh4Ygo6Qd+sVTmOF6nWuGlHi
	 GZ1xnBJbQNflKrgV4eoF9fS/wLFRlZimpWj66KWNNGYj30y8D0kzaWKiXrxRkxFeWgq1N
	 w9Vy0gFXYLsgxWu5H2rnEmJGan8i4xIdEn+uqid+85hnt7zqdtQ6lNt9oMipMn1t5uqaW
	 4pBORz9A7/e32WUo6990v2LdlfNd+WYoKQGTu7kkrKQW1gCAATwFnQWU+iZ5K/ozGkOBY
	 iZY4mPNEwXX5BSl1sGluZGfQyw0lZ/5eo2qBfYsv1Aqq5eZqDz5/u9B8GtcA8ColKFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XoYgSODjS7kZFrB5PWefJJL5uhGk814Ux9gSBE3zKmg=;
	b=oBeHi/DJLGOYdLmgt9KcvnrPbwwr+oQOnKJF+YpdqdmSYsvd+unr1H6cy2WRhJO+FtAN
	 Z2KH8D48fdKahSsTWKzEIlOeUEnB4iGwxfm/QLczpBzDAbVc8Gog1rOyIG5n7V4o4UHgd
	 aMR24aInzRjWx76TTx6WquJM9izqXveBSJIkJr0ZtoVfswtsrIeBLXeGBVaVHN3zsGh8L
	 sM/O8cWX3zNNOg4W/Zx1qtRXXhQiMwO4qQzekaIXFGr7bB8jGB5x9k2irI66QQWrpjDB+
	 CtVYSTteVsR2a4jYXAC4cQo52AT9H4+0rwoHDZz+MJ2T9DLRvrsyYaig3ZR17SoiN0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=mERPTY98;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306657;
	bh=XoYgSODjS7kZFrB5PWefJJL5uhGk814Ux9gSBE3zKmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ah8RIkNFX/qk7/4pCi7WSezRT/ZJyxB4xG/wAJvDQ25x0fDCBAWdVDp7qdHul+2fQ
	 lgOFu9GuzTqGQ803LEk2X7MwrLhi+BvzcyJTro1Eczj6Vm3S0oKTHoB+qAYzf7xzYj
	 bp3VeeVvzoV03LHHIrg+aLniURwf8a0pcmvYexYCpUSWGdbNKz7SLhGsTYX1QI/VM9
	 ZCiJFqHHD2omlHPYq6+u63LvqtA4U6vfOmaXYtmr6/poeUEAnEm1X7Ab7i3u06DgDX
	 Ep6aXIdHm0MlbQf7YcFMOJgiss4/wjhgooDxS5IS8+doULYXLvTpM93R6N1bo43Jnq
	 tFpShfEPedNsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47C44615B5;
	Thu,  3 Dec 2026 14:04:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9192B3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 77D41615A6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TC1amviuFLvH for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5E121615A2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:5550::42ac"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:5550::42ac; helo=smtp-42ac.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=mERPTY98
Received: from smtp-42ac.mail.infomaniak.ch (smtp-42ac.mail.infomaniak.ch
 [IPv6:2001:1600:19:5550::42ac])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5E121615A2
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:13 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZf33JSzB8;
 Thu,  3 Dec 2026 15:04:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306650;
 bh=XoYgSODjS7kZFrB5PWefJJL5uhGk814Ux9gSBE3zKmg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=mERPTY984N41DN/5kjE+qhwpZjPIp1StcdGvqW+N4PJYgOIWXmhwxasLc7uiqgPOS
 oOe5XW9+q43qlRB1zcALvzUWF+u3X1nG0oDfMZGxZjftEe0/lID37xY05w/Llx916E
 4Vj88xreFkl+8aTdZ3MgYY2TZ85ga70QqTfrjlklQms4YDK2cbKzZFI2ukoNGxs+T+
 NHrDN63+iR30+kghbk6wof8Cv6SahhpWQlsjyZzbx5vGQFrWMXvQcap8XadGryl0FN
 J5m8iQLkJWsqFhRUpOpg7nOtU2eASVyC6roKvkMh+7if4Tc0i4TO3C/4WVY5Xy+qZI
 ytCPLfLlmF9WA==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZd1QGZzddH; Thu,  3 Dec 2026 15:04:09 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:39 +0100
Subject: [PATCH 01/10] binman: cbfs_util_test: fix test_cbfs_raw_compress
 failing on systems without lzma
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-1-eb7dcb980c12@cherry.de>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

Fedora doesn't have lzma_alone (and it's unclear to me what it could be
replaced with) and using lzma compression in test_cbfs_raw_compress
fails the test.

Skip the test if lzma is not installed.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/cbfs_util_test.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/binman/cbfs_util_test.py b/tools/binman/cbfs_util_test.py
index 2494a6b94051..ce62e931864d 100755
--- a/tools/binman/cbfs_util_test.py
+++ b/tools/binman/cbfs_util_test.py
@@ -52,6 +52,8 @@ class TestCbfs(unittest.TestCase):
 
         lz4 = bintool.Bintool.create('lz4')
         cls.have_lz4 = lz4.is_present()
+        lzma_alone = bintool.Bintool.create('lzma_alone')
+        cls.have_lzma = lzma_alone.is_present()
 
     @classmethod
     def tearDownClass(cls):
@@ -510,6 +512,8 @@ class TestCbfs(unittest.TestCase):
         """Test base handling of compressing raw files"""
         if not self.have_lz4:
             self.skipTest('lz4 --no-frame-crc not available')
+        if not self.have_lzma:
+            self.skipTest('lzma_alone not available')
         size = 0x140
         cbw = CbfsWriter(size)
         cbw.add_file_raw('u-boot', COMPRESS_DATA, None,

-- 
2.56.1

