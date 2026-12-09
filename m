Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAB1606A32F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ipqYU4eT;
	dkim=pass (2048-bit key, unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=kGIlTIrr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D6F6402D1;
	Wed,  9 Dec 2026 16:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_XPFQfPTZBC; Wed,  9 Dec 2026 16:59:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7853940292
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835565;
	b=Z2Pw22J3ox7OY4taMKCTN/3t1dgsU3iSTn2jZ10iTK6FnkiBBnIvhy6eO+OpHLhjK0hN
	 AFdSXyqnYJESzH1a21cCzIYCqxyFA1U9zmhcQ6nBJ7S7ARxoeOzwkOorOZeJlx/6vjJDx
	 +Yg11rvZwmn0lDAJpGMr4ZX5sTOnZ1X5zBbnp5VEUokginDQJI214iHwbGMGEHLvQJ1yF
	 zCsDHP6+aSJgBoODYW5JYXKCnF4Dmn4w3xh10u4rVZv0/HTK7sm3L/WGL9f+KpHmSIDDr
	 WiZNI3qeh5EKvHWKMd8uS1qf3k/yNaBT0ruCGY8TSo6+UjFjzRoqAHBw+xykoIwM3hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835565;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XoYgSODjS7kZFrB5PWefJJL5uhGk814Ux9gSBE3zKmg=;
	b=N3ijhmmwitlDKCH1KgHGlEBqCVMpIRPPVavbxYND1RizyIIMRKrVJI5s7cJG20xxJDDY
	 Zsm+309qY86XUyg1o8yspD7LgzWolwVjs8jUT3WGqVkwoGPSHpHti8hnUb6nUmNymx6Dj
	 7VOUYDSLuI/hb/Q6ssFBcBfzo4Duk0hJJ5oCZTVAimiVhmH2Z7FWRI2u+N1KQvQFoS+er
	 wnbDsw1CqEucufJOLY9Muo40cH6bPH0r7UgfFAY978p8X2RIIzc84XHkBujJ/X5H9Gnmu
	 HHps6yg8b6XU35mS12ipvqv/xqYv7h7AA2VAPpNCT36AOr8CIaca0dSgUI2b1HrDJww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835565;
	bh=XoYgSODjS7kZFrB5PWefJJL5uhGk814Ux9gSBE3zKmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ipqYU4eTY/lYgvQEg0OO09GzmR3Z68X8OxCJjmMbHA28QzgzL1hBuWbIU4xGmlVmf
	 dH0QSZb6m82f8W4WbaH3Btu9QD9X8XbPxwvqB0P4gMqRaJ0ETp5cSb82OGBxaijnCb
	 yZrkZaLctP+WzT9AexshjNoEnCnKaOaiVx0bdz+Nk+J5jI5n1t+02HBGD7i2EvLTH3
	 P087CHd5LbCWXa8iMVphE2j6QX26fUDA9EPTcDyvkgV6jj2OLHKBDt3bjLIKFKH+wW
	 /stGK7bE6YK/y1RlKeGcizMbq2D1R7vOpKTmtGa41wGKmJd8U5EK2eJZ6YBolS93zb
	 D4rNF+2cFqD9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7853940292;
	Wed,  9 Dec 2026 16:59:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7796D1C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5D1A5811DA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nXQRXNA9scRz for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0CEA2811B5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:e38::bc08"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:e38::bc08; helo=smtp-bc08.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=kGIlTIrr
Received: from smtp-bc08.mail.infomaniak.ch (smtp-bc08.mail.infomaniak.ch
 [IPv6:2001:1600:19:e38::bc08])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0CEA2811B5
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:21 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl29y5fzyz81G;
 Wed,  9 Dec 2026 17:59:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835558;
 bh=XoYgSODjS7kZFrB5PWefJJL5uhGk814Ux9gSBE3zKmg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=kGIlTIrrlz784VkaDxoobVxhaTwTFTgAxIOo+fH17qowEwwXR7xNSFooOzLVh1f6t
 WaF8E0to/LuFBEzzhnYnCbsiHhzujRyuCt/DIx5FYMsI47PBcJOgZeHU5U4TyIMDAx
 Vau3v+C/ev2Wa0KG4uHHkdrTQ3RTknZEQjzdGBudlV+F66lEKQCE9w+IoLyfz55xXI
 BBkCo9s/rSis+3kk0ZGBo5n7lh7Z54SI0OddR1Bgg9imHTE6s+C0EF3Z530nlmPENo
 XXJR21v2jdTpzzsEGDlKNWgVbikbNbN6cmwAyT9298Dmvw4JnfRQ87jCpJuwmZOuEB
 aZsCRB8HKRZMw==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl29x2yRQzgdQ; Wed,  9 Dec 2026 17:59:17 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:58:57 +0100
Subject: [PATCH v2 01/13] binman: cbfs_util_test: fix
 test_cbfs_raw_compress failing on systems without lzma
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-1-1063ff54c402@cherry.de>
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

