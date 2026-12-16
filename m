Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12D4606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X5h8b1Ez;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nfx9wtUu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8878782279;
	Wed, 16 Dec 2026 12:31:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DezE3Qgio62R; Wed, 16 Dec 2026 12:31:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5DD2F8226A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424277;
	b=tDDNQL2GObHXaAPS7HB/91XPbBGpj/xfSUIJOsDbdJinSU83ao5p64YSYTa9RbQGvLSN
	 lYl/7q6iyWnSi98uqSea1HMshu0WQ7pIFLv0uBpnDgHB1jiNWOqeJ5zq5qE8do/B6zX9E
	 S2chsz20AFlRfH6ipy5m2n/LHErc6a97U13ORHi70Na9zeXPqj3Ko/DpK9viA7eHbFbx6
	 vuJliEh0jO6zFa2T0Efqpx6p0nWJJ1LSE5F1GWYhs4xYrQXqyEytq/C7I42emhSWMCnjj
	 IH9LfCqoIbgy+wmWs2bXGKkgyi+H9g7EuBjTb60MCIBwLv0PKXB+snMgLRhdWPlqOHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424277;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=aQELfehkovfW2qUKFz43KbnHANssTssPBhlVqDtYN3I=;
	b=FN3MawNPIZYB2QbH7KfoBDWDtOnp/WXroqEwPfNWGzsQtIGD9hBoakYdZKhA+cF8n1pq
	 HQq3RCrEaZuyWyolKm35b5qPEmN3STXpkjS+T47mDestAU3QoQFQUzr+4PtQ1hpdsno8F
	 XmY2PJWM3QZ/rM8Y1Aw6QrQ/9CowF6GVPQxZ+MKsLRhuv3tPV0Vfquv33JjZpRJ5CHHLI
	 L26voWejb+wacXvP7bXm4VYgdwTSpICNnQC8z9sGTiaZ5jGri1OYRysuqu9iQR10kbMqG
	 idOfrAaGLLcwAUVdqnMQWvOZdOZebRpwjza2G/aXifH845kFBKdVo9xjymm9B5ZeH1g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424277;
	bh=aQELfehkovfW2qUKFz43KbnHANssTssPBhlVqDtYN3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X5h8b1EzKsvphKXV9ubi88GE2YIVdaHRnjxDmUPq7BMLPDJwKZ+HkfUYbbphJiH9n
	 /HJWPU+IdR0bvtp5t4J+kAh1SrlOpXHj1s5P3eOPa4dSDb7NMWpUCzMK0F5gIezUpy
	 Q+wlLm0Dow6bckikDpjHA1RWt1FNKBMctUHvozH1CZu9N2k5tXfFDY3ivt6pyqqrDg
	 mUwj7sffvTWATwDtHG1xNuL/zvx71y8wq8NLhK9bFwALuuVFqkQBdllg48IEAeISpH
	 GrmDUMbDC/OV0Vv7DptmT/TJSq09+gNh8asM19wE/ptXUjsuqJRI67jahaHvB/3Dub
	 ObAakoy7U99hA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5DD2F8226A;
	Wed, 16 Dec 2026 12:31:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A6E12FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D03C540BFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id efHQRsswhUk8 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:31:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F05BD4068D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::529"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=nfx9wtUu
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F05BD4068D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:05 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6c7f70dd51aso2713462a12.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424264; x=1798029064;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aQELfehkovfW2qUKFz43KbnHANssTssPBhlVqDtYN3I=;
 b=nfx9wtUu7uwpyZaeVYwXJeiawk/5PcZlcx56SwWo+yuA3DDmnpgDO2dKXsU16Lv/r2
 uwVl+OnWeUelQxRIkCR5cZj6DuJttOY3dVgDDWufzT5lXsi9ZQT9mivNkSLspPA74QT9
 J7n1r62Y0QOPtpro6L7cBUmBUVTq8yhkiIFoOOBjxEPU1tZXLIURglLU57avITujpyzI
 qyiDLd9+xwc4EnF6/j4kdRU3FtlkvHq3wcl8OU9y5NQXHl+VQmiXLklQLr7fGlnkmYNQ
 Ohhm6IdzN1FyO8zTbSLQDUpJV9I5Ocjdb/FYAIacespMIqTMPvDryqRW1jtMfF+eFT5w
 5RDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424264; x=1798029064;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aQELfehkovfW2qUKFz43KbnHANssTssPBhlVqDtYN3I=;
 b=TIcGyx9735CtvbjSZied/u5OykRwwGH74UmKTTRjrtt3ei1X+iqj6f/0gWn1XTAS9U
 zLg+QrRjHqF2rMDuGWSkXh62sx6K9AUTUEbxU1uR92dRkCkcWVS67v4XReFHKnvCaGHG
 y2bK9Me6ti+ifRR3rWkT5/s7ORMc2hLLaBgvi52FMy/nY6fhnLCuqVE5RWXW2YB7q26C
 RTZs6x95LWoJIZHX4cI2mTBBuMul44vmpeQFk8MhVvM2axCAsTmHxVdd4nDmOiBWaM3j
 kjhgnhqx3wrPLCzWvZrTXc4vugaI1V/pFuT9mruIv1XgQwf60Fqg4gX9zAv3vn3lqydn
 X4ww==
