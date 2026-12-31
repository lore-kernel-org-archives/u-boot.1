Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6D6606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 11:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O0EgCqeV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV3Gam59
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49C97607A0;
	Thu, 31 Dec 2026 11:05:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ifImLkcBqLJr; Thu, 31 Dec 2026 11:05:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 885D76071B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798715117;
	b=nWlg4Ku9B/W6tIJJCY8gDFV84nWhmP0E44eZipDn5GBmgThWRK/tcpmvxpq176lcVoqh
	 ldb0/fITX0YRUPRbDhQAzKbYwEe7g6LjwHMNstI0QkAaSCGsx3edMnncaRbTsQQdgPDBp
	 xmC2b3RnCnrhnbBkA7i5pss22PEeEaFZ4NO9GGEyk46uYB/cfXO65hjRoNY1XuztgeKpb
	 JlKr3GoqbAsUZD9+sJ1rJ4ktvAWFUufmiA1a8lRWRzgMG32rS/+IYLlqtnC7WSkxXf2cV
	 LU2y7iYiV4pj6XEiVQI4A/fX/FSswQutwfT8+2fApSYP+PqGVJTRTbMcx7/87wSyfUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798715117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DG0F3n6WobzMaB46+myP6I0kTDroHAfLuboehdD56YA=;
	b=Mf42UsE7Ka9F6gkJqfsukq83KrOowfRLa2GCLHDZK4Q7AeOAjYCdeJwUjiT/KAM2QngI
	 BZcymH1x/NQiqwSpOagKGdbW22BH3wBCO0ofQhsvWAdNpWaUZC6OPMYjdhZ636bM4qfiz
	 cjHpcAVglIOLVoRkf6rKvwknxxwRQnbpn6Mu7rslM0TQC99lN5oh7q0s0jdM3VmQr7TKD
	 sLXNvZaxsco9byfUQf6ATKKyHNMbNqo3O4KPoCU3jCuF7fEmiBqQJ6ZI2fhwOiGNWGDkS
	 V7e1sgw4cFkZ3EOFnr88nfgrrK6+vyo2mYs4ivtEONDMUU1Q2/tnsT+DhGTWcItrzqQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798715117;
	bh=DG0F3n6WobzMaB46+myP6I0kTDroHAfLuboehdD56YA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O0EgCqeVhpxeOVUITzfEN+fs23HjlAIDuMMJLlv2+Wpou2o2DFC3EU3RReXY5gJ/I
	 cbAHwWLvVrNZKvqdsSnaKxz3Kg5JHCgGoHn95ywhBzr76O0zyhfOY10G7yp4AdsIk2
	 dp2OrJ9N/FTxhCoH41nGEEa8a+wSMKo2ihQAFOKL2q5gIel0Ls0jnhN9bzbSgAC+Dk
	 PNcjLmv+0I78jrRx0UvlmX+QwlcqHIklc4Pkg+zwCfFZkcCXaVJXZ6XVK2Q7LAul6I
	 AzgsVlDpk0vGRbFfwbmsXoFWpFptkL07nMxG74QH/+sFjgk3NoNzsd8wfILbPvKXUy
	 ZNDp3PVG1R6Ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 885D76071B;
	Thu, 31 Dec 2026 11:05:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 40FF833E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26A6B4062A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yc-zcBDz-Jmi for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 11:05:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4736D40626
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=massimo.pegorer+oss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lV3Gam59
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4736D40626
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:11 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bf48982fa0so3338725e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798715109; x=1799319909;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DG0F3n6WobzMaB46+myP6I0kTDroHAfLuboehdD56YA=;
 b=lV3Gam59yQlZVPBRhhtcjTxYlT4V6nR2Z+tUgJOJundFWi+DF6k7HJNAC/dOfbbd7o
 HY5aa5DxuC+8GA09JCEIsLJ0tOy5G/4N5fht2vxlb2lRHGMD2WS3hYH1F3H4qiP6dA5l
 MWyrGiVX0/RmQ7jzyba+GTx6FTtx4z3LD2eFkzrGuMM/vmNFO8ty7ei32GZ0P48EynvR
 fi5lq6/sGm7u2we71UGK2td1C6EB5cqicZRheKaCBpypkPAk771FvfOtxEUzOh9My001
 0NimH576+KjwFL+/FPltR5izm4eJfGErpvulpFINAGtJd7cjJqAzI7lb0SsWlOyHyNIf
 o3tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798715109; x=1799319909;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DG0F3n6WobzMaB46+myP6I0kTDroHAfLuboehdD56YA=;
 b=jTcpX2OTumVp8faRQK27L6v76Z+/wqlQ26SxnRvA48pQ/XatuZ9u4faonnSy801w/t
 lieLPHqAiTzKtO9p+MYFpjBLlpdzB9vY9bZ0P6OoPb99FWrY9p9NH4VmvI6kjpXLylBX
 YO9eD0AJl9G4qhNbnZlQRWDUsafQ8owSYeG6x7G9e3Pn9qVHtbDo+fwjQ5jCHYookRru
 a/unwOZOJgKQ441LuwJ6YInfH3Fi25oIral5IHeccdJ8UaI3fGRmtmTbjv9hIyx4Gr6o
 Mo0AjIp04mTToM8BxTAwn8H1nb3Yesx/kZuz6DZNxwDeAPTUqF1jvGkRdS/cZZyKpGuC
 xZIg==
