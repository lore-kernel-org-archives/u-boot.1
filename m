Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9B4606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 22:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WiJyduab;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=AH890215
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3168740B8E;
	Sat, 12 Dec 2026 22:35:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oGaFtf8BPAU2; Sat, 12 Dec 2026 22:35:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 433AA40B41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797114953;
	b=Ts2uRa8XAZ7GyiEKhy8bhzUMG7+0iKeEvx6UG37C8FXHw+3z6Aoe+Cl0JrKGAdDs9T4v
	 YAJ8mN7H1M7L2BDaBwjFUWn+iNhQ5Ewa5/6W8Pqtya/HyXBtjH2c349x7Yt0SxAdWB0Rj
	 +436DF09gAbO2/mDKHd6cYMoDoZjerUhnDNHdWtyutxoVc6YGLVLuQHdDO8N1qZTad99D
	 ycs1bDE8DNikeGme+Vr1tjQRfDiEsGUd52MGRC0nu+oXJZnvLGMiSCeqB41iYI0Zcsibn
	 eMx2g9I6poRC8CCAP0r8S5dDdAMLnUzLG6wGesgMHEtK9z+FT3qdQRStHjahyhbwCrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797114953;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hL6EWT0Y0sUMeqsqV6PhYaZ+iwPF7lIU6xhnQiwCe84=;
	b=sgOpaD1wMCUP9jYfJh3JQ4/fOgwNeTC7Rsi21/VndL6TJteq+cFq+/6AND6iVAcaxS05
	 E8hodcwxjOPQTk1qZGX0FYpykDKnOHispgQ/keGTfwKMU4Y3zVBZEAQ9y726vmUmp9Fnx
	 Ly+MI7c/CTqGi8DQ3hkj+wh4TWulcKqtMF/k18A8TLGV34fpZ2UQXzMNyB40eAkw3jqI/
	 NWA8sVMmB3nDOLMbXCGZshM1quBzkwyfv8wnM4dksH8wroc8impXtcmvBRcyv7tZl1VDg
	 hn4v39et9hu15+plG5TJTkSU5Hu59K4XTM2YHc+1JZAJjClSgL6E8725Hw6RilNaM1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797114953;
	bh=hL6EWT0Y0sUMeqsqV6PhYaZ+iwPF7lIU6xhnQiwCe84=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WiJyduabR8/nTBqJ1ivqT6vcOxsqcgtws6oadBe4wCyqHlykzFKOuo4epNrfX5qNo
	 7m+0WWn9UoaTKoDcWGAxbull+OjooSCuBfLJqhrA3r1G4kxLPX6OwBUhfovw+Opq0K
	 41iY7LNtuzHqHjy4DLrMYAIzix0ROZDd4mbQMQSnRvrOIDjDGKl7H6Y3f5Rc5ajPh5
	 wRi+vlAUSGa6VPF9d6Il7KHinCkRUjhVS2bVVEfCLglBAZQHADWvYHA/VNCnlOlXX6
	 Hn0XaITeVYCDRdaGAigM9mrm6gyQ2f5LQwYbeMNkzqeJl9fxHLF9y8/h+6bfePL8ys
	 GOXlcv7p7fp9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 433AA40B41;
	Sat, 12 Dec 2026 22:35:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A7336D7
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:35:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8B33681099
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:35:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GtOKn1axdG1i for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 22:35:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BAF8081095
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::9"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::9;
 helo=mail-oo2-x09.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=AH890215
