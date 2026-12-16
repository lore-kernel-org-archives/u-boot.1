Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFC9606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 05:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lV00jwqo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=byD21TvX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5715D8202D;
	Wed, 16 Dec 2026 05:10:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GqvnDXDRbtzH; Wed, 16 Dec 2026 05:10:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05C6081FD5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797397855;
	b=qkOSUjpwKzgQhYX4+nRpsf32+b+XQhm7ktWU3pJRW+jIzStMRn7ZZlzlyz0AbOqgdaQh
	 2E8Y4v0ScmnGJJGb0SMObNu0DLse1KoMQezhFEsxFRWOF0pE1sR4vVCpRAHT4gXm3xt3D
	 Ct44hxqU51boFx9/LK58syHWTq2mRfb3wPd9G/H5rbfwRQihM8mWc5BmnV52v1oFHdBlO
	 xSzxa9SCBWw+gpPre19t0lIe9L1EMSfIBcBAGdg3MLsVvH6cLwMqMwayhP92fX6qTg6dJ
	 EgFQcORFoxMNB4FG70iPaA9x3curygSSmrw9F8LmUbnUkULs8POR6JBkioMluPqZR8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797397855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QQZIkDCrp5QefnUgbTIPFilO5RCf7twOYu3Us8cZu5Q=;
	b=hYAgyo+6u+v6RGb6XGr8dbFBozSMY6fn/6BP2+Psfbx/j1ATlntxWVqcBanUawM2c7wt
	 SfLTlLUWk2/Vu4LU8iy9oDZePMIYYcgniVDO2XyY2HYpZCgLvDPvFfcue1aq1pHbcvEzN
	 bX6ywBUQaD6gj835IGs+PwN9xxCYbNmvRp67SO/w6HEuRoXc8D8d7Or3OG2tcorXzlbAx
	 p1VziqjsoSmSmwtrAuvlXhegT9Zat3nJxF+AeY04hrxLfwMh7yZjeY9sdaVCCVKV5EEe3
	 uMvaZDMqTauvjsrt93zLediWpnk3tdi4OaOplm2IXAEXgQ5fObzL4UGy62Tu1YG64dA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=byD21TvX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797397855;
	bh=QQZIkDCrp5QefnUgbTIPFilO5RCf7twOYu3Us8cZu5Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lV00jwqoK1kQHp6vD4CPHsEDv1zPZXZgBxunfCh3SSNFfGuFyxTzzHkJzcE7lmUlP
	 n/2Y3zhjm21x+VXnx6d9TatR7YXTWeQmJTwP1xlwPxsoq4zF4dIkyrIGNm9yGgPcGF
	 faJLvU07itl2xaOykXLLtK9qgcEi4EeLP8YztgDA/lwgnsj0QpY7PbkN5yAFTDseG6
	 liNUKyznmyJpvU2SOmZNqLAvw5cM/wdSMrRq2QVxOBs8Sg9GUi6YAdKX8ECOnRqbzl
	 vkMuWsjG+fLZ99B4RABmP8Prsab05N6cFu5KZ0m/Qu7TBmcpUhSkooqKKUxxDslWqN
	 3+hFz04ncjqMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05C6081FD5;
	Wed, 16 Dec 2026 05:10:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA661762
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D86D481FD5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l7aiNsuTm1Fy for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 05:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 767F48124F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=byD21TvX
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 767F48124F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:47 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=byD21TvXnUiBfDPNLZ6/YQQNVOe0pSgrslWzhDHyMWMi5QoqkrVLqWLNAENOoOquqMM3MbN10QFe1YyeNL6DoPwQIBrPhZd0jjexdeJuwg/ejRpssjFRNYKW+WxqDJMHHrn9yZas4N/I538ITDnOriKRjpeASDQE6cvtBDBTQj4=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=QQZIkDCrp5QefnUgbTIPFilO5RCf7twOYu3Us8cZu5Q=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797397814388312.42006161336155; 
 Tue, 15 Dec 2026 21:10:14 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 13:09:34 +0800
Subject: [PATCH 1/6] riscv: cpu: Fix Zicbom/Zicboz detection in SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-k3-fastboot-v1-1-52556f105a5f@pigmoral.tech>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
In-Reply-To: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1558;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=AtTNOUShdWTFk51HVdyVkyQ6QnVGOp91/MFxp1H5MKc=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVZAXjEhKtLwXPTko42HQo/XyYkfx+qzDPwOMSmi8cb
 V6e22HaUcrCIMbFICumyMLlL/7PWofn2xGB1vswc1iZQIYwcHEKwESMrRkZpnHf/fVF4T9njPRL
 r7pOf1X2z88bmssFzwUvZuZ1/Mp5iZFhbdqx1JQpIb6nRM8vX63cdnFDicK0iOC+vmJly5uviy8
 wAgA=
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

riscv_ext_zicbom_validate() and riscv_ext_zicboz_validate() check
CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM), which always evaluates to false in
SPL because no SPL_RISCV_ISA_ZICBOM option exists. Consequently, SPL
skips reading riscv,cbom-block-size and riscv,cboz-block-size from the
device tree, preventing Zicbom cache maintenance.

Use IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) to fix this rather than
introducing a separate SPL_RISCV_ISA_ZICBOM option, since Zicbom is a
hardware ISA capability present in both SPL and U-Boot proper.

Fixes: ab15e20ea9c7 ("riscv: Enhance extension probing")
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 arch/riscv/cpu/cpu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/cpu/cpu.c b/arch/riscv/cpu/cpu.c
index a65e6951384..59a63aae159 100644
--- a/arch/riscv/cpu/cpu.c
+++ b/arch/riscv/cpu/cpu.c
@@ -76,7 +76,7 @@ static int riscv_ext_zicbom_validate(const struct riscv_isa_ext_data *data,
 {
 	struct udevice *dev;
 
-	if (!CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM) || riscv_cbom_block_size)
+	if (!IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) || riscv_cbom_block_size)
 		return 0;
 
 	uclass_first_device(UCLASS_CPU, &dev);
@@ -106,7 +106,7 @@ static int riscv_ext_zicboz_validate(const struct riscv_isa_ext_data *data,
 {
 	struct udevice *dev;
 
-	if (!CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM) || riscv_cboz_block_size)
+	if (!IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) || riscv_cboz_block_size)
 		return 0;
 
 	uclass_first_device(UCLASS_CPU, &dev);

-- 
2.56.1

