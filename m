Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B914E606A338
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DHmKjfle;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=TxfJTkBK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EC6280F38;
	Mon,  7 Dec 2026 19:05:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oLz9OS1BOyeI; Mon,  7 Dec 2026 19:05:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D86E880F31
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796670344;
	b=eaR1fZDQwEU5Y88EcADn1VhgtZQBbzAS5dLVB2JhoJvie5szH2jOkcEa8uWL0gsyFP2B
	 JFadwTXzcgrOgT6DmBHIpxck/sTzOdYE/ZXcWTFoND5mkrzIKR29kwOxjxZlQyIy6pMDT
	 wHcehX4AC2xx1XcVIJ/P56ImacFqTAS3YKY/3vtD2FHflTdmUZgZr+ayvM89KiT6xHiX1
	 L4Lu6C0ZaqbWWUvFhMROI8r731nGZF3emaRlWMsKoeybstQgkHj2XHImF0siw90mgBxVN
	 jH7HH+28t4KztIaj175PkxzqPuVBAiFZexb2tS+7q/SjD7+YYOkbXGTR2xG4VAf/4tA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796670344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/CheGyIGImmyDaToLb2AxNQ1zDKP3or4z4Msrthl9AM=;
	b=I1/w3VRGolWGW59sEn+LiQC4Ob9FyVCD2wkFGyC8x4x60W5Jw6PfgZIJ/zH0RMKudh1s
	 9nEL/0URXKT3rvL/FVAV04PYonKimy13Wyzvm0ydAgIMIJeJ4x43yiCkm8PjByteUo378
	 y/y1Er9nGV4wzdr2EBtvCMYwCy6NNEQ5h5ztorBDuwDevqHUUehlE8RWWgqiTY0w4K2UV
	 hP49REYvBr8cZ2A8vJPYH0MDmKiiPvCD1msokyzHzK+S2Jolv2hvakJ4vJuZqLfzalyrG
	 FuVrNGXJzcnEx13Ezi/NwKO8yxr2kzT3FIOruy1oAeKkhENBdvOtSVyS2GpCjxOBa2g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796670344;
	bh=/CheGyIGImmyDaToLb2AxNQ1zDKP3or4z4Msrthl9AM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DHmKjfleJOxjOcRT7lxyDYMOn3FohOPv4Q5Vjj0HR6kZGY2aHRrQtuoZz0OeOxsc9
	 ZHIDCX02ZkDsQiIojggPibjEL/2xhyxOFOBkY45eFMH89LSlNsIEJq+dnBtdVC6sg2
	 B7n4aK1oWkludKf2QDs0I4aLGrXie3BZv8QgvZfH+LEjMY9rybnS+iNLadUnWm4sRJ
	 DJjOshMTnlvyIratKRLGrCu3dsR0pYqU+Jr4mUQAUUEaOW2GkHqEL0gCl9JexlKbro
	 P/DBMWAAApVOfjxVVUcKsG1jp1h4hX6pvELQTPjdvne1KCGsLNL4dpUNQ2UuiOTU80
	 V0abQuWJKHNbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D86E880F31;
	Mon,  7 Dec 2026 19:05:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 876BA32A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7A14A40082
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PZbPG8iUybUi for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 19:05:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E3FBB40049
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=TxfJTkBK
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E3FBB40049
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:39 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=TxfJTkBK/PawkO0Wcg8gl/d0y8kSJp/eWEnP1QaV3aXuu/wPigQkvDDzS12c1PWMJXKOuHs9aEllV6Ih4XFq9IBDt302RCRq+3X3VAWFk1jYggSzLHTvPWm39nylwufYpXw/2qG9tdtfix3ENpHE9UOwdlEDyS3ALSPO+hr7kEY=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=/CheGyIGImmyDaToLb2AxNQ1zDKP3or4z4Msrthl9AM=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796670331732866.8061880704997;
 Mon, 7 Dec 2026 11:05:31 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Jiaxun Yang <jiaxun.yang@flygoat.com>, Yao Zi <me@ziyao.cc>,
 Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PATCH 3/3] doc: arch: LoongArch: Add a note for D-cache support
Date: Mon,  7 Dec 2026 19:04:10 +0000
Message-ID: <20261207190410.861346-4-me@ziyao.cc>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe how cacheability of memory accesses are determined in the
documentation.

Signed-off-by: Yao Zi <me@ziyao.cc>
---
 doc/arch/loongarch.rst | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/arch/loongarch.rst b/doc/arch/loongarch.rst
index 93eed74fe666..3b280730c311 100644
--- a/doc/arch/loongarch.rst
+++ b/doc/arch/loongarch.rst
@@ -22,6 +22,11 @@ Notes
    instruction-only. This is true for all commercial LA64 hardware. Refer to
    arch/loongarch/lib/cache.c for further description.
 
+4. To precisely determine the cacheability of memory access, paging is enabled
+   when turning on data cache. A handler for TLB refill exception is installed
+   in this case, which fills 1:1 mappings with cacheability depending on
+   whether it belongs to the main memory (``gd->dram``).
+
 Toolchain
 ---------
 
-- 
2.56.0

