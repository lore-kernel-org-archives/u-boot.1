Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33450606A330
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mKvhmu8O;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=mYjmVpuM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 114C281255;
	Wed,  9 Dec 2026 16:59:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fUnCeQGaHc3I; Wed,  9 Dec 2026 16:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 555E4811DD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835573;
	b=KD+dLsJXxaR/ddJgDGy4d1Hr8IeyLkksbr2dSVcvRmLHxujf/9uVO343hOKUwQtuWRU7
	 tcnPoJLoUxAJsBpRwrnMC68hoYuHNhDYcyPEyH3VBoNZ2FPbBO/cHCwRY3gu48W6K2RkF
	 OH5LCcUp0GGeQJ2LcCOzp+l3pBT9qubOH/DhCgic55c35LcvSzYNl3V6bP1ts7VTNrXXa
	 Qx1AASqatg9NN83fLggYl+QvWvaWMAHgzFOOwUqdK1t7d/X/Kj/lcWXVo1O6H9IaXjSD8
	 XJqepFLvUPT/WqabiixvY22o3AVubJ+3A7iJ5rGLm7GzQGnfE9mqdQ8UWTc1HQsXaEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835573;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=g7s4pp5f1WNnne+cSVsDQOO65BdG7oQYmTTxljLFT/4=;
	b=kG9KvFR/AfROfu5z5pGtksYd5EVMPkLGuXH5fFOswYWn7uTWKWFwftPNj/ejBgXsYkcd
	 Uvb8HiLf6A/arBnuIlEy69NU+q7a38tjLVlt9RyKQdL5tNOubZvWTGDwpPgafFGBR3jTn
	 F6vKkNf+BkN+/801xytD7VYC5n9qUJYL4hSwSNNYpbHdSQNq9/+uHLropXmZlptFzG2Ht
	 yKPFXO0n0TdEwrgzwimxUvIJkKX09211rOK6lATB7+8YB8YRB8gpeEAffYwBg0HhW95ZY
	 obf9zyLsrQU2vaAGkg7brunxGsqg0gdrvgfVa1qJuD8un+LIDNpFVvLmlMnoBUQF1jw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835573;
	bh=g7s4pp5f1WNnne+cSVsDQOO65BdG7oQYmTTxljLFT/4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mKvhmu8ORiStSvw1DY210+fTeuZdLgdotkpN0fmdlgF/Xk+75vy7ejWafa6CFVmT5
	 HOV41E8IWb70d6It4q2dF9fihCUXnzOVPSEZ9+GF1HhfL49ra/8eTYiKjs6v322tZU
	 Hr292DcOWse7CvdMFx0zs2EycNazxwRNMkqoztEW2PIguvXz2Lr/F4YGANC2BrLaYU
	 kFXB2eLdje003bCpvVJR6I4ilbSrMlSVZu3nI98ki/4BWtJwLhyusneCW5VJp+rNEz
	 2teQ79sv4bVKa6nTyjies8Tvt3r8rtbP0vNzEXp7Yeyse0kPtq5KGDdPyJeV58eJNi
	 YJdPFQQHBBwMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 555E4811DD;
	Wed,  9 Dec 2026 16:59:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 37FC62BD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 28AAA400B8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XztKKMvQY0we for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4EF8740048
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=84.16.66.169
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=84.16.66.169;
 helo=smtp-42a9.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=mYjmVpuM
Received: from smtp-42a9.mail.infomaniak.ch (smtp-42a9.mail.infomaniak.ch
 [84.16.66.169])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4EF8740048
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:25 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2B24gLHzvY8;
 Wed,  9 Dec 2026 17:59:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835562;
 bh=g7s4pp5f1WNnne+cSVsDQOO65BdG7oQYmTTxljLFT/4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=mYjmVpuMcmtOQzJ9BKsaCamU8wBJTJQFYQEJ4UBcq+scYno66KnnvPl3QP0Yi6/lH
 RTRj+7NIHIc8xJcQzAWbOQCPYtdqMj4KVa1V8OKd38be1efJnjryawBtkC2y9zCIy6
 35AgFAGDF6wSZkpbSji9DTngj1JWIlrdtgaTYB2S5ffNFXgroYIsHa7425fvQsQxQW
 5FT1oV3c8QTY0jMfscLzlTRGWrFnHBkqaX6aqgD316NS1Jn45902PLiUFjZ+9Fw3U9
 VWx0PHbBQu3+2fWIPI4rRyex0eAIjKRCnU+qzIygBSWdi7+uFeBrBnQZsB1b1FBiKH
 BGaC7SvTXuzlQ==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2B10wV8zgdR; Wed,  9 Dec 2026 17:59:21 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:00 +0100
Subject: [PATCH v2 04/13] binman: test: skip testSymbolsCompressed when lz4
 is not available
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-4-1063ff54c402@cherry.de>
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

symbols/comp.dts requests lz4 compression so we need to make sure the
tool is available otherwise the test will fail.

Skip the test when lz4 is not available.

Fixes: a96dda1a70af ("binman: Allow image_pos to be None when writing symbols")
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index ecd1e8095dee..3742b3cc6076 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8109,6 +8109,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
 
     def testSymbolsCompressed(self):
         """Test binman complains about symbols from a compressed section"""
+        self._CheckLz4()
         with terminal.capture() as (stdout, stderr):
             self.checkSymbols('symbols/comp.dts', U_BOOT_SPL_DATA, None)
         out = stdout.getvalue()

-- 
2.56.1

