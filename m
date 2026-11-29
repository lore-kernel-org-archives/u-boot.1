Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DF4606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xK2jGmDN;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=SGpWpKCl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 644636067E;
	Mon, 30 Nov 2026 07:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f9EOTobT363p; Mon, 30 Nov 2026 07:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F326A60684
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023073;
	b=GEi/PmqnjmnmTLsi+7LnO/lvprnYgsgcWLLKt8x+o5cbwJUe59TWN7v4ivGY0jDvfq2p
	 qqV9F6XG9oNnBp3Xv7cId2+3cxkiaw0ah4m5ZDTBkcpZbb89Bblm4rCX559LkoSFZ54wZ
	 i0rt2Ad8FRE6WwzVfTXiBTvxDSIGhHI2y3QyhetU3ULc0/K0F3mCfkXEu/PoEth+z9Vga
	 97HlE3dn6hl7hwAHM2E9OTos9B303j9lbacoeUVNMLuIlnmpL4TcjKekR3SOHrINe9+AO
	 cfMwUEs3m8UBPA/hfkULVdx1D2rNP5gInop6AOOewBtBz7aZnWVeGtum+vYB5bMnfZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=x8/5JaE+0m+rhgqOdRLS211XVEY8kyVhsUj0yuMXJ7w=;
	b=Ih+Ecc2V/bQMZYfm+dLQHt5lB82HMrxosaT86G4nAwWRtqRnXDl8eV33lJDbiVG3jRvL
	 3xOrB5MUkKq9w39c379X/xKFdyggKaWd1Ys1G+rZacdmhNWj+2n7bt39pZw1XUiuygmzk
	 pJT5G8VjSUUp8Ji/jSVmTXk+V2mJxN38Kr7rYFFEQ/HH6WUs8PAfgABjaqvbaAPAUXlgi
	 71opOzN5TTx7Ugk0oSuiE8tYDiQcF5aGgytPv77H2l8p3bEwYGTpq9kikHzZDh4tXt/Hr
	 nNz+tfOwsF9n/a0aQhH4vN9CxukUPZK564Ejelouzojin1kkwNkyseJlSlBWO6dJ7Ig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023073;
	bh=x8/5JaE+0m+rhgqOdRLS211XVEY8kyVhsUj0yuMXJ7w=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xK2jGmDNXdz2BNByn7PyC/d/yc6b8VJZ0Dcu6BOl4aKke/Xx5rkcmqvSQ3AjgnFjF
	 xPlwKg4Pa2dDqm2g7KFXblL981i/0+LjTXEo+Ae6Q81JmuS2FIx6rUiVS50pGOKeXM
	 piDXoe+CamomQ8rEsik00OwcH6dTTjRS0JuDagr67qU0M4go8rWVUA/Iilzye/L869
	 rI1wZ2962gtTnTVmjajzqBvFgda6lirGgIQ1BBdHx1YqIoUXktZRB8IdoBDWBcTGXx
	 yGGUoWkpkaz75EKjMlRZlE9hpUVZHht23uW0+xPPz1mI98m4EiM8ezx6MynZSCMdi0
	 7bYVRZ6ghWgAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F326A60684;
	Mon, 30 Nov 2026 07:17:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F314643
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:19:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F00D6400D0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:19:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gzx2B30hkR_8 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 22:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 061CD4007E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.136.65.228
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.136.65.228;
 helo=mta-65-228.siemens.flowmailer.net;
 envelope-from=fm-1329275-2026112922192323e2bdba5500020756-m538kf@rts-flowmailer.siemens.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com
 header.a=rsa-sha256 header.s=fm1 header.b=SGpWpKCl
Received: from mta-65-228.siemens.flowmailer.net
 (mta-65-228.siemens.flowmailer.net [185.136.65.228])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 061CD4007E
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:19:26 +0000 (UTC)
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id
 2026112922192323e2bdba5500020756
 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 23:19:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=Date:From:Subject:To:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Cc;
 bh=x8/5JaE+0m+rhgqOdRLS211XVEY8kyVhsUj0yuMXJ7w=;
 b=SGpWpKClLC/oHXvt8MoTGtcxoZtHC5UwCpgE3/SUGgBKOt/lKUiiTlQFMt+3QJsXPyn6YD
 n43YiYfJ+jgB9Y+TMC70xpwPt489LBaEiCXyGSGSSOEb8imPr+EVa9nD3zNeW79khAhmoR4s
 tlETRbxYcxxXVN9Ne8Kbjtsz4JE00Cnd+K7Mh/xM9j4wAvUljhDHZqINW4xvH5P8TaeqLovH
 Csj7TVwcdnZtZT1DyyMUGrpg3p20BcM6UkJlC4wqh+ejp/qfe69O/7KTrmgIzyWbqWSXVB5b
 d/Sq0EejDqEvJbkuv8JVDgL/ShcrbmoCCWUnsOd113TdFfExsXTrkxtA==;
From: AdrianF <adrian.freihofer@siemens.com>
To: u-boot@lists.u-boot-project.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 1/2] ecdsa: fix crash when adding a public key with
 fdt_add_pubkey
Date: Sun, 29 Nov 2026 23:19:06 +0100
Message-ID: <20261129221907.1015233-1-adrian.freihofer@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Adrian Freihofer <adrian.freihofer@siemens.com>

fdt_add_pubkey sets up the image_sign_info without a checksum
algorithm, because adding the public key to a devicetree does not
require hashing. alloc_ctx() dereferences info->checksum
unconditionally to allocate the hash buffer, so fdt_add_pubkey
crashes with a segmentation fault for any ecdsa algorithm:

  $ fdt_add_pubkey -a sha256,ecdsa256 -k . -n key -r conf u-boot.dtb
  Segmentation fault

The RSA implementation does not use the checksum in add_verify_data
and is not affected.

Allocate the hash buffer only if a checksum algorithm is set.

Fixes: 30238e99619c ("tools: add fdt_add_pubkey")

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 lib/ecdsa/ecdsa-libcrypto.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/ecdsa/ecdsa-libcrypto.c b/lib/ecdsa/ecdsa-libcrypto.c
index 5e69782424c..26fe24b8fbc 100644
--- a/lib/ecdsa/ecdsa-libcrypto.c
+++ b/lib/ecdsa/ecdsa-libcrypto.c
@@ -220,10 +220,15 @@ static int alloc_ctx(struct signer *ctx, const struct image_sign_info *info)
 		return -1;
 	}
 
-	ctx->hash = malloc(info->checksum->checksum_len);
+	/* No checksum when only adding the public key, e.g. fdt_add_pubkey */
+	if (info->checksum) {
+		ctx->hash = malloc(info->checksum->checksum_len);
+		if (!ctx->hash)
+			return -ENOMEM;
+	}
 	ctx->signature = malloc(info->crypto->key_len * 2);
 
-	if (!ctx->hash || !ctx->signature)
+	if (!ctx->signature)
 		return -ENOMEM;
 
 	return 0;
-- 
2.56.1

