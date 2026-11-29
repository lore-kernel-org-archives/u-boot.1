Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C03C606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xXIdHQFJ;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=bkmedPmc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5716940588;
	Mon, 30 Nov 2026 07:17:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4_zLPcBet5l9; Mon, 30 Nov 2026 07:17:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9920B405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023074;
	b=sbyozY/RuYL+JqCUyB1UbAx0oJkeDzX5ezpX+lA/jG2N4rmVqZlcUZULhkxAcjZOnK84
	 Ih5G5WQDNWWYEACneqJd88ItGKMiUN3e9U+oz/2UgUdk2fTRPpYpRXRseojOfbf9tno4A
	 zbARjeyUAfK0Q4DvLR8q7sliFBf3TWpBIlQpa7mAU013jeoLqcDOObCugPO/HI1AP3rAv
	 e5yOyvUXqiFjhY/sZz1qZJi207t1Z+0aAxPtfGNnYAvKlpd4f+znUC8Bomu2BFqAs1qbf
	 QOuHDgIg88MIgSQ919be3ZQGDRsZqRxEl0APo2duSWi2sSzKOZCp/JxN/ngPOatk5gQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DyflJhKB6sREsyW4GoCSBbfJ1lebQHIp+pZu+cQsS3Y=;
	b=Y+ujD0GKWKeOL3X0xOBa2PH6uuRWUoTsk9c2GHAFmJp8+rgQ//9FOReyKST/kr7k8a6G
	 p+g9MuCIDx6DLU7jRHuDXcCLf/ZzWz5OXyFvT63C2ubFw2pSXo7Eqx1vUdSPOSshfFztU
	 nA/p9pshlQpkbmsf6MXWDsgVD/pt7Zh40rZHr+CpmcLDWSxZIgVENylhRR8q/emBHFz2y
	 TGrjMFc9jlGpz7bmS5SlWk7ahi1/Vd/zvNCXEHe9RmLQ1GTDwrYiYpqIWB/2V0LZx7niD
	 DyRqjM22IG8zW3y21mPFnhZFVTsW/Ar/cE5YaptuFFFzaOvihtNLLTTpOQ3bwDrQ4iQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023074;
	bh=DyflJhKB6sREsyW4GoCSBbfJ1lebQHIp+pZu+cQsS3Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xXIdHQFJuhqfs87K9R94sUu/HzLYaJyXu4GmQYT2Ost5fUazwLOmLxWYBPNHC41hs
	 ggp0WPBof3I/WmNh2AVGgmZi7UVkrWoxIyIAnrQrkMeHNY9mXOkWFtgggZSqgbl63Y
	 Um5S4IwP5dNCccMSpDep0dhEFIKeyLVowqQb6VlTXMhvp0UTLypFPv7ZHkHPU7xklL
	 EEDr4Yp8xt2aQZXkCHs9Ra5eG0LdTjeA+7r6pGKJFsr715z4dl5wGq5xOw1M/9OQMF
	 0I32PeyYLYvBEdWWDV0BsXIjNVFW2Cw920M8RjcUN5BTP4tBgr2eU86ptnFTtBU9k/
	 Xc3+GQXVacWjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9920B405A4;
	Mon, 30 Nov 2026 07:17:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C58403D9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:20:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AC10E40095
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:20:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1uNFf0PV-7aU for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 22:20:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F20674007E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.136.65.227
X-Greylist: delayed 62 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 29 Nov 2026 22:20:31 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com
 header.a=rsa-sha256 header.s=fm1 header.b=bkmedPmc
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.136.65.227;
 helo=mta-65-227.siemens.flowmailer.net;
 envelope-from=fm-1329275-202611292219265ae5960d200002070b-gobf0l@rts-flowmailer.siemens.com;
 receiver=<UNKNOWN> 
Received: from mta-65-227.siemens.flowmailer.net
 (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F20674007E
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:20:31 +0000 (UTC)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id
 202611292219265ae5960d200002070b
 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 23:19:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=Date:From:Subject:To:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Cc:References:In-Reply-To;
 bh=DyflJhKB6sREsyW4GoCSBbfJ1lebQHIp+pZu+cQsS3Y=;
 b=bkmedPmcs79oNso3JUlP0AeEs9TD/jeOeMjQGbdysvXVH68HtYCaQ5//U3LflZuX8DmnUo
 nwqFkOsnJNnylrvNBe4UGh7MAnEl7KLS4txYXD6Tv5nOLF9uB7JKfa33IZXFTZ9Bxi/l/rTb
 K1ATLDW9MclRm9rllMIwbrzSOM4WvntlF2SMwePJutwFMby3BOfvA+msvJxdQPSHsuj0NrmU
 MsehIfnUUStut2HULDK/BPSASC1/XkHLMX2/xIG1Acr1wyPTHljt9ufxQHwncUGgzHlbcPVr
 m8Pk2QurxWXQRnwv+itLm9iLNhtXTwL/g/NSpyA2qWlWI9ifpW+MS9jg==;
From: AdrianF <adrian.freihofer@siemens.com>
To: u-boot@lists.u-boot-project.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 2/2] tools: fdt_add_pubkey: set required_keynode to -1
Date: Sun, 29 Nov 2026 23:19:07 +0100
Message-ID: <20261129221907.1015233-2-adrian.freihofer@siemens.com>
In-Reply-To: <20261129221907.1015233-1-adrian.freihofer@siemens.com>
References: <20261129221907.1015233-1-adrian.freihofer@siemens.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Adrian Freihofer <adrian.freihofer@siemens.com>

fdt_add_pubkey clears the image_sign_info, so required_keynode is 0.
Since commit e65825a69c5c ("tools: mkimage: pre-load: add support of
ecdsa"), ecdsa_add_verify_data() writes the public key into the node at
required_keynode if it is not negative. As 0 is the offset of the root
node, fdt_add_pubkey adds the properties of an ECDSA public key to the
root node instead of /signature/<keyname>.

Set required_keynode to -1 like fit_image_setup_sig() does since
commit beb1b8f57375 ("tools: fit_image_setup_sig: set required_keynode
to -1").

Fixes: e65825a69c5c ("tools: mkimage: pre-load: add support of ecdsa")

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 tools/fdt_add_pubkey.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/fdt_add_pubkey.c b/tools/fdt_add_pubkey.c
index 5582d7a8efe..3ec80d75d11 100644
--- a/tools/fdt_add_pubkey.c
+++ b/tools/fdt_add_pubkey.c
@@ -72,6 +72,7 @@ static void reset_info(struct image_sign_info *info)
 	info->keydir = keydir;
 	info->keyname = keyname;
 	info->name = algo_name;
+	info->required_keynode = -1;
 	info->require_keys = require_keys;
 	info->crypto = image_get_crypto_algo(algo_name);
 
-- 
2.56.1

