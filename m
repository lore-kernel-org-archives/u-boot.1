Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCFA606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X5VIGqgl;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bs/0bcNR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AA25410B3;
	Thu, 17 Dec 2026 13:31:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NV5xHGYStomT; Thu, 17 Dec 2026 13:31:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 71585410B5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514279;
	b=bfbE43LVrkokqjq40fVVlbsf2c2FC0ElRmStoKfW81OLvczf25s0mycIjkGSI+i67N0j
	 eN3vVSmIejdwD9FnXCEuX4ET8XGaT3LWWYB8SVAe+9GlTE6PA0oEgP+ABCtCp/OasIrrE
	 LHsa1xwOOj8VPN0B+6wGs+aqsjpDuTJ8pVynXEASZDYYeizMqIMjIz0knhWX4cAizpc1R
	 qSH1OhzmILAwp0mP8NKw9/FEn6K4pm7+QpYN6js7Tvv+SxblGrmomWmNTvzzuFebGO87g
	 8+0Lrzato2z7tMePTKd5y/rE6kMrxFTFOv0pxetOm31YZDgxjCkyKGeGhTC7Mt92b7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514279;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JpBDj35iCygp1j92BGXEpm92vJ3jnd4tLTKN0izo/6Q=;
	b=CCudIECtzUAPC7k4QP8KEpjQww0JpLxlERNuH657eaNeHwMwaRTvWpPTrHOdAvv8CXGU
	 7fAuml0kR0KrDwDlwUEBdHpxeUBj/P9r8HJxSevkEiiLwmT1ZLVSOVdbM+RvwTo59q8MB
	 4/bWRyNHeAIgMsADJo6tPvMPnX5NEJ5ywBfOMxogOK0/3t7qbe/AMouTrzecFcrnpdiZN
	 srUImMeAniXhbRW1tMWU+JJfNQFU+QDD7b51Aof2Sn0tvYVHyHl7ua101cTnriL32QxId
	 hrYusvDuVqTmd94w9FeXNvOmhMvyUtwtOBVppew84h8klNb7bN3oumj0ZZa8H0czY2A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Bs/0bcNR";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514279;
	bh=JpBDj35iCygp1j92BGXEpm92vJ3jnd4tLTKN0izo/6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X5VIGqgl5krKV6HdKB/BF3KB6G42sx6HaF5l5jzHRWpBkqInATpODpSmNcX0C+Apw
	 DtlbPQv7U1GEGaKshrP6JHXkzdXj8Sd09pag5XBEzpFUn+nx0RWG76zX3Y/2byCOrd
	 nbmJKOYBTizJwrQcjm+ML06UN0ZBl02kdytqKns1JwmDZW07IRNaxhnOQTwFtoue/b
	 B/OI1K9DRWr1L2bGuoYn1KRdOJdgq5oDmrGGXPrm9YMBYU1m0VhqAQRJQOieYAhZja
	 mv7qrYYrIXvjWaM/kFqg+wSXTO9Zi1zUlNwzZWnjYv8gZohkwe/IiUgmRlFlj6KZu7
	 SOL3AuLMQBDwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71585410B5;
	Thu, 17 Dec 2026 13:31:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C22E111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8E07F40F89
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4DsYABxHogyq for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A4E0A40F9D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::533"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::533; helo=mail-ed1-x533.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=Bs/0bcNR
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [IPv6:2a00:1450:4864:20::533])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A4E0A40F9D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:15 +0000 (UTC)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbbe954so57185a12.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503834; x=1798108634;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JpBDj35iCygp1j92BGXEpm92vJ3jnd4tLTKN0izo/6Q=;
 b=Bs/0bcNR/unIfbOgh1A89VAfyiu4VGSmOpCt+wtNYjMB7BWteFfrbRj8KpkrtbgB4U
 xlFL0V+9bazvrJgFseTKVcn5B3YlGugUuEFfs0YHnOQxbOnq6GOzQX48H53p/rzq6Lrw
 UOa++FCkssyq3B/50T+5w0GiTWlgJjqtyUiZTWWDjpey+7lJWOjQ4GNUSc5BsTOFgDQM
 HKcMjdS54zvOCGESks74EtF30IGXErXd2jRmjE29srhHP3K3nNbmbsDETbtVOHGKeMqL
 SQxfWMmqSqSTX996xNWIoHp7njVs7TscVJQwCLdxVa9bzGVuHyeXlgDebLqWG3Y6siKp
 w8Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503834; x=1798108634;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JpBDj35iCygp1j92BGXEpm92vJ3jnd4tLTKN0izo/6Q=;
 b=FVQCMOFRmjAYsgEYnjnSQasuio2q0w0ohIQfbCPN5ll8uui3FOHIFAL25AmRpQPRA1
 Sn0HGS8munLd9Kw/ypjBSWsmO+hHCV/rrhxnO6UFmM+wDBgHFZSdiiddyqgUcvolVlxe
 5nf3s+UKkkBKp8zHwxGKZLISZZtbMlPav+6HQZfHlys8G6DLeAkk6Ygup5R88N1XYBDW
 dM6ke8uLcoT8dOJTgLVsBKYZNxfU5y/YLh14qeujditPkBVgBtOgpuRoBPJ+V8M3Pa14
 H9vB8+0OJgceXT+BbtuzAWhq62Jc5u16PDV2FtsTKRhXQov6SmPUdt2j151ani8822l0
 k5hw==
