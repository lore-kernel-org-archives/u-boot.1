Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F258606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 22:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ykc5GnN7;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=YRXrraoe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CFBA60AED;
	Tue,  8 Dec 2026 22:19:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ed81k19Exdwk; Tue,  8 Dec 2026 22:19:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0756960AC7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768346;
	b=p6XZVX/N159StSxZOnpnu1USgilLmRkDw8D3uv2utLNyJu4TBScARp/Y3yY9PJ3PQAvz
	 dlCu8CN2ihGisaSeU9biYasBlyHCa2LUYCFZHmblsnAdBkXucMu8gyIR3XDVlOhocqR+1
	 B2M7rAF2ZLgbZvJYApHJ/geTfSNJ+W3BkEMUkvby3YzmXSShbOeRAQu/VU5Vdiyw6eeyg
	 zhq4qWAupV8G25QtWl137Az+B/q9h6nzni9lx2rgaXCWox77ALsJ+5ClfW1tDqkmBpRRK
	 8gKzvEY9fcwALYISHepzC3Kka6gKLq7XTF0njTfVKC6fVxJXXzRfcKn3CVMRuQGN4cA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KrXFVGH+Z9Mz87bDirK71sWTQS4jhknIETCMq/M1Y8k=;
	b=dLA6TBKdMFKPLJ8Pan/DBz1YaoZq16m3QxhjhR/rLMDTZuNRR6TjRQ6eA4R7raFE90Ha
	 rOEfbuWq0mNEBv9P6X+a2KVzSEJenzDA8ksW66TJta5GGlhs+yU+N7ET6zDfuEdbLaP2z
	 USpgaqdje4NBo7fVhjwVU/vEzXBpsUbXWwO8XE1SfIq8NgeIDEFNz5czKcdqFnhFzK6U9
	 cGAQeh3AM5izNzhUl1kYmyk/beO2SeLuBlBYQn5TD88Dyi3eAI4mREA8iSxxtND+OpfIm
	 oIojRBRAfiTyi/EWaj/+m93TGd+WCoFyE6UpzDxUYeU6szMdy8yZPlcVhwlqaqDU0Xg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=siemens.com;
	dkim=pass header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=YRXrraoe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796768346;
	bh=KrXFVGH+Z9Mz87bDirK71sWTQS4jhknIETCMq/M1Y8k=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ykc5GnN74xLsOFRxvlt3hNvhB0cEWyY63yI9PI/HQXQSRfcub5GydjIjB121v2K5x
	 jEwm4uQgP5EJONI2nElPqVUqUWu1WTdXlGLxVK/rA1NO6Ks741PZRxNgVS0eTtMHfJ
	 LPRkAikSGSLruo9/8LcrFJ/gVk2E/THRRTvrLjdwvQY7xtnLFAyB9Uhra1e9ZKDA2i
	 IvHKy1T7VQd9aaCqc3C0Lu0iS1NjMy6phrKjZRCE+Z0ZmST2qdaX0YcKjtg5ctJ075
	 H3PYqmVIFfh+549ocGgYVXglB9qudVXaPSxctOSttUhjS+D71zWQEzXPowmWx3YQz3
	 fGlztwa4jrEjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0756960AC7;
	Tue,  8 Dec 2026 22:19:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 84C4A1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:19:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 81FA160A8D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:19:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OelhjNnNGggD for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:19:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1DB3D606EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.136.64.227
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.136.64.227;
 helo=mta-64-227.siemens.flowmailer.net;
 envelope-from=fm-1329275-202612082218567324b79cf100020744-37dbli@rts-flowmailer.siemens.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com
 header.a=rsa-sha256 header.s=fm1 header.b=YRXrraoe
Received: from mta-64-227.siemens.flowmailer.net
 (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1DB3D606EA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:18:59 +0000 (UTC)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id
 202612082218567324b79cf100020744
 for <u-boot@lists.u-boot-project.org>;
 Tue, 08 Dec 2026 23:18:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=KrXFVGH+Z9Mz87bDirK71sWTQS4jhknIETCMq/M1Y8k=;
 b=YRXrraoeVTG+Uj/nRRFdYZFiEJHodnvH/xmrkNvB0+lV+PDK2SjGR7jQh3KaMmiteXwQon
 Lqe9AxKGOfUu4/gJ6dMcpdKhxlY3WZZkfzN3L5BvCn0oOPn8sBafBL07YTvPy0dosM7XHLt8
 LxvngG4PetbmX6X8q/+VPyptgQ8tnmFQQxJ4bf2jwVZkGGi9V4txdxafZ78fqw16w65rYm9/
 lN+7vgIK+eXCbX7NszYKH+joZ4Q5rPGC5WuFFELxQRDy/Z+r8z4sAZA7W+rLjC9YKCdrepH7
 kADegilm0kG70Ct2smSXqfksHAFl+KXz1Bz7u9GViflll3lNfRZ7nFpQ==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: u-boot@lists.u-boot-project.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 1/2] ecdsa: fix crash when adding a public key with
 fdt_add_pubkey
Date: Tue,  8 Dec 2026 23:18:23 +0100
Message-ID: <20261208221824.624934-1-adrian.freihofer@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