X-Gm-Message-State: AB4q+uEpd/wPc+fu02QBE2tDcSLADlsK2viwEqQKU1NH41UzUu5JEplN
 Bhm0QAzozWqTcuVlfQU29/HiMoEvYwcIB/qDpUIGxnmm+qkHeBxktDf/
X-Gm-Gg: AZFdTZfxYCG/kRgdotpU+hyxmn21kBMCCFkdqzlqgQmsMWYYso77drMyMeNnrmSsb9v
 hpQ10R0tqrWXsDmyW715MqMRlOJDRqQd3Olid0tnz3EIce03CN+XOcbu3ZX/1p9fViVLxFd69kp
 rdnORb+gSUD3cUMr+VwFJsjNWD1W52FPt8UdL8D+Tie7S2BrKRzKWXB8Ke4nZ4f7+FJzMIO170s
 TLc+2tBIVBkCJMk1ILZ12FlC9LFbnrXa4hHO23pTYfJCDQy7J5IqUFTDQqaqlEAUiWXI3kUWB4w
 j4gMw5jxXWKxjkKEA9kKEduUZPQ2+cX9DeNpMzNKoYoNbuxuTLgyf5rC633ow8lbLlhvjqAgaY0
 jt49i6TFUh5huPHpPYPLyoK4N3RVALweIvsIUGvQDTsU2hQ7asmrG9R2pqIhYrvBp10BPlAWQsq
 fFrZQZEbgdlTH+4Cd2UiJYt+JQVTQy+cqV2i+Si6dQmbec4Lp1R5HRWw/tjr+ais719lnpYu/GK
 gBayXBGuwfeysivRFV4aeE0YJOOKk6osfFaJK5ps9M4nM78XIk5aZM4hDd4RvjLOs3VpLvgciVP
 ZwEjO2tGHAEyyqRvNv/nx3/vvVbFcG5wFTYppq41HzVewNI2qfcR8HzsfLQ5
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id
 5b1f17b1804b1-4bdd16d74d2mr466775075e9.1.1798715109307; 
 Thu, 31 Dec 2026 03:05:09 -0800 (PST)
Received: from [127.0.1.1] ([151.71.179.72]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm1140929985e9.2.2026.12.31.03.05.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 03:05:09 -0800 (PST)
Sender: Massimo Pegorer <massimo.pegorer@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 12:05:05 +0100
Subject: [PATCH 2/3] block: legacy: Make blk_driver_lookup_type() static
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-blkleg-v1-2-d621136318a0@gmail.com>
References: <20261231-blkleg-v1-0-d621136318a0@gmail.com>
In-Reply-To: <20261231-blkleg-v1-0-d621136318a0@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Jan Kehren <jan.kehren@emteria.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The blk_driver_lookup_type() function is not used anywhere except in
the legacy block driver implementation file, where it is defined. Limit
its scope to this file, and drop its declaration from the header file.

Signed-off-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
 drivers/block/blk_legacy.c | 2 +-
 include/blk.h              | 2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/block/blk_legacy.c b/drivers/block/blk_legacy.c
index 0685cbe7fe1..6745dc9a8a6 100644
--- a/drivers/block/blk_legacy.c
+++ b/drivers/block/blk_legacy.c
@@ -8,7 +8,7 @@
 #include <part.h>
 #include <linux/err.h>
 
-struct blk_driver *blk_driver_lookup_type(int uclass_id)
+static struct blk_driver *blk_driver_lookup_type(int uclass_id)
 {
 	struct blk_driver *drv = ll_entry_start(struct blk_driver, blk_driver);
 	const int n_ents = ll_entry_count(struct blk_driver, blk_driver);
diff --git a/include/blk.h b/include/blk.h
index b5a17c24683..d01e83a550d 100644
--- a/include/blk.h
+++ b/include/blk.h
@@ -623,8 +623,6 @@ struct blk_driver {
 #define U_BOOT_LEGACY_BLK(__name)					\
 	ll_entry_declare(struct blk_driver, __name, blk_driver)
 
-struct blk_driver *blk_driver_lookup_type(int uclass_id);
-
 #endif /* !CONFIG_BLK */
 
 /**

-- 
2.34.1

