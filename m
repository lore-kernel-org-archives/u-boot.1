Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB0D606A682
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kLX9UfZT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=f6a5oj7B
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3F2B4064B;
	Mon,  7 Dec 2026 19:05:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kVbM1aM7upup; Mon,  7 Dec 2026 19:05:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 752A14062E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796670341;
	b=iaxmTQTjicTuBhUuydTrSYXY2Isa/sBgzxXNUWembKpuFlvpzn/jVLWOtxpsk4y7eeG5
	 sSld4A0YA8Q4vgWVC/2mcpBO0rZVekEA2KjA32mp+bEk014BR7a/TUppOAcNbGtQhWrx9
	 Vsjb/Ol9hHP9vNlrNK7aYQ6LqHOS3qUZxshX6B+AKL3PaGVWCFiX5l04TA3NGhSMm0Nch
	 gOqlmFMbV6oecbOabTthR+fMXZHLGG4ekx0GM7z9ssmoObEVsXG2sG2jpgoeE1hblouwm
	 RzVnHWYs4YRD70Ist5kF7KfNKYbpvWhZO6wFc9i/YGHzns2f5Ffs9TRFcSfWuio+nzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796670341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=AlDnpFXzYw/IthBGVjIPhm0rpdKccKhdozwj4j6PsZY=;
	b=pcDBGBhdwWdqWgpIsu90L1ed3yxHyMyrChUvzFagqCzM0gVF8wD+Mfz7KhYWjUzR01mC
	 WbCXZSqHjTjHJ+cRvN33hC9Hwl3WukVfDAUAJEdJM2dHaTc+xUvzKF4/8hdRG2+RlcXQq
	 ql++pGhF40jFRG3mH5jjJl/0wGzFlvIYm2iQ43hBlv33iVWGR3wYJKxy2+10JO4xBx26p
	 ovOPERWPZ1IhB9nPz8QqcGOVYfFv4G8Gq7NarYkHenbdcWJpxVJOsYb8SXNPS37Gy69eQ
	 Up3TlxyBewpCJRS8w8FkQI0wijqHvqbKDJwKwGhdaSe4eecq6bwx+HNZDdWx2G9CTRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796670341;
	bh=AlDnpFXzYw/IthBGVjIPhm0rpdKccKhdozwj4j6PsZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kLX9UfZTRAelsYS7u+WVBteUmX16zMudbQEpHjqbvAyiEw+QhudyTpvMRevuRPttt
	 BQ6LLygTvIsafR3/nDpkurEAeAFumoRcNARZ1DFIQpB9tOHdQGVtwn+5OO61qBOKRQ
	 6Ac9OrA0K9eOvubLa+jtSWz8ztbMB7ehPWqol6sWv70wMfssFzBCyFP1K7siLoJ6tH
	 gcmBs8L9DoO/PZzZMW7zEntfyib+p78u5JBVOgKX++18ZKv6Yd/4fLGJkn4HeHrZQp
	 jffEus1MFOXwzgwqrC6c2/Zl1gLl4eUu7bYmy2efkwxysS85EMtd4JExhFFoBV3mdx
	 KfxxF/ZRW6oeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 752A14062E;
	Mon,  7 Dec 2026 19:05:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A5AD2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7CE8E605F5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MyCpI7of6U-4 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 19:05:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D98DF605D6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=f6a5oj7B
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D98DF605D6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:38 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=f6a5oj7Bd6sddUipmbzuxv0+zxGADpFCf7LwgvyOdVFxk9HoqPmFyE3VA4QH9qbG0LXGnhNWgUmApoK9BWWwkuyhdcwQT8wo0uUQtJkRsqcmCEoKjBWv9a15kxYJnWfLBWC+dnkOGGh0f3dItW/5ordmHNJyNr6jsLjAu7ZDcHk=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=AlDnpFXzYw/IthBGVjIPhm0rpdKccKhdozwj4j6PsZY=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796670330130523.7063159792331;
 Mon, 7 Dec 2026 11:05:30 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Jiaxun Yang <jiaxun.yang@flygoat.com>, Yao Zi <me@ziyao.cc>,
 Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PATCH 2/3] common: board_r: Run initr_caches() for LoongArch
Date: Mon,  7 Dec 2026 19:04:09 +0000
Message-ID: <20261207190410.861346-3-me@ziyao.cc>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207190410.861346-1-me@ziyao.cc>
References: <20261207190410.861346-1-me@ziyao.cc>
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

LoongArch now implements a real enable_caches() operation, invoke it by
default.

Signed-off-by: Yao Zi <me@ziyao.cc>
---
 common/board_r.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/common/board_r.c b/common/board_r.c
index a397e20959de..08c1e66a5084 100644
--- a/common/board_r.c
+++ b/common/board_r.c
@@ -102,7 +102,7 @@ static int initr_reloc(void)
 	return 0;
 }
 
-#if defined(CONFIG_ARM) || defined(CONFIG_RISCV)
+#if defined(CONFIG_ARM) || defined(CONFIG_RISCV) || defined(CONFIG_LOONGARCH)
 /*
  * Some of these functions are needed purely because the functions they
  * call return void. If we change them to return 0, these stubs can go away.
@@ -602,7 +602,8 @@ static void initcall_run_r(void)
 	INITCALL(initr_reloc);
 	INITCALL(event_init);
 	/* TODO: could x86/PPC have this also perhaps? */
-#if CONFIG_IS_ENABLED(ARM) || CONFIG_IS_ENABLED(RISCV)
+#if CONFIG_IS_ENABLED(ARM) || CONFIG_IS_ENABLED(RISCV) || \
+    CONFIG_IS_ENABLED(LOONGARCH)
 	INITCALL(initr_caches);
 	/* Note: For Freescale LS2 SoCs, new MMU table is created in DDR.
 	 *	 A temporary mapping of IFC high region is since removed,
-- 
2.56.0

