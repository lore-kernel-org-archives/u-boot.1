Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798D1606A32D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l65NrB+j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=Fto+ChdB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 108F380DE5;
	Mon,  7 Dec 2026 18:08:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f1qUZcU5QR5w; Mon,  7 Dec 2026 18:08:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58F7A80BE5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796666925;
	b=JU6d1RvfH/Igfj6nUrYS8ispgXd2rxrf4yO8gRo/6tYA9xhQqhsawZ+qc+hlE2EyRr2a
	 9SRszDvpeXwUiHiy9kCT8+nBT7LqlJdmavo8PnswGLw16WyTFlYzB2UV61JFy3pYARsya
	 r1VVrfSDvb9IntffFINr+rR2NWu4TJQkvW4NxKUflUcVq+zVORn3ACoUbOQaP3Dse/Ie9
	 dqyS43tD2xG2QCKsXbgTZQgJ6VScL79uZ89mtoGOMi9pGRgploYyxxTXiMF8Rz5/6/EQz
	 XqlBJG2ou19LRpVYcSAuzKxdUAPVvjcitOOn9jk7CTPwGHBaPodSnSiaMLkRjrVHnrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796666925;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=q6aSX6ONRm63NPz6iXzvq+27gKJ/JN79ri18cTmRWhA=;
	b=KJ8AcWKLfS49FCx5s7QeSs/B7ExGuqXbhGbGrMyO47DSwt4FxzrOISKz4ixzZY7SefJG
	 Ozm5WUDza7JoYUSD6dkeJ/lPvU4UQn0jbVL7QxHJDfEAsCQz3I8j45uN9XRflpp/Jzim+
	 wzupa5FyAKpYRttbtNjm7/lS650v5f/6QcUMbaS9wjNjlYF+8ZErzK9uTO27k1U0WebDP
	 kbhNMdBJHsYyvD5wkAlMAqeBlaoGAF/xQWfm/iK0t7K3PJyoB4xIcm7Ono2jxJyIV2VkF
	 gpYKd2c4bVcGx5KYQiyf8IN349fxix+7EKmGXGGjnue22+iJN0pb72J+StiEQLHyZkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ziyao.cc;
	dkim=pass header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=Fto+ChdB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796666925;
	bh=q6aSX6ONRm63NPz6iXzvq+27gKJ/JN79ri18cTmRWhA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l65NrB+jBdJMDGASoVqMVpmFgQiilJGmvA1JSXGBJhqfH9xRDKu2jvjev6GRHb7e3
	 cs+MOqQbsHp50JU+dfx/IJojyYKig5HKJf8idRTqBQtv5BtFErLKMa+vi1bg2trksD
	 JzrFESfVDRZeurmTB/VYg0nnW//P603d6k2BpCMsq8jqYrEwcAJ1nBRCRxELcPUiCk
	 h3diCvzb5CDsVq78M1Uf5Qa6PiJPmxCULcwY/T2awD/MRq+Ph2ntN4Zp7OAiJxfqHU
	 uARZG5Dil3/PzirhY64rzuyYCJV8KNk8XIeSzHtHEszXOX4+FJWQWDIQwnDBpz9Hne
	 MrvGXGd7XIZ4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58F7A80BE5;
	Mon,  7 Dec 2026 18:08:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BC612B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:08:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BA0FB80BE5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:08:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2q_HM2dulaLf for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:08:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0546280998
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=Fto+ChdB
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0546280998
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:08:38 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Fto+ChdBPHb9bE/T1Fk4ZgAmGAuZwP4Py6gvW64AcOg3fJHl/ePMhJtgVK31EhgojIWgt2BouxhRTd1ekpca0VM17s2wa1lYwWSm45fX0mBpdY2guBneoZj6pO26LfpOw5Q/aaWX2OOxcUx8+9mcdVpKJw3c4JA7vNim2i0SlDE=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=q6aSX6ONRm63NPz6iXzvq+27gKJ/JN79ri18cTmRWhA=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796666909837418.419570526489;
 Mon, 7 Dec 2026 10:08:29 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Tom Rini <trini@konsulko.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v8 02/20] linux/io.h: Use map_physmem to implement ioremap
Date: Mon,  7 Dec 2026 18:07:42 +0000
Message-ID: <20261207180800.860744-3-me@ziyao.cc>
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

ioremap API is here to be compatible with Linux drivers,
to maintain compatibility we need to ensure we are using
the same way to determine virtual address for IO devices
from physical address.

map_physmem is U-Boot's standard way for doing the trick,
we should follow that. For architectures VA == PA it has
no impact, for MIPS it has it's own ioremap implementation
in asm/io.h anyway.

Signed-off-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Yao Zi <me@ziyao.cc>
Reviewed-by: Simon Glass <sjg@chromium.org>
---

No changes since v3

Changed from v2
- Collect tags

No changes since v1
---
 include/linux/io.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/io.h b/include/linux/io.h
index 79847886be95..ada6525a1c6a 100644
--- a/include/linux/io.h
+++ b/include/linux/io.h
@@ -59,11 +59,12 @@ static inline void iowrite64(u64 value, volatile void __iomem *addr)
 static inline void __iomem *ioremap(resource_size_t offset,
 				    resource_size_t size)
 {
-	return (void __iomem *)(unsigned long)offset;
+	return (void __iomem *)map_physmem(offset, size, MAP_NOCACHE);
 }
 
 static inline void iounmap(void __iomem *addr)
 {
+	return unmap_physmem(addr, MAP_NOCACHE);
 }
 #endif
 
-- 
2.56.0

