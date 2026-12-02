Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042D9606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 22:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=00a5u06X;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=S9u81SFS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD86286F57;
	Wed,  2 Dec 2026 22:49:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r-KUTLqkKj0m; Wed,  2 Dec 2026 22:49:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5A68686F52
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796251774;
	b=CfG04nRu20zOIwxLlJOmBtoZWVwFO8sd6xhs+m3Hb/54q1mrDoxDketQRRimWuoM/bC9
	 mUfC5LrlKQpH08yhVH26ZJkcKLrr1j/560fxFW/IInaclGQC3ev5aEDlCkCecLa+eTGNv
	 zwH4Ky9JOXwTgCSoog3iqL5WSJTGbJYC2WnD22G5wpl5mUXLAK3NJ8PL7BQ9J1Xt50u5d
	 Rzp17VT2RvcWkxYgWuwhyvdpIKZFGJsHSbwTau3d8OcbdQGea/aHnT7tPsOwcFVR39GE6
	 0ytUoeLuhYAKhpCAvmBqXCaAYzpr71x7ojW8wmtjAwOjNaHL+bdZii8IafKmSKbwgBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796251774;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DyflJhKB6sREsyW4GoCSBbfJ1lebQHIp+pZu+cQsS3Y=;
	b=S18WJXoMgQf9tQjvuWcIxrhD6+YatoqX9/iSjlwBzzsKEdL+4aFTA5RuKhlqiqHoaYdo
	 4khwVQQ0hubj2V3UswlyTkjAbj7pnDf4wtoONu/QOAE6cGD7l8Jk64R9QRmrwnwr/bZkb
	 hdgugZAc4GPVKWLtwv4ak7L2daxZo2OCriZfK7FZKLRzwJ8Qz5hjbvEiNIlBQTd+LnORk
	 LdPOTB/0iIMpyFUYBiXwRfW12/tNSkxAT/5yNXPCuMCNTdRoNMW4rDtYv9WF7pVuuWb3H
	 LDybQLbtCY4gyM22qKjupURal/AcnRAiKjuNf48a9GZ90B3MIlQEkBrPwWlX17OTNBA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796251774;
	bh=DyflJhKB6sREsyW4GoCSBbfJ1lebQHIp+pZu+cQsS3Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=00a5u06XpfVcQfa1/cYUKZyH+h2JOrP2/uGRU1ocNqr64VwDxCCnkn79mm+30U6kH
	 eRdWKxLUWailkey/rPu+SkgOTcvVnQs51BYotQ1CQ1qyVZHzewytmczmQD0hC/0lwP
	 cBsOvOIu+2mWGw+BeErDLn0bcRraL4HagV+nj9PaOv+pX1n/OQprrkCHMovy34w0OH
	 hWgxeJfMZKbbf2dncBklZbU0honeN1/4gNXBjDN8yc6MKiXsJ7g4mBx6smX7/1iNO1
	 f975n6RBSSCnSp1KY3jWnz+A1iBcxNfUrmVmk4jFAn34/xt9NJNkbSa5Y8LjL3abhv
	 yMW3IGvRyUJCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A68686F52;
	Wed,  2 Dec 2026 22:49:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 405CA158
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:49:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3228140249
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:49:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YWhBCEbHnj0O for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 22:49:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 06ACA400BB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.136.65.226
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 02 Dec 2026 22:49:31 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com
 header.a=rsa-sha256 header.s=fm1 header.b=S9u81SFS
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.136.65.226;
 helo=mta-65-226.siemens.flowmailer.net;
 envelope-from=fm-1329275-20261202224824b08c8f5d8500020777-cq2hrp@rts-flowmailer.siemens.com;
 receiver=<UNKNOWN> 
Received: from mta-65-226.siemens.flowmailer.net
 (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 06ACA400BB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:49:30 +0000 (UTC)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 20261202224824b08c8f5d8500020777
 for <u-boot@lists.u-boot-project.org>;
 Wed, 02 Dec 2026 23:48:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=DyflJhKB6sREsyW4GoCSBbfJ1lebQHIp+pZu+cQsS3Y=;
 b=S9u81SFSUp3P/VV9FtZjGzbEmvbXfpwL2OzeiOBEnULei51xFzf5QfEM7O+pXxiGrgYdk8
 RGWMNn4CjKB/fX/jHaH4tX2Ty7X/YO1cZcDz/e/Syoj5sag1/vF08dfIxTJHua+dRH1R2gV7
 Di3eUvTEJENcnDsPBHA0DOfVrr3SAkA8iN9WQGsIXxsdLctHNKutCvvGLl+kARxeai9ynEQl
 8mNqxhMtIdjQyAlw17+6ycwC3+GepfZnQHZWRPhwRkFeIYzxLrdKRuF7MaiDrm0W9VHgJjz7
 0dlV1/0qwSsxxmC4KnBctaZiPMUzVEINM5VOgbpiqZovkKgfH+zLn6LA==;
From: AdrianF <adrian.freihofer@siemens.com>
To: u-boot@lists.u-boot-project.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 2/2] tools: fdt_add_pubkey: set required_keynode to -1
Date: Wed,  2 Dec 2026 23:48:20 +0100
Message-ID: <20261202224820.3824954-2-adrian.freihofer@siemens.com>
In-Reply-To: <20261202224820.3824954-1-adrian.freihofer@siemens.com>
References: <20261202224820.3824954-1-adrian.freihofer@siemens.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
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

