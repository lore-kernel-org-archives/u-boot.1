Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DF4606A680
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wG6YVziG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=isbT0g1Z
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 615A980F49;
	Mon,  7 Dec 2026 18:09:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FXV_TPbyUnKd; Mon,  7 Dec 2026 18:09:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A789680E12
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796666970;
	b=U5bhNKyAVF5y2OiwHN+uH9rKiVSD+f5MuKssadv077XTSfcFkbBKX0dAFCtgoc96LiJA
	 noW0iucVJcx+quQ+A2tt0dam2qnGW/jKb/6r+bjOdKMlmC1x9kzReaT8rpR4bwNz2TCoW
	 6gkVO0J5+ZsYhf+NguRKfNRua8bnMHntKG7nlQNn2QmoCGkN5eE7B8il7WtMqJVU/htPH
	 C4cEuzuqHhbTFiQj3LpZZ3U8dARfKYhxE558AX/HKS5WwMmvv8oxegFS6+Em5dezpERR/
	 8ip9MpCN1eKklLwqo5zL36Cf90N7he1YEMh/FpMzDidc9W29LFA8bBHr5JK0+WwNW/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796666970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=eVyIq14+aOhNEhpy7roq0NmY3qfdEkNw4FQJCRxQwiE=;
	b=eCcJRSpKhVPYl9bAQlcP05azC7f82CqffQXb4YTX2SUimFPJrgnggkv16+b1nPh4jdRG
	 xXaiLJxCDsP1if16W8glUYbIr7jzxYASJsznOrH51SsKjl2akXpbTeTbhukpgcrCdTCoF
	 y1tZvHXml4S7e5PCZft8F1iPRWg3K3BbnPhHzHFprQNIgu+Wkt0EGakklmVv22L6IOmQu
	 qOsycUne8ahgK5sT02gTKMge3KbNqVNEafUHp1BF+sxxvoSvPvSP20v3d4+QOf2nG2LWL
	 KYqW6dFkq/tfCHcdJsCin/fsp5ZEtq/orS7oN9i3s9p2xpjYjs9OVwZEXdLDg7yf0CQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796666970;
	bh=eVyIq14+aOhNEhpy7roq0NmY3qfdEkNw4FQJCRxQwiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wG6YVziGRg1l7MORBcA2c4eurI8A0ZCvUtuDH6YrVv6iFvUHdAsnk81JZWXA9mePc
	 SJT+fZdRWiUAWmAIz+X8Ff5dVC9C0aqVgYmnU4siqcmwLt1PCoP6jH/BZpM/Y1NEz2
	 KrdH4W+4A0/OQKvpiYKX2g4JXcYp6wU3f4sT817M5UsqW/WJho3XlSV/Lz1hH0p5uk
	 C9VJAaulFayVUgHnsWpI2LxcDZTRcSUwQknnKlCwsR28qSA6uCJJDI61e3auMh/mGt
	 iiIv7IzznyrYsVJOD3kJaFwUUHniJ85+igujxAdVFkR5pE9+7qUuVeYALDBCdZePky
	 AvIrQLUCKZ7kA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A789680E12;
	Mon,  7 Dec 2026 18:09:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E7C73158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:09:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D978B605DB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:09:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yx5bFHe_Gv6x for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:09:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 35A40605CC
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=isbT0g1Z
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 35A40605CC
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:09:26 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=isbT0g1ZPptzn21/bnX1w3/ZLyMYmpAFxUMwIzT9WCkP/K1DQLK7ipfgQ2n6x3IqWmX2r8bFvRffemERa9C221qdZBcJyGTpnvaHBq+V70J0fOY1ZCGsCrUHmDCgdd/7hGp099I1y35+7lmqn8I6IjQRV29IH4+SvRMfl9ne3Sc=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=eVyIq14+aOhNEhpy7roq0NmY3qfdEkNw4FQJCRxQwiE=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179666695689968.22559601854107;
 Mon, 7 Dec 2026 10:09:16 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Tom Rini <trini@konsulko.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v8 05/20] image: Define IH_ARCH_LOONGARCH
Date: Mon,  7 Dec 2026 18:07:45 +0000
Message-ID: <20261207180800.860744-6-me@ziyao.cc>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207180800.860744-1-me@ziyao.cc>
References: <20261207180800.860744-1-me@ziyao.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiaxun Yang <jiaxun.yang@flygoat.com>

Allocate the next value to IH_ARCH_LOONGARCH.

Signed-off-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Yao Zi <me@ziyao.cc>
Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
Reviewed-by: Simon Glass <sjg@chromium.org>
---

No functional changes since v1
---
 boot/image.c    | 1 +
 include/image.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/boot/image.c b/boot/image.c
index 289e80f23a7f..cb12f9db01c1 100644
--- a/boot/image.c
+++ b/boot/image.c
@@ -86,6 +86,7 @@ static const table_entry_t uimage_arch[] = {
 	{	IH_ARCH_X86_64,		"x86_64",	"AMD x86_64",	},
 	{	IH_ARCH_XTENSA,		"xtensa",	"Xtensa",	},
 	{	IH_ARCH_RISCV,		"riscv",	"RISC-V",	},
+	{	IH_ARCH_LOONGARCH,	"loongarch",	"LoongArch",	},
 	{	-1,			"",		"",		},
 };
 
diff --git a/include/image.h b/include/image.h
index e81f64a8539e..1915943f58d6 100644
--- a/include/image.h
+++ b/include/image.h
@@ -139,6 +139,7 @@ enum {
 	IH_ARCH_X86_64,			/* AMD x86_64, Intel and Via */
 	IH_ARCH_XTENSA,			/* Xtensa	*/
 	IH_ARCH_RISCV,			/* RISC-V */
+	IH_ARCH_LOONGARCH,		/* Loongson LoongArch */
 
 	IH_ARCH_COUNT,
 };
-- 
2.56.0

