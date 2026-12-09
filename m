Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A253B606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ODc039SW;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=QZAw7uaG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7880B40780;
	Wed,  9 Dec 2026 16:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9EbJotn42YLQ; Wed,  9 Dec 2026 16:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 794EB40312
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835571;
	b=qEHJgENYJ0WP2tZ7zNK6ISze67TokyLqi1LbPMHuikhFn8CkMRxytSovHtX3DGatb1bi
	 /6CDSyKROLaIaxU8VX8XjW4RLt2/7y8d82hmOO9t9tUThrxr3Q/n7IwMq3p1YWu0TE/M0
	 LAEkx8h6GQMnw2VCnM//9RZfrGkvrL6rS5FtLHX8WSnsAhQHZuqb7ANT5RLevRrxYg/sc
	 AunQprahNA6WWaylKfVdCIdzmQqC2C03irfyYOHBI8wxNgKBEqIsO2JZg6IZauQPL18Fe
	 3DYKFvLelRCs7YIwSWDCenrRKBT+CGjF93tti7lJJeQiKWd5z8uAWgu8iNPUUd1T6oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835571;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Co8jOc3BMTE7hl2DzVN56ieW+mYHAsDj1fV5kgdr+r4=;
	b=hNezEKQHmgsLkiO57UBwm0tKCnXma7Rj0hHrnvoPnyJi7mz5R+kTtfXD2NCExBi2wDrc
	 LKHc6F7LMktsxjQvWmnDbI9sgOjnt8FGr5XdSdBVUirgOTE9HXEBNbhoSg4NlbOXW/Qs/
	 sYRVolXFayjN7kiIhFqGAAJXluTuOREyyuTsDgHO6FWr8UfJzMga9zUk0FoKLGknEnlJ3
	 aMLrPtr+wknm7iMQON9TlnHg2d/su8JnvVBnBmu2GkvEq9W8mrdQC+17rvVQsGHUnu1a2
	 9MCWmxqUXXf8LawyOJhm2KP3TKHsWHbRzGyCWxPpOSRPe4MU6Z9Lv5nmd74A0DiZBLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835571;
	bh=Co8jOc3BMTE7hl2DzVN56ieW+mYHAsDj1fV5kgdr+r4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ODc039SWHL8tuzd3Ua2IrLkq4gMR6He44MEQt+QU3tMsIGUQuKn+bPN1eur+JE3v9
	 hvcL0FcN0AY2ZvCHp4+uHciWZQqLIb4I/8hsSt5YhBsQ7kpmNf6zNjV2BaaywkHFkE
	 woAlkgYcpEQ4ZXOlW+eCes2lrDjI9Yj7lwi+QZHX2cAavfI64KTKWd8ErGwBIN8Rzn
	 vdICLDAmpqHBqAY5ODTmBYaGkz1Y8jY77cYMLFBZXcp9TkaPiwBX0TvmMhYGiVtZ/8
	 R/Jolqmqr1je5CD+yVaNstC/OOkw7qIidBKoArZ2wQyzMd3Hd1xZPikYnky9cZiZBp
	 s2aEJmhHSM1+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 794EB40312;
	Wed,  9 Dec 2026 16:59:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D66D54DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B7BD1608DA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GqDkpw9mHbry for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3DC68608C7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:7ff8::190e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:7ff8::190e; helo=smtp-190e.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=QZAw7uaG
Received: from smtp-190e.mail.infomaniak.ch (smtp-190e.mail.infomaniak.ch
 [IPv6:2001:1600:19:7ff8::190e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3DC68608C7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:24 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl2B11w3Bz6MZ;
 Wed,  9 Dec 2026 17:59:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835561;
 bh=Co8jOc3BMTE7hl2DzVN56ieW+mYHAsDj1fV5kgdr+r4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=QZAw7uaGsS6tTeJzqpbt4EvZ8TlYpFE8sqrg0sRIHhlsO69F9WY4Gj9KHz0fq5u1Q
 S+F18/WkF8EM0cD7DGRdifkKj3T1r5cjnGufIvc0kClHmOl6gHK+1W13A9QBDYyzoo
 y85Ws1v1GO72lBpJG7UCl03e5GnFeru+4lj2wU3yZVv52WLMMvGLiQoPB0IYnH6ilL
 V/WjOTVsJ1NJ/Ore2QEstw6VDF9KfdKaB09s4T/I21j0a2U5vR2QlSrocYTU29g3Rm
 rCkKctTVsPiFuvQ4OK16+dcGUhADuIxTW2FunQVxufUNpi+xNH+2JmcRhOjNP0428p
 +/O4jXxEG33OQ==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl29z5TGDzgFw; Wed,  9 Dec 2026 17:59:19 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Wed, 09 Dec 2026 17:58:59 +0100
Subject: [PATCH v2 03/13] binman: test: skip testCompressDtbPrependLength
 when lz4 is not available
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-binman-test-misc-v2-3-1063ff54c402@cherry.de>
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

fdt/compress_dtb_prepend_length.dts requests lz4 compression so we need
to make sure the tool is available otherwise the test will fail.

Skip the test when lz4 is not available.

Fixes: 6aa8000e7400 ("binman: Add length header attribute to dtb entry")
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 369648c41dad..ecd1e8095dee 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -6291,6 +6291,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
 
     def testCompressDtbPrependLength(self):
         """Test that compress with length header works as expected"""
+        self._CheckLz4()
         data = self._DoReadFileRealDtb('fdt/compress_dtb_prepend_length.dts')
         image = control.images['image']
         entries = image.GetEntries()

-- 
2.56.1

