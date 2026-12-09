Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CECF606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DIMvonkI;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=f4qJFcW3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFB878149D;
	Wed,  9 Dec 2026 16:59:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pGiPMfhUYZEh; Wed,  9 Dec 2026 16:59:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3FBA3812EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835587;
	b=r3FmWy9ZALGXH02Vlt+9AFBSvYlwm3pdwQ4UgIQmD+e8bEyv18dWFw8yvjNim40ez8Gp
	 LHSmDLr6ibRna9xeC5cWimk5evg1fAmcr6wXG6xBtCb3xU6wLX5MOl2z9iaP2voN0I8yr
	 VL6IgKfl8ROgrKIFtJjbCKiBuAkeWAriPI5X2qW285u0tJLqIpAHKFhS1vzkyAPqwtVj4
	 RvMAz/T1cF1hBb9uWK5TuILgi62xJLidzpWcof2WBVMVNFcwUykD6WksrU3knGJOaOUtH
	 QsXTRjyvivyKUD7DNLe8ADnLj4Ly3K8Lrv33J6I2oshg6UDwtGxs/KcmCaaioJO4mjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835587;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qayqylKAd5nsSS1NuEH+TBtI40ZsBHYiRLh2pY+digg=;
	b=pygKAdl7nCNPJv/QZvsB0TC+wICtxrxeIZXuuWg3jyOt3PdVDQ0zegtX1Z0tEmI456F4
	 Ax9+bJZDUmzqpJ48fEp52QukHiCnj2a8xmHJU7Y+nGN9kFTF551XjobbQsxf8xTSF7V9m
	 uNf+Smc19hYU60Fdqt6EWrsBq3NytMN5bgOEgjxIoqlbpZYBfBDPlXhX4deqYxdFHmAo9
	 52jRcY1tY6H8nOH1pCbYtbCgurMPyPJ3ftIa3Lzo2FR2VRLc3B8vVq2bvCdYz13tpyC9b
	 4jgk4ULct8zYsk5xVVGnwbArVQaydyUhBpto+3DFpN44IX1PLZcVTzakdnXrwu6igbg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=f4qJFcW3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835587;
	bh=qayqylKAd5nsSS1NuEH+TBtI40ZsBHYiRLh2pY+digg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DIMvonkIlEJ/6FUU5c5qeCx+R9/9jucpl5T9h3nf3WYhta7HnATiDsQaGkul9spOW
	 Fhocmb2pK4DoppyB03wZunemCZ2I6dAA+FDbKahdKTdX93EJ+pPHKRovubLrXQ0qfj
	 oasN3ZSMDPtdiRUebtz4fDCfZv5VAkIVor576DrfPLK42Pa3VrYHekteFU5TZH77WK
	 VWCRDC/z3Zirr7V6cCcyTH7Zmyw58BJToJIqZGlSSyzf8BxQDghwoec3odimrc8GqQ
	 k7sCl+HbHNMhtDSV1GU2mmpgxF97WK2+sMUTpW+FOwdMh0yVtZdc0Lu3jww9hYZDJY
	 MSqegYDi4BLPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3FBA3812EE;
	Wed,  9 Dec 2026 16:59:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 44CDC2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 27E4381226
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hn_fkQHuRw8X for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D821811DD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.125.25.9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.9;
 helo=smtp-1909.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=f4qJFcW3
Received: from smtp-1909.mail.infomaniak.ch (smtp-1909.mail.infomaniak.ch
 [185.125.25.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2D821811DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:33 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2BC4kRtzykD;
 Wed,  9 Dec 2026 17:59:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835571;
 bh=qayqylKAd5nsSS1NuEH+TBtI40ZsBHYiRLh2pY+digg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=f4qJFcW32QSmUOPGX378sWnViSFpcoCwNHGdcEdCofY0Q8be26uw0HbiWlj6opM3j
 weIgrKxXxx4J5rlLLUFrkFE9d8NDOvAhu/ZxgwclT873dWVM5gTnRw8dA0QXuQFmf/
 vSyluGTODMv18130wBOitFVGGuaEO0oaqyZ6G3XIlCCX7r2eQCt4XpQguC1y7WmCK1
 1AdeSdPgXB6lvMaxvjsUTgbq9nfMEnHX5EVHcb6N6ffrZ2RLQM5d/JNGtbx/ZJnhUV
 +oFrzICnigAPgtwz8YzNSQx5LXLSDhnuwFaRVL+3KcBfFBrKAfN6i3AtLv5QUKk/z8
 1EBiGr0h1pIuQ==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl2BB1pmTzfnH; Wed,  9 Dec 2026 17:59:30 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:59:07 +0100
Subject: [PATCH v2 11/13] binman: test: check image signatures for signed
 FIT images
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-11-1063ff54c402@cherry.de>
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

The FIT images generated in these tests actually have both
per-configuration-node and per-image-node signatures, so we can test all
are properly signed in the same test by simply adding an additional
check with only the "required" property of the pubkey DTB changed to
"image" and run self._CheckSign again with the new pubkey DTB.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index c16c02bafdfe..690ed0c53d68 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8487,6 +8487,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
                                                 'sha256,rsa2048', 'conf',
                                                 'pubkey-cnf')
         self._CheckSign(fit, pubkey_cnf_dtb, 'rsa2048', 'conf')
+        pubkey_img_dtb = self._PreparePubkeyDTB('rsa2048', self._indir,
+                                                'sha256,rsa2048', 'image',
+                                                'pubkey-img')
+        self._CheckSign(fit, pubkey_img_dtb, 'rsa2048', 'image')
 
     def testFitSignKeydir(self):
         """Test that the keydir EntryArg is passed to mkimage"""
@@ -8568,6 +8572,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
                                                 'sha256,rsa4096', 'conf',
                                                 'pubkey-cnf')
         self._CheckSign(fit, pubkey_cnf_dtb, 'dev', 'conf')
+        pubkey_img_dtb = self._PreparePubkeyDTB('dev', self._indir,
+                                                'sha256,rsa4096', 'image',
+                                                'pubkey-img')
+        self._CheckSign(fit, pubkey_img_dtb, 'dev', 'image')
 
     def testFitSignEncryptEngine(self):
         """Test that FIT image binman is requested to sign with engine does not
@@ -8667,6 +8675,12 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         fit = tools.get_output_filename('fit.fit')
         self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
 
+        keydir = os.path.dirname(pubkey_dtb)
+        pubkey_img_dtb = self._PreparePubkeyDTB('test_key', keydir,
+                                                'sha256,rsa4096', 'image',
+                                                'pubkey-img')
+        self._CheckSign(fit, pubkey_img_dtb, 'test_key', 'image')
+
     def testFitSignPKCS11Object(self):
         """Test that image with FIT and signature nodes can be signed with a
            PKCS11 OpenSSL Engine with a specified object="""
@@ -8745,6 +8759,12 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         fit = tools.get_output_filename('fit.fit')
         self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
 
+        keydir = os.path.dirname(pubkey_dtb)
+        pubkey_img_dtb = self._PreparePubkeyDTB('test_key', keydir,
+                                                'sha256,rsa4096', 'image',
+                                                'pubkey-img')
+        self._CheckSign(fit, pubkey_img_dtb, 'test_key', 'image')
+
     def testFitSignKeyNotFound(self):
         """Test that missing keys raise an error"""
         if not elf.ELF_TOOLS:

-- 
2.56.1