X-Gm-Message-State: AB4q+uFzSgB4IwBXTOcYQecf+jga7joV351L1/v5g1wq6O1OKGNwzqSR
 7XXbj3rzJcS9W11Z6q/1bSTsU1uoBN8wGjBRUdxjVcPwQiRpZMy79B68ccObMF043OBCcTbZKCr
 xwpES
X-Gm-Gg: AZFdTZfrbWE5b4MJqaNn4WD6zm1pdLOLbQhp+19ogFwgx+arwKkQkHwgEg7iJi7yNMZ
 CH65XgBZT92MortiKgwEgLPYrLn4QeENdoSoEwtb226BG5GNxGf0rdkZONh2zE/+Oi643FiO1u7
 vXb9cp0YG23chEblCwiuY90MekiaZt3N9UGYuFR40JdtVjC2JQLPKvtmbLWtmlK/FVtQA6SMM1a
 rW0+6Q+POXg5KRmcK9UxmLjsuYLQPukdzIiDl0Us8ExrkKIHD1k5CO2FB3H/8TwK0rntqcBTQ5B
 D8/ZbS5V2d2EvNGh2q25ZZ2Ez/iy21hQeYxHq/o5azoYQEjweKe+UfmDRVcHsRBAUF2hp/JFXFf
 ScPYX9iMgvI3cSHsxyRb4FG9jq4Riwy3Q3OJU/LBChLzDmdWHyAQXQXHpqrvbkJYSYisVpd7F2h
 yFKfloF96vS6DD7c0/dYEgufQg48fKIqhT5L2ufTZRlUdaUJvrtXvyUwWxfKle0oVU0uewTFAhu
 OybCbySyFeoIDC9waEUEQKVlPAX4WYtt6e5cBwR6OE2vmVR46xzHs7BtPl/2vg9yLOIKn4lx3f4
 7hdo8gHWZb80t50tSSBB+EX146HmqW1DcvlpVB4Lfp1wP+ciWRuskp/R8l0WVmpWSGyC76606xF
 CD3t0in9YyA==
X-Received: by 2002:a05:6402:c6d2:20b0:6ba:a79a:375 with SMTP id
 4fb4d7f45d1cf-6cb350a6263mr854032a12.3.1797503833952; 
 Thu, 17 Dec 2026 02:37:13 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8065cf6cdsm2739514a12.36.2026.12.17.02.37.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:13 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 04/16] gitattributes: keep the Mbed TLS subtrees as they
 are upstream
Date: Thu, 17 Dec 2026 11:36:41 +0100
Message-ID: <20261217103653.2814395-5-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:31:11 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

.gitattributes sets "text eol=lf" for all files. The Mbed TLS trees
have files with CRLF line endings, and binary test data with CRLF
bytes in it. git changes those files on checkout and on commit. In the
framework that breaks three binary test data files.

Turn off the text attribute for lib/mbedtls/external, so the files
stay the same as upstream.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 .gitattributes | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.gitattributes b/.gitattributes
index 7a7c41635602..a0e1eb8b82f6 100644
--- a/.gitattributes
+++ b/.gitattributes
@@ -1,5 +1,7 @@
 # Declare files that always have LF line endings on checkout
 * text eol=lf
+# Keep the files in the Mbed TLS subtrees as they are upstream
+lib/mbedtls/external/** -text
 # Denote all files that are truly binary and should not be modified
 *.bin binary
 *.bmp binary
-- 
2.53.0

