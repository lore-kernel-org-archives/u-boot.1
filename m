Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25302606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 22:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1HYETH3K;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=pZ61kktN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D6D44F204;
	Wed,  2 Dec 2026 22:49:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SsqsK01leQSL; Wed,  2 Dec 2026 22:49:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F2E5A4EFBF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796251776;
	b=jkYz0WPX8GWFhermuocVwOu2PynWPv89iQVmiMWdSeKS/SUt/Y8KRgLc8BXxr5SgPLQD
	 sbPN6tSR5ZZ5IlP+mAuvJe1ryMF7Sev+T3F0kft1o+piJHhlZ4jT6anHHJtzsiYj3kLvh
	 8NR6lB01YreMR0LtOD2GHdI3qTkAv3DI1YvuX3/Qu4OHzuEClXUfwB1+aROetSBqKKqHL
	 etBxNfi/pOp3zhBc5M9LTZHyVhvfy7tE6Bt+/s87Tl77HitbfMd/2A1Ef2y9G6SRCsJNi
	 Sqp213U1+Yq1m9wTqMipzfRuO+ekgZARYQX3cRkJqCAwuUo9XJ/rnsu4fRMf10x/VrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796251776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Flowmailer-Platform:
	 Feedback-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=x8/5JaE+0m+rhgqOdRLS211XVEY8kyVhsUj0yuMXJ7w=;
	b=qrce9R21Rg6fDHU2qwIByPlIs+j1aSlpi+E83a8KwtmrrlRU0jbnnzMRpn7+nDwhHE13
	 mpwBu3dJa7BawGlK5stb46i72M9Cgre6OK6Z6hBVxrvc4vuOizS9QYIqLVCDyFifTac1+
	 3TS15tJe9AP50yv8hBQ5zAPQ6drxvVATf4KacpwLf4sWg//eHIIvJQkktBc23tNSnJOlC
	 gvOnR5nAPSzHM50n33+mcJrkA+dBgZWhOCYmf0ph8mUanVNccAryrcS5TTHRpkzqiulUm
	 DTPlOpBdGuyoVHBE+Z1QHePQNDmcE4iLWScH9ZcXRkWl/QQqfcobsiHdPaBMnsrGJRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796251776;
	bh=x8/5JaE+0m+rhgqOdRLS211XVEY8kyVhsUj0yuMXJ7w=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=1HYETH3Ko8BCHHZPVc9cgB+3LU3r3D19mtSBs1loLg4vyDsX/7/hPT9v0HlQv8dgy
	 H923XZoc0jDeDBXF+foFrnYnljaZoepwHERa6tCKXVYCUGpS6DGRIChmRrDWpEsDnY
	 inBMGgXVfrOEkF/ymMf6nDF4pK2RmuqwrDW9I1zscO6UzsBfOebMLgkADVB/cZkXpt
	 JtpiWVIj8E7NdBai+qr2cjkJIhPIGhVGwdGjZW2EiUEcvX1sqFu1nPXAsnmMS5TtCR
	 Co8ZVTMK5Rmq5xm+ycvPbCwUmumJN20A2uJ6N7CJpKPptSOnEb5E50GaXRFngc6/g7
	 C7kTlk2DGOk/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2E5A4EFBF;
	Wed,  2 Dec 2026 22:49:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D1E5239B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:49:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B843A400BB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:49:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b0j4qtsY_Frc for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 22:49:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3B876401D2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.136.65.227
X-Greylist: delayed 64 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 02 Dec 2026 22:49:31 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com
 header.a=rsa-sha256 header.s=fm1 header.b=pZ61kktN
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.136.65.227;
 helo=mta-65-227.siemens.flowmailer.net;
 envelope-from=fm-1329275-2026120222482443569301fd00020758-51urjc@rts-flowmailer.siemens.com;
 receiver=<UNKNOWN> 
Received: from mta-65-227.siemens.flowmailer.net
 (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3B876401D2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:49:30 +0000 (UTC)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id
 2026120222482443569301fd00020758
 for <u-boot@lists.u-boot-project.org>;
 Wed, 02 Dec 2026 23:48:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=x8/5JaE+0m+rhgqOdRLS211XVEY8kyVhsUj0yuMXJ7w=;
 b=pZ61kktNhx/4sB/SZPPUXR33adfmsbHC7TNL97CzmV2Uj11dLeja9eWyokxzZczwQ0nVE8
 N9dLkaCdlzQw/uxilk0mxdv31j4B9niycRyjFuf21A+iqvRQdYrZ+onhU6l2uKsLWUIsjzq8
 QIIu/68uoWdWDXU/0GwIy9vyq8/txvg01cTyC087/SbZgwgjEz4oDFReMhMvNJCLzs6Shmpr
 /2qxgjpUXGhiNNY6ssYuGB00UiDS90XFE9QYstgihAp7WdmNy6qBafxGXTQfz+JVn8TPA1gc
 Fc1RHZGa+YGNbt7knEZD5myGllxP1FnBWCq5oM0elsC1T9y9mOb0/ykw==;
From: AdrianF <adrian.freihofer@siemens.com>
To: u-boot@lists.u-boot-project.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 1/2] ecdsa: fix crash when adding a public key with
 fdt_add_pubkey
Date: Wed,  2 Dec 2026 23:48:19 +0100
Message-ID: <20261202224820.3824954-1-adrian.freihofer@siemens.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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

