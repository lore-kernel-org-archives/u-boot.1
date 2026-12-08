Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99664606A330
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 22:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eVK7y5aI;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=fpfMVlUS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 768BD60AC0;
	Tue,  8 Dec 2026 22:20:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hd9Hq4w-LE6B; Tue,  8 Dec 2026 22:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CE1BB60AAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768410;
	b=DMVOUc8o8Nqx+ag5TVOPKVuK0x+zSpEr5dgmhVitt2QWA6p0oi3OK6hE9NJY4Obt1ike
	 MTsTZCaqysnYYAG9/gYhB37UeNXMmPSnVuNfxt/iTAU8ua9sOrSvF8CpOgK5xR/ReWix6
	 JcKi/3eLaY2/HOaViUNDkDntQKX7UIgPiSCliaE0Hff6ox/s40vWBsbw6DU25dBPyFbSM
	 vOWKYiytD4jALwJtn1RLd3ZFeXy4xEkK4tDDhuQQ6EHJ9aGtxeTIYnseeY4G8cLA5aSfb
	 IG9JOOSeDf15pienIzxNs6ZSSO9Kv9078nCUDQuMf6iPZ1wVBsqE1EBIt37BiJvmIuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768410;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Jb6++WmEUyQAePn6pVxwW+SkuNyUVbgGValoYMltW3M=;
	b=akRCcbuKGL0fo7SWwfBer5f1Gt3RIlJfTIJwWSqKRotPLKmz1FH8RwXSh2pPTdHIpgoD
	 cYj63fRMzKLsa9xARZ5Ec7TqWf/+3Gir10XXiNctv3TQf0grhr9+5cR/pqAbAxAGkLBhF
	 IVJvpDuMtGqji6JsmW0wDkEKLMe0P7XZpiUQ81FxJHqZS1/W1GzxphTF3dm5GDNIJ3GOE
	 fZ4q6A+RPaGD0MqHMRMUwAT1os23JO9CTRZ8wF4/GhqxftfRfi3EJpFttMBOHzfAlHg60
	 crxmiDMdNzxnjMbmWBZiP1+OYQ9blSwUk+ueGJtDuPDlX56eGm40NBMA2e1h55zy5rA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=siemens.com;
	dkim=pass header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=fpfMVlUS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796768409;
	bh=Jb6++WmEUyQAePn6pVxwW+SkuNyUVbgGValoYMltW3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eVK7y5aI27EE9aTqohL+VTgZKYxPdIf1ziS8mW/jerWqz3EdKSLlYS9N1yrehuPDD
	 P60myuyQ7v+tWTYZZy1AyKQ6BqgcGfCI3HnLi0bUQtUE/0WlF/aG9px7r3xp1EZ9ks
	 EjeIoU87WteJ8s5OG9Ucz3uIHewmDXgDO/NvKdwwsKM/mGdbPE18k5hf21s2T9iilR
	 zjL3kOf5x3+LtnHVEo6Xy2DCOc/M+md5YeINTKC39jZDnyiG0U6vDCXgtmkvh2dbll
	 LXxDXqMG3r6jPk3n96yP2c8ulGfZJdA5RmDN5e9UTuf/SKmLX9uMpvisHpaDFSafR8
	 D5TVXUT5Wts0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE1BB60AAD;
	Tue,  8 Dec 2026 22:20:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 804B42FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:20:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 722CA60AAD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CvJ9fKtC9DZA for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8845660A8D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.136.65.227
X-Greylist: delayed 65 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 08 Dec 2026 22:20:06 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com
 header.a=rsa-sha256 header.s=fm1 header.b=fpfMVlUS
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.136.65.227;
 helo=mta-65-227.siemens.flowmailer.net;
 envelope-from=fm-1329275-202612082218582de71ddbef000207b3-gy7l8d@rts-flowmailer.siemens.com;
 receiver=<UNKNOWN> 
Received: from mta-65-227.siemens.flowmailer.net
 (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8845660A8D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:20:05 +0000 (UTC)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id
 202612082218582de71ddbef000207b3
 for <u-boot@lists.u-boot-project.org>;
 Tue, 08 Dec 2026 23:18:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Jb6++WmEUyQAePn6pVxwW+SkuNyUVbgGValoYMltW3M=;
 b=fpfMVlUSz6Vw+eFqbkDu4xUqIBP0k5UkHwOJqjWnauKCEe6FfcMEJ0m8bvgKURmsCFUrqY
 XmK1Mdb8SXgjJRqPTArxthD0m3B2Ndp7FziONIPREV/OgtUkCkj+97+XJvBg6/9RJvv0NpJ1
 572CAZGs9I7SJHP7ULRcAZfU5KtulJ5sNxtkRJqfxzMBeSZQ6qxzzZQYB+bPs08vae+KH71u
 38Qj+WIJUtKqLTwFlCEJITruBodzKmg543XJGn1eRUVQMrm+wxTn9Y/SVy7ydxb+ftZVOrFf
 GaGqmNkCUvlwQMdQwCvryhb158Ax2U4uE/Y2wA6yrq/xZOoGk05EhD+w==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: u-boot@lists.u-boot-project.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 2/2] tools: fdt_add_pubkey: set required_keynode to -1
Date: Tue,  8 Dec 2026 23:18:24 +0100
Message-ID: <20261208221824.624934-2-adrian.freihofer@siemens.com>
In-Reply-To: <20261208221824.624934-1-adrian.freihofer@siemens.com>
References: <20261208221824.624934-1-adrian.freihofer@siemens.com>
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

