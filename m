Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE77606A692
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pVPFPGgj;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=j26QNWwy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CCEA822AD;
	Thu, 17 Dec 2026 17:41:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ta74ybk3q20c; Thu, 17 Dec 2026 17:41:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1C04382264
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529259;
	b=tI20vULnhbMqCq+VhbjUiJU83NjLKLV0FYMdOV6hD1K0s1/5YE6lL3CO9GnMB+VVqI2q
	 /lM8Jb449bLIAyMGprzAkQ3iKIivGAaA/zCt+61Db4z5AiRamqJ7t3i1EfCloAjnqfKK8
	 q8i4wAo6qTbQoSPLyfS+D6wHweNeEIk7vIx4GRA9vXLMVyRC2PdQtrV5WLhjexCJvQ0k7
	 7F6alewxkZyA1HuzoRrfjpkZl6JdnLVW7+Z7LpF3JjU8hG7kxbs36PFPcQy5p+A1Ve2tb
	 gcOxWAeGM2xYnDzszhyTI0SMletgMuo5oNNkVbSe2SMrdgDzC5jsO/EnfykgrfjSeow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fTgYslXlYUHHZbkwBhIFrgaKTaR5gdv+iqpEEyjZS6o=;
	b=BqMq9VM6mQ7ro9oihtZbUUCIMWbCq1tYMvhUWJ9UYFCcRjfdCShHwKVQwIKtk2/nMUlk
	 HZ/sVLHkAGCHyjR+C3fIgXbNqTGFkX8HaRmofcFmMQ4/VF59U4SnJwPY8dxfEW9eIpfin
	 LQ3ePgwSJ5Wb16iAN/v4WobutCxj5nBGmWaqs9sqesfkjG0ZYzNEBAjCDJpsGDZ8iFRbS
	 3DpxxlZsM8JLXI7XfnxttqlhQJHO7smZGlu46bdnevvRUTB5i708b1n0WHTl6ouUvH6xR
	 K4xvYw/MluyU70s0nPzP0iAKM3G30jIrP+D7KNsa0zqB1/agQfrxrY2RZlvckTCDxyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=j26QNWwy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529259;
	bh=fTgYslXlYUHHZbkwBhIFrgaKTaR5gdv+iqpEEyjZS6o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pVPFPGgjgLOPnNDVD76jZwmwxTRFewVfLSpBLIYF7+xCn2B+lSiLDSh8hqH2ZVkdm
	 j1MZZ+B0al7egebAdeuXaQg3FvOnqNCuI8ywGP1V76JINNOmavrt73hRvvvpIg7DC1
	 4iuykvlZI/fa/xsGgSTrNTCLSFEun4dDadLMgDd6dzEAm3Yhp+pkc731b/jaoF7FlI
	 BcQ+YECk0t37SLRC0Ak+ffglfbw/szzE9xN3w9pg0icKd8glE3Jtu3cMwD1uSBGZlR
	 XnM/lY60NkhaOKQ8o5b6GXa9/COKWDFvJHUEvfYpy4PcMRq37/Hm/KxREFCxSvXwX8
	 lJk7e2+qz0ixw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C04382264;
	Thu, 17 Dec 2026 17:40:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A309111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 203F082024
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q8DApBJdnTD6 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:40:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABB5482167
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:e38::1908"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:e38::1908; helo=smtp-1908.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=j26QNWwy
Received: from smtp-1908.mail.infomaniak.ch (smtp-1908.mail.infomaniak.ch
 [IPv6:2001:1600:19:e38::1908])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ABB5482167
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:54 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch
 [10.4.36.107])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqykD6hzpz17J0;
 Thu, 17 Dec 2026 18:40:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797529252;
 bh=fTgYslXlYUHHZbkwBhIFrgaKTaR5gdv+iqpEEyjZS6o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=j26QNWwyGEKv39ys5ARGZUHwbDzknAyIFgyo5yUSLQqBOvDVtAXUkR4mQozRFq1Gn
 ibqK81EaDEcoJO5SiOjnHqqFsh3svEkViR348PYyo7UP2r0E3zhN/I/0/aOmJMKF8J
 lPUGl7xUBnnP6ABfMisfNpLa66Ym70VA/TFQApln1v1PX6COosyeB76VJ3dl3++DyD
 Y7JcXk6P6TNZ432Lg5KmfdE1YiSAHoF4x46rYxxGdHb0LV2+yUPU0XLjkX8Ss83b9P
 g9AVACaIyPzdocymTXsgIhUFCmOWARjVSigfeXJeCN0wJ5NeNT9gRNcgoWPwVOIfMc
 4LiCD7Fay2Eig==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jqykC4nc0zcGB; Thu, 17 Dec 2026 18:40:51 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 17 Dec 2026 18:40:28 +0100
Subject: [PATCH next RFC 3/7] binman: update KEYDIR description
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-openssl-providers-v1-3-c507643fc201@cherry.de>
References: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
In-Reply-To: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Eddie Kovsky <ekovsky@redhat.com>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, Yao Zi <me@ziyao.cc>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>, 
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

With mkimage -k now supporting OpenSSL provider URIs, binman can
transparently support signing with an OpenSSL provider, provided we tell
it how, via the KEYDIR variable if using the root Makefile.

Update the documentation for KEYDIR to reflect this.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/binman.rst | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/binman/binman.rst b/tools/binman/binman.rst
index 3a860421a697..dc730c197803 100644
--- a/tools/binman/binman.rst
+++ b/tools/binman/binman.rst
@@ -2162,9 +2162,15 @@ BINMAN_INDIRS
     `-I` arguments. See :ref:`External blobs`.
 
 KEYDIR
-    Sets the key directory passed to FIT entries by adding a
-    `-a keydir=$(KEYDIR)` argument. FIT entries use this directory for
-    mkimage's `-k` argument when `fit,sign` or `fit,encrypt` is enabled.
+    Sets the `keydir` property passed to FIT entries by adding a
+    `-a keydir=$(KEYDIR)` argument. FIT entries use this property as
+    mkimage's `-k` argument when `fit,sign` or `fit,encrypt` is enabled. It can
+    either be a directory if it looks like a path, or an OpenSSL provider URI if
+    it looks like one (e.g., 'pkcs11:'; typically, the provider scheme followed
+    by a colon).
+    If the first directory in the path contains a colon, please use an absolute
+    path or explicitly start it with './' to avoid it being detected as an
+    OpenSSL provider URI.
 
 BINMAN_TOOLPATHS
     Sets the search path for external tool used by binman by adding one or more

-- 
2.56.1

