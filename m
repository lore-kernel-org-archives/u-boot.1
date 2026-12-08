Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0175606A333
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tO3d8bgT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ler8+oSc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0738B60867;
	Tue,  8 Dec 2026 15:53:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kd-pRvmTgKdl; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4EF1A606CF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745214;
	b=nv/y1TVeeRyMMP4WAVKnPm9K90CrL215DCLYpBRWvU1CxGX868QKpI4/0kmxl68WnGhh
	 TDxvqSVTJlbmeGxREhpBbBY1Q4AhB2NoOElV2ctM4rnWy2YBJ2gGWIBtNmaieUtRcOh79
	 DXieAHi8Pir+sv4jRIJFudkbEh+EfQmaoryfyGz8h+ofPX6S3aOl6HSzrJwMbPdpLKvX3
	 9A6LVryeb/ZJCn6Ty4TSG3Cz+iBDWeLVFX1fulfvCoa/3PXlFQ+Ax5wZHVXz6x1vfczDk
	 FBthDDDjdbEPjT/tLrzmqAGW7M3/j+okT8o7/G2ATvvkXK0wKq3jcFGPmDEfjRpXCVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+22ftEbjHJo+6njVBfJj1WOvMp/Cj4H6digAOiTqTPw=;
	b=o4yqbKARIloFtcaBSLiW5CmtOXeN4O32+ire4t7ZeLEPXNZeZBYZFjBkSTC0g0Xvhb8M
	 5kkMEed2UJi0ERmsjtDrbWHLOwm0MdkJctvz8jGjyfLQ3nTuANIBiv7CFn8t5lmCZcd5n
	 0TPN77EU1Q1mtBoktLVmroZEB9UVE60BVrtJDsUuEY5VH/TdHqn1ux15WONIIYZOXHMzn
	 W7qvaJCB5C4ZVsl2LVQFXYr4G5BtV91DSRXC+mK/28tRizBtFsQ3eOJJznymhOJxAAU9a
	 f/elNLNedWyO7BQX97YfVTN5FVl5KUDMlsUmToDtsuyxKdIYTSXxQ2b0mQp33RiqxZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ler8+oSc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796745214;
	bh=+22ftEbjHJo+6njVBfJj1WOvMp/Cj4H6digAOiTqTPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tO3d8bgTQmbCF74gFhlj8Dqe2v7ldpnjzVPyaKMqO1y5tKFwUPI1/ovF65jTFL7Z8
	 ZTwTtRYygoe5XkM3ZsvV9nxqpQh9s/FKurAhs5K3l59SK4F4KQlaF+HojfEm2QrTHu
	 TPmNsjFjblDHsDf5BibhslmwjMC9rfvix668LqqF2iUrg7SHB5R4eNt0Wupgu422/q
	 30yAdrBUJW9/4/iy7+1RefIOP7gV9OmtFN6Fp1olfSN/Sc+a7SX06MRuAH0AFFm3/S
	 G1AkXOl8WkJ9EexdjcOakNbmUFs+W+QT6FBCaakBzAGATPPdV6N1+Jyiq/FTIqsLHQ
	 F+zMswKpa2lLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EF1A606CF;
	Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BFD025C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0DECB606D9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HiHG3j8J_L2N for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:53:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 34E50605DB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ler8+oSc
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 34E50605DB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:31 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so37105885e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745210; x=1797350010;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+22ftEbjHJo+6njVBfJj1WOvMp/Cj4H6digAOiTqTPw=;
 b=ler8+oScHnQK+ZTXmWlCXqonepvALQkCar+ErNB2KRg1h2leVjzCMC1zGx1kc4mx+I
 NuD4P/b613H4TLSdxZTev4uUsJWKj11puir7UhOdYBP6VM9aAWhYjt27NSzQu4RJDPLs
 nDCDUxLjpQr7f6eA9P/tBukREgMMDCoUsGCTWFU9y95SptXPIgMCVMWtu6hZK+QBVqCW
 34R3b0Ep8hyfc3OnelS1K9aut8oJGe7zV/AirCXlnWCSBHe99Cn6+y6bicUgXr4JS1xa
 2uc0vgbgWtvhym7i1vMyicaC8Ry/yjyC/CM0tqOrucGZcuUghUQvKAIaCoJEmLW+MjvF
 kysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745210; x=1797350010;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+22ftEbjHJo+6njVBfJj1WOvMp/Cj4H6digAOiTqTPw=;
 b=fLH1h11Vv32xrgNSw5HvQfyvR1SADfPQTsss3LGIt88eMHhrbQWEkJFf62KUYsjb0O
 PXr01DjT77swaOb84eYUOwFHbYM61aneWnIz9ySIK6S5pSZAuZu+9WD3iXoSvKovLv83
 Nkxz5JTVDDfjZ3ilWRttGrc1aDxE/3I1S6moDkIa7J8y3WWRaA0XW7FOnPI7lXYzPuUx
 WVjDvOiWEPQFmvf2JYKdGYLN1JY7SrMmCzsYhhinQEWMP9AxfKmdqxlx/2amYWLZK/4j
 0eDx6sudde+Ly9eV3CJGwui2ljsqPG9J9hPjXuXHbg+5XaohgpkfSBpubERWcZ7K+fLF
 hLNQ==
