Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14776606A335
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JGRV5dRH;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=KgubFdg6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E428D40B51;
	Thu,  3 Dec 2026 14:04:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o05JYfnKoNcW; Thu,  3 Dec 2026 14:04:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C22040B52
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306665;
	b=sZ3V5d0ye45zs9STmqmdM4m/uxhahhQ/ghGcAw4V9lQwLPWb/EAzLnm7Lk2HbqFlC5JW
	 dLfrLu8mVE9NCZkKykGQao6iInzGkOkawf+GfgH/cv3wLQwIAM3UokNp6UjIrgSx2QCNo
	 tMDqqtcdTEwQPj41uBnr8km4VyGqOZ29Ndexj8N4sC47OLeBueY81E0DfQUE7OetYr+n3
	 yyZKIPNbE9ULgZlKkesUEbflaBUE4ZaLAW2nDRAjJz21vT3R5dHNqZlUrT/lnKa97i+6U
	 PyRvCHrYIYvgWlqDTUMl7sq+VXpTDh7IcNJwjespT/fog8ob4OuAses9rqKmrfVE5zA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CkJ9CTXmVLeXa0oXUzVWSE0ULOdKI5ntr5Xm+I9h4nw=;
	b=dHjGK3tgI6DzOt94kC9ipbkZEtGZe2wvxP809atEePqPKFgX2PkepCZlYMCFvYE+VUpY
	 2LXIsi8i5yP9NavjrTATAk38r3EywScQ0Om/Oa58/fnnluZWTFhrewQkgBs3ik2j8sayi
	 1FyKV5ecUqTQuDj6EVLWmoMErQxowrPx2IjDEBRHJrODNaztSOTj2ePyCS3Nwt9enn18+
	 gokAZbZIx12b0iMnPWdXYRoRIoh7tSuIohwxvlKAITLcGIJWSLgoUkYmLTcp9g382Hk4b
	 wvjjCxY1x+Q9JaVlEjuBIGyfdBq4xKloR+eHVMjJ0zYHwfXgEwSRjMD78ZC+CADUYeQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=KgubFdg6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306665;
	bh=CkJ9CTXmVLeXa0oXUzVWSE0ULOdKI5ntr5Xm+I9h4nw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JGRV5dRHxkbIN8E9JP1In6PLYBfG9qyGZVQ+XZaD/UFUDl7EKnpTqTX0zCR+d82Q4
	 vIMkQEN51TwIcnKOlbQU7rlhR5ceFE1Bk1JTCPm/u0lJTAQQGaQ+ENTcXPI+CqRs5d
	 yTYntxNj0ARn1SqrqQud0WYdMNNhM2R1XuCt+Ph6Xi1vIMb7ZqrVZcwKgw3D58Pu/e
	 FoTKctaRtd0u74aqNIA4qJf1+xgit41PaDm8moWXa70I7cJKUytvHw7B7/UdqE5jeq
	 ZaD4Kq08OCOgVmMp/1KjDMYwHXoX3yAHoHXY4W//ZhEHq8bhiDaL0cRdfeMBy8cBgI
	 zz5uhhojR1GUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C22040B52;
	Thu,  3 Dec 2026 14:04:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D92D62FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CBB1140A8D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HBqiQxmkBVzR for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9CAFD40AF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=84.16.66.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=84.16.66.171;
 helo=smtp-42ab.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=KgubFdg6
Received: from smtp-42ab.mail.infomaniak.ch (smtp-42ab.mail.infomaniak.ch
 [84.16.66.171])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9CAFD40AF9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:17 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZm1K85z187h;
 Thu,  3 Dec 2026 15:04:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306655;
 bh=CkJ9CTXmVLeXa0oXUzVWSE0ULOdKI5ntr5Xm+I9h4nw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=KgubFdg64ZMNkj/LnNBkViq9HtJ5tx8LL9xUO46TMxpHSEZcdxGxwxi5tI4Bwlidl
 Dva+JMUrqCYMVEYhMvko6mIdeS1h4Y3h8enhJllevyLG4H/vUsiMvTEcZelE0vqpYj
 UC0ymuakRPM1HEh25MTCgv2SiXfahyFpeecpoJKkMGJZEpzzXmTbXI5pZiH9LQU7Gj
 07ka40TggrF14fMz7sOdQojpNgLdkNIutswRIraCFrtbyZs6tMV6MPCMeb/zd18uWJ
 LmP4przF6GlFAMec2hUXMJmbxU/WyNrp92XH6bR131IMmc7dIwvw8690gFYOwUANdE
 PRtXY6+Y/Ktiw==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZk6hVNzbQM; Thu,  3 Dec 2026 15:04:14 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:44 +0100
Subject: [PATCH 06/10] binman: test: migrate FIT signature check to use
 _CheckSign
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-6-eb7dcb980c12@cherry.de>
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

Be consistent across FIT signature check tests and reuse the same
logic to validate the FIT is properly signed by calling self._CheckSign.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 8c6c190a22e1..db3334de1619 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8558,11 +8558,11 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature)
             self.assertIsNotNone(signature.props.get('value'))
 
+        fit = tools.get_output_filename('fit.fit')
         some_dtb = tools.get_output_filename('source.dtb')
         tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', self._indir,
                   '-n', 'dev', '-r', 'conf', some_dtb)
-        tools.run('fit_check_sign', '-k', some_dtb,
-                  '-f', tools.get_output_filename('fit.fit'))
+        self._CheckSign(fit, some_dtb, 'dev', 'conf')
 
     def testFitSignEngineNotSupp(self):
         """Test that attempting to sign an image with FIT with an OpenSSL Engine
@@ -8714,8 +8714,8 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature)
             self.assertIsNotNone(signature.props.get('value'))
 
-        tools.run('fit_check_sign', '-k', pubkey_dtb,
-                  '-f', tools.get_output_filename('fit.fit'))
+        fit = tools.get_output_filename('fit.fit')
+        self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
 
     def testFitSignPKCS11Object(self):
         """Test that image with FIT and signature nodes can be signed with a
@@ -8803,8 +8803,8 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             self.assertIsNotNone(signature)
             self.assertIsNotNone(signature.props.get('value'))
 
-        tools.run('fit_check_sign', '-k', pubkey_dtb,
-                  '-f', tools.get_output_filename('fit.fit'))
+        fit = tools.get_output_filename('fit.fit')
+        self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
 
     def testFitSignKeyNotFound(self):
         """Test that missing keys raise an error"""

-- 
2.56.1

