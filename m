Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD84606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Glnqdvd5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E5D540CCD;
	Sat, 12 Dec 2026 07:02:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nqVp4Cc3bipj; Sat, 12 Dec 2026 07:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC03E40CCA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058956;
	b=Rn72mL9JZEhwlByqzDf19rr0usKgLiOIA5mQ9DjkZnH+2fAVuKoUENKBnHBz/JQNPjGK
	 2c+Q3V/xwOWFq+MaVMj+6rtxl4c3H0k7FlBtBsaNLRk1uKFKQh5bddtYiKRmajXCoTOSA
	 /hsBcwnFA3utdi3gWQEPJVDmFDpWJcn3THcqt/WJhqIcBIuG+HaufBl0fWwnqV4JbSv4G
	 Dj4mPqvvx+FKm3H9iZth3HieLxjZxzxAVy6L2iuUEt3jkYFsVYQH3TWcsFIw5QTMRVGG0
	 XMvpM9KnC3v6OdBGSyWWpo4VRY7JJRBNkCvrbtqb0ZmZtdXuTqaY9FDGblWUecdDt+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058956;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Authenticated-Id:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ofYs/rYb2IX0+kbcRQuT/8TaLTLXrMcPfzi8vfMIUr4=;
	b=E6f6qD/bcuusKpE6Weqgcz/WgDFL74DAgEH4ks+768cks0daRkUS5AXiaARW4aIkDUUY
	 FPyyjRAYeeeSARuiOneu9VWSwgIzoOFOuDPa4ZFk/rE204Y370DUCfBaU+JkGYk+PDGMs
	 s/D/xOGqIaQly3Aq8K/7S0uEc3+JkvUukbM4zP38SaYCHJ1nQiJ83D8AbxKRhvOuDufCd
	 dbCs2mpL1xmjj8MtZEGN/Djw9p2tAPmls+Rpk5uY1ktMMVObxEy8jf115UrvC2EkFxRkm
	 M0ubEngcgF08D0uG/B8j7yuATnDnWeeGnDXocgffrlMrkJ13jdwrDU1Hp7aHW3qwjCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058955;
	bh=ofYs/rYb2IX0+kbcRQuT/8TaLTLXrMcPfzi8vfMIUr4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Glnqdvd5iLVQFzgH5CPKNS/XQzWfJI7n0RUykdYLHAEUz/PY3OgprIEqjR0hGnDhf
	 Cu0Ck04j46+00MkFRa8LQbjVrwwxQWFLQSnYaVWJzyv3Aq2lfiqUPKLmv7mAAsjY77
	 H3aJiHOyf5K0TUU9rTzaaoNSTbQO/2QZON95bXHsuvC5Kv6omuZTdAFGZ/d7l5z5dB
	 27SKAWipYecjSx/Xt09wUEIwEZuQFUAixIhKhIKjiyGxDh2pMXBowE0GNGAjet0LTG
	 nvsCqmXlJIThWAsn5RuRKWoKFXoQyMW0OvgYAIkBKFpJNQw/HLVNV/GJZNBdaIUcoH
	 8GDzxEPpFAbGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC03E40CCA;
	Sat, 12 Dec 2026 07:02:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A631372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 671EC81339
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m0zCFB3NXl-9 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 17:59:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 90AFD812BC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=213.239.133.36
X-Greylist: delayed 1322 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 11 Dec 2026 17:59:04 UTC
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kubik.pl
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.239.133.36;
 helo=mail-e681.seohost-mail.eu; envelope-from=piotr@kubik.pl;
 receiver=<UNKNOWN> 
Received: from mail-e681.seohost-mail.eu (mail-e681.seohost-mail.eu
 [213.239.133.36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 90AFD812BC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:03 +0000 (UTC)
Received: from static-46-238-236-132.awacom.net ([46.238.236.132]
 helo=localhost)
 by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.99.5) (envelope-from <piotr@kubik.pl>)
 id 1xc4Ya-00000005Q9q-2J2I; Fri, 11 Dec 2026 18:37:20 +0100
From: Piotr Kubik <piotr@kubik.pl>
Date: Fri, 11 Dec 2026 18:36:47 +0100
Subject: [PATCH 1/2] gzip: fix the description of lenp and the return value
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-pstore-deflate-v1-1-eba15f9a4133@kubik.pl>
References: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
In-Reply-To: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Piotr Kubik <piotr@kubik.pl>, 
 Aristo Chen <aristo.chen@canonical.com>
X-Mailer: b4 0.16.0
X-Authenticated-Id: piotr@kubik.pl
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gunzip() and zunzip() return in *lenp the number of bytes written to
dst, not the number of bytes read from src. cmd/unzip.c already uses
it that way.

They can also return the error code of inflate(), not only -1, and
zunzip() returns 0 after an inflate error when stoponerr is 0.

Signed-off-by: Piotr Kubik <piotr@kubik.pl>
---
 include/gzip.h | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/include/gzip.h b/include/gzip.h
index fe8e21dc2..57abe5a6a 100644
--- a/include/gzip.h
+++ b/include/gzip.h
@@ -28,9 +28,9 @@ int gzip_parse_header(const unsigned char *src, unsigned long len);
  * @dst: Destination for uncompressed data
  * @dstlen: Size of destination buffer
  * @src: Source data to decompress
- * @lenp: On entry, length of data at @src. On exit, number of bytes used from
- * @src
- * Return: 0 if OK, -1 on error
+ * @lenp: On entry, length of data at @src. On exit, number of bytes written to
+ * @dst
+ * Return: 0 if OK, else -1 or the error code of inflate()
  */
 int gunzip(void *dst, int dstlen, unsigned char *src, unsigned long *lenp);
 
@@ -40,11 +40,12 @@ int gunzip(void *dst, int dstlen, unsigned char *src, unsigned long *lenp);
  * @dst: Destination for uncompressed data
  * @dstlen: Size of destination buffer
  * @src: Source data to decompress
- * @lenp: On entry, length of data at @src. On exit, number of bytes used from
- * @src
+ * @lenp: On entry, length of data at @src. On exit, number of bytes written to
+ * @dst
  * @stoponerr: 0 to continue when a decode error is found, 1 to stop
  * @offset: start offset within the src buffer
- * Return: 0 if OK, -1 on error
+ * Return: 0 if OK, else -1 or the error code of inflate(). With @stoponerr 0,
+ * an error of inflate() also returns 0.
  */
 int zunzip(void *dst, int dstlen, unsigned char *src, unsigned long *lenp,
 	   int stoponerr, int offset);

-- 
2.55.0