X-Gm-Message-State: APuU4Z9ZKAj/gO/yUSVlBdYnx3sDFNnKtOJFDX/qJGjvSyFJWo+3gaLO
 9absqH2YIO9lO+M8VV0i0xt6MSwhZKQuMNPYUjiIFYT3OKI5H2DjUZmsaLKksT/czewtGaoscKf
 o5lSnEPU=
X-Gm-Gg: AZFdTZdBemH5zExxIgQ+wyMqWZhTp1D2jKVYN8HxYkxhKnc7QAlo3ewWj7WCxVMcEX9
 5QUVUHCK9p0hAmWvTxzttarhJ6bm/PfgAKWfNLDQC8yrLyJ8j8AIfK3YdvFa8GrphN0mtcUhKN8
 zu+m8tgdXJMMRslbqC8DqKVACImBDRfTBE4By0YdWF461FwI1HgwoFqPYNpb/09s1uwo314q5fJ
 imWmNx1eGoNi7uMkLQh9krcW3dxsrZtFCDPmJTr8LZZlo08895WyuKahAQjJ4B+g84Cm1CZCUb6
 U4MdbXs8fEpclIhSRwsO3Zas+YHes5dwcNm2Qf8tXMCT1GB/XmUwulYGSY42nXGsf63VW3ZYIfu
 zhQB/az05eJp/dvA98ZBrklbpQkMIL5UDKjJ8AYZJ/ubzyCfzNMFU/ZDfHIth9fU/hNStDVbs43
 T4KM+Bl5b/h765ZnXL+5IVafnjHb0JkEVV4OJftL9/IebbVZqifgzNytz/rtlFcJrWjQhEuEym+
 U0in1PbDCI+cqCrDBFcv7zdSup2qjWb0lZNX/nVFTPMCdqRYP2NJ0UwMYVnyGVkZfG2zEpuAAsE
 XiQmKYYtVe1MWeV0SSU5xeIqjoNoyfI+P65+q2SmqMOg6KuP790WKUrcl6G4o3TIP8DlWygTQAQ
 FsQ4/pgO9CpjYmehDPDJKqYhb29xa1PcSBwKbhi5fhLDfr0uGDboq4p7oB4LM+uOCVMSwwRezl7
 +kAHys5ijPRg==
X-Received: by 2002:a05:600c:468f:b0:4a3:59c9:a743 with SMTP id
 5b1f17b1804b1-4bbeb8ede08mr308517745e9.27.1796745210039; 
 Tue, 08 Dec 2026 07:53:30 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm107107255e9.4.2026.12.08.07.53.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:29 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 08 Dec 2026 16:53:55 +0100
Subject: [PATCH 1/7] scripts: kernel-doc: fix precedence of negated pattern
 match
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-doc-building-v1-1-4e3a406b9748@baylibre.com>
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
In-Reply-To: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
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

Recent Perl versions warn when running kernel-doc:

  Possible precedence problem between ! and pattern match (m//) at
  ./scripts/kernel-doc line 1599.

'!' binds tighter than '=~', so the condition matches the regex against
the negated (empty) string and is always false. Use '!~' as intended.

There is no functional change: when the branch was skipped, $param was
already "...".

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 scripts/kernel-doc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/kernel-doc b/scripts/kernel-doc
index 6dda8cb51f2..fae997a9a27 100755
--- a/scripts/kernel-doc
+++ b/scripts/kernel-doc
@@ -1596,7 +1596,7 @@ sub push_parameter($$$$$) {
 
 	if ($type eq "" && $param =~ /\.\.\.$/)
 	{
-	    if (!$param =~ /\w\.\.\.$/) {
+	    if ($param !~ /\w\.\.\.$/) {
 	      # handles unnamed variable parameters
 	      $param = "...";
 	    }

-- 
2.56.1