Received: from mail-oo2-x09.google.com (mail-oo2-x09.google.com
 [IPv6:2607:f8b0:4864:31::9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BAF8081095
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:35:51 +0000 (UTC)
Received: by mail-oo2-x09.google.com with SMTP id
 006d021491bc7-71bc47a6759so474501eaf.0
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 14:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797114950; x=1797719750;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hL6EWT0Y0sUMeqsqV6PhYaZ+iwPF7lIU6xhnQiwCe84=;
 b=AH890215/f/xTd/8LIoJqeKUCXFs5ukiebGA8pMmsEWJAEk09TEdpoWb4WyRjEwlAj
 eckFy6HLlZv6JuUVPbpxlvJc7Yeerowlu1XrUvzwaA9GWLO3O6nhGXPnCAapI+5ATaxu
 2jhiprM9WYnnir2fTqbmxvi2KLIxQtBW+Iem0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797114950; x=1797719750;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hL6EWT0Y0sUMeqsqV6PhYaZ+iwPF7lIU6xhnQiwCe84=;
 b=HAAp7+uC9hhLLhMYXIfZnr6uII9msrob5gCsi4FfiqznWyHikkHNysBcqq4I9/wYrM
 dd5u8ogGqCvO1AituktFjWIqKcW418HewlNpxN6eoIrScde9rmRFfv2yxBfxcdLrDi3J
 CIIOlV5N+ewwNqpzlj98pnB4wpICvEPir+jGMSDWCK7AZxeXs4SGliLYJUEhV/x3GJjI
 ExKRYw+mV0jyyAur00I252fNgC5qHmCyIMbHeqtl/hbNpz1Wg3u4VweHd8MI1RQYIjFA
 QkAi9yk909KpXkv/WlNk32f+HNtdN27EIaT5QUbRuHpK575ZSNI5FORrUgAqq+/bipnv
 6Asg==
X-Forwarded-Encrypted: i=1;
 AL+hErETYeWNTxlil1tAWAByVeoPXzq8TgOFjtto39ryuabmeeg+oNGu9o1aRz7U/aBB1IWZKoxx0bk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/vXc/DV2oAHBuiwpaL0NtH5o/0JgP+o8An5iT/m/UaPyQSZ3+8
 2J7wx+G0Q5P1kMl0xmrXKU+QVjvz+3xMFAO+MwVGGH+iln9n/QN7BHT0GxLLhmKJlyU=
X-Gm-Gg: AZFdTZdYbdfNtU6TEzbOJ+hXssQ28t9G4LcUMXpOBbjedT5u4gAHPpnAs0MCDswkPqq
 aQ0j9dOzt5FU0Po3m5xFikbFW3tRMl4y45XPDJF3lasCVBsENOxnd1HfCzc68tvssoJMccYcaIE
 02QZMb/mQRBRD0kcCXLkqK5aYyHMXO4uDetkNGjp3pT5h2ANQTrSaLjY8ziyk5GFMDq77uPDaMh
 +uuASFGqnuJw6G86g4FKBnNJGst4hkXP6Cd6GXM1l6u3dHdt02ZOPGP419t7l99bq6rWjuTuS70
 ONd1yvPGvQkQBuzABN3KxFHUJcPlVQrygU8gc6/9wnmIgA20ZuzYtIkrA9Ie/neSDend9ZQxDpL
 638NoW4gl+bLX0fF6UfGmrLrl8Bv1snG0d5caNju5XHv+S8UQUtfcwQmJ5SCEyxgkY3QbT3KOHA
 wws0wwsmryiOPeIbSB66lUQdHrMjvvxNkOwthYgZfYQUukISs0EqH9gYjwC2AX0WXoa1OTmcA/7
 gpr1XlTkkY/x+swTYKnjuBgLqkSCfOcy049MwDMpLJoFPXmz/fMqQIyEDYRU3W9wem75StsRuRo
 KiAXqS4frubUGiUvWJR11paTztogZCoKfnP8Tlb+QYmvpS6m2q09Uwj8Tilk5Fy7GJz4xtWoR0X
 jReQ/kai7yCz9MhIgsS8826S/iV4N2CLdvXY+g/uWKpYTq2jtrtXzQz0m0Skyqi3U+rJLRmFNzc
 9dRoquuMhP3PE9QDfwgIEILeUgMcX2/A==
X-Received: by 2002:a05:6820:310a:b0:71a:fdba:b5a with SMTP id
 006d021491bc7-71c623d7c33mr2071774eaf.43.1797114950322; 
 Sat, 12 Dec 2026 14:35:50 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5dc3fa77sm3016742eaf.10.2026.12.12.14.35.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 14:35:49 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Dmitrii Merkurev <dimorinny@google.com>, 
 Felix Moessbauer <felix.moessbauer@siemens.com>, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <35cab7d4-0851-40a2-afd8-af806173d6d4@gmx.de>
References: <35cab7d4-0851-40a2-afd8-af806173d6d4@gmx.de>
Subject: Re: Pull request efi-next-20261212
Message-Id: <179711494932.3701784.5385731114301275842.b4-ty@konsulko.com>
Date: Sat, 12 Dec 2026 16:35:49 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 10:30:37 +0100, Heinrich Schuchardt wrote:

> The following changes since commit 1ee9117fd7025b47e53dbed378e7d583bc5710e8:
> 
>    Merge patch series "tqma6: add uuu config" (2026-12-10 10:58:20 -0600)
> 
> are available in the Git repository at:
> 
>    https://git.u-boot-project.org/u-boot/custodians/u-boot-efi.git
> tags/efi-next-20261212
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