X-Gm-Message-State: AB4q+uFV3PwGyP06lD16B3BfFKIxGcQQxg7BkxVbl/IdPIJrQF9XcDvp
 aI4N38/lnhvclvBi356u/YIFaGXAsUcY4xpOjA6CO12ZP2QSdGI6pB29u0KPZ6LeH5E=
X-Gm-Gg: AZFdTZe8glak5VMXztiLBvkwIC5/a+jzlCtA/3Sx/4aGvx+HiHkCYTo6fem0LuaCv43
 06WNcmYRDm30nWcWdKOTQKt8Zo2L/PsWqjLnJ3cTT9UytFDL+AYVMF/NFQ6ETjzwohQdA9UdQHc
 Pl0Y6VAmfstl80Zu0IaPXxOwE/dLOMfObMW0FJ/4eRhG14O8u99kCZzCwLy4nYzwxbGSKrgpLVV
 D1g4/pq1Exnm+fNEa+Kvre+tQUClR0Hhw45Vj1sZ+qrHM3c4t99DNAi/qXLDsaHPd43kZ54LOhJ
 XCqCQYUO1L1rxDV96PKpnBoL5SpedmjyIgLIuBy9cn5sYbSMTUqh2SBVM9S8cCsWfIfQbPJQ4Sq
 IH8rLOcuB0n+Hy5vuBxdbCLfN5X9WExPZA8w6BNjGx4sKCSyI4oZHJM5OuVVChdXouANyoNZi56
 meJL0PMt6cwnd6N32x1NrnJZoxWhzA+ZguThtPiGQANYqMTCjpAV7phMvR6oTho4tkSKKtNPxLw
 3rsiQjUBfX4lQVtnCu7DrWaThicfqRllQs+YcTqCkm1SAdaWZKlLB1KP4xUlNUZw4Bi66Fbd7XL
 EbrvKwmgaW10bNf+PFeILsnivfyn+LfakWTQ6BiXgi8CFN0LRAF7n5VGKSBtAR45KkrjW9EAOA3
 utw==
X-Received: by 2002:a05:6402:c6ca:20b0:6c8:7d56:a0dd with SMTP id
 4fb4d7f45d1cf-6c931fa3214mr1372580a12.19.1797424263116; 
 Wed, 16 Dec 2026 04:31:03 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848aae6sm4958427f8f.5.2026.12.16.04.31.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:31:02 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:47 +0100
Subject: [PATCH v3 10/11] mtd: rpc: renesas: Clear the PHYCNT HS bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-10-50fb07d4d3f4@baylibre.com>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
In-Reply-To: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.17-dev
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hardware manual asks for the PHYCNT HS bit with DMA transfers.
This driver reads with the CPU only, but keeps the HS value it finds.

With HS set, some of these reads never complete and hang U-Boot on R-Car
X5H. Clear HS.

On the R-Car Gen3 boards that also use this driver, Linux has cleared it
since commit 5192481f908e ("memory: renesas-rpc-if: Clear HS bit during
hardware initialization").

Fixes: a405a55ba8da ("mtd: rpc: Add Renesas RPC Hyperflash driver")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 drivers/mtd/renesas_rpc_hf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/renesas_rpc_hf.c b/drivers/mtd/renesas_rpc_hf.c
index c94a25fe6a19..1b6b332cb740 100644
--- a/drivers/mtd/renesas_rpc_hf.c
+++ b/drivers/mtd/renesas_rpc_hf.c
@@ -136,6 +136,7 @@
 #define PRC_PHYCNT_OCTA_SA	BIT(23)
 #define PRC_PHYCNT_EXDS		BIT(21)
 #define RPC_PHYCNT_OCT		BIT(20)
+#define RPC_PHYCNT_HS		BIT(18)
 #define RPC_PHYCNT_WBUF2	BIT(4)
 #define RPC_PHYCNT_WBUF		BIT(2)
 #define RPC_PHYCNT_MEM(v)	(((v) & 0x3) << 0)
@@ -174,7 +175,7 @@ static int rpc_hf_mode(bool man)
 		return ret;
 
 	clrsetbits_le32(rpc_base + RPC_PHYCNT,
-		 RPC_PHYCNT_WBUF | RPC_PHYCNT_WBUF2 |
+		 RPC_PHYCNT_WBUF | RPC_PHYCNT_WBUF2 | RPC_PHYCNT_HS |
 		 RPC_PHYCNT_CAL | RPC_PHYCNT_MEM(3),
 		 RPC_PHYCNT_CAL | RPC_PHYCNT_MEM(3));
 

-- 
2.56.1

