Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1DB606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XgTxNplk;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=UVa7f+HD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17CCB82798;
	Fri, 18 Dec 2026 21:56:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9SreTItiHKT1; Fri, 18 Dec 2026 21:56:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D59D827A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631007;
	b=KjKFfZoLaScjww2poqVHXL6Os3Kd5zrAW4SYJEYgHZY1sggUMITg2GU0vIwrypX7w+zV
	 EGu7wn/nTy9T9C/psBXjbTu7Vq8AAGUzJhQJsJrmBSZTDA1nCQYFt1tExUvSAUn2AL9fi
	 JnXjoQvlZzwBEPYC7yKv/ugMIIDgKaRIxSHtc6JYU7ApqgbqLSVOBiSo4AGk1XUOaqV7+
	 1vYif00k7Yjsak564UxF3izlo6Hq0yifFoRqQblwfVszn8WLBZtXeoNgLgekapWLlviO6
	 IMmcGzgWAUyZyTnX3OoSMPuWng5e/xCQRagg7ThR9oN5yn1BdL09vd+0pEFUg4b52kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631007;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=fODMbyP+wj01G1zLyAyefr4H3AUgjlj3QUMcIsELIGw=;
	b=kZRETdPecAmwhat6cbMEDEI29tRo95UJJ6SVIChxS4wlGcql0LRVzeBtmtkA618UaSyt
	 6Vs/AkIAzr0Gn3swZKpCWatx/RmNiw7diGzvE15bBsokLCzjyQpGuJBV19tPQEq0Md3SR
	 KiD6LYAbAkCu0nyEXxDVEAwd2iYpDBAyaH9FDh7zo9QC00Lj7ciWj1hNUCHpGSHmgzD3A
	 5Y9/MiLMclkQCTvOdUI3HjS/Vx6S1q29oYcMWhkD+gpVP5zHcHf8E4kddfu0tYq0TXHwJ
	 x4dCk81Wslv5pebyWgbZ7PtJ8az/rd0Ba1Ldlw2/JvayUxSoZOzkLWdODZt11xc/X+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631007;
	bh=fODMbyP+wj01G1zLyAyefr4H3AUgjlj3QUMcIsELIGw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XgTxNplkSi+JgHo5F5+lBm5Ubn7l/08/MuA86zL+2wF1hFaQW9j2hT/OfRrzAMKx2
	 miQwW6KiS59y2zX2bzJ59PP9QJOSSMgmAc/qx/EH9pdyDt26NkeGH+i51NSfxMEt3s
	 zRRJI4Lu17/u5pz/az3TTcGuQZUZgll2hmclFyqnIj4O31IBcR2+mk/l+jQzgPvEh0
	 yVTnWG908jpeCaax5MkUD3dE+kjfwxEFUlC7fOxluxia/c2LbGx2pkFYmgVMZ6kmXv
	 fs/9Ul7pbkZz1ueBnkRIUxM7+PEcMuPE+3nHjPm19/N8YzAXRC516Pv0u1xDenV/DK
	 vKE/VU45fWGLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D59D827A0;
	Fri, 18 Dec 2026 21:56:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 13190311
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1101160FAC
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0yWgvgZBjgHe for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F659607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=UVa7f+HD
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2F659607D4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:36 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-57ed77076aaso1001636b6e.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797630995; x=1798235795;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fODMbyP+wj01G1zLyAyefr4H3AUgjlj3QUMcIsELIGw=;
 b=UVa7f+HDCkD+pWuTLz993HY2atFPl6UxIS9Im25EqbgVRGgQTLGXyEUd+uM6kTY2Ui
 EYX66401IVQymeQ8R7mxHrRhEYIuQO6WnEtsBWczPPYhkbNHgCBHJ+VkgEes949c0vZH
 yGuUCP3v8i4osblFgbh3dn/YdSGNFYGoHLDbw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630995; x=1798235795;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fODMbyP+wj01G1zLyAyefr4H3AUgjlj3QUMcIsELIGw=;
 b=I3RpFHutvsbvrGG+Hbr+pXg3+ibt0nJl/cKhqMa2oWT6klYqFud9Izf/NuVa8bxuPg
 yU6cdv/Zk2rx9ufIPMEca091P0AdGCZg0cVOsjBh4wTpKzMM9Qc5E5Mmqy8tvova8U/i
 Qp8KzoI7YbB2h7zKJTG2bUD5VJrSVBN2k6JYTvwb7CXmIpdaYty0AEaVZSupXmySPk6V
 RjMxcM9yuwW6fKH/NAQVjIDNjqf8ppPX129OvfJW5XDm2CTNsf2B+QcHV0/6NHlD7kFs
 y9LqEu4K1I1jFmg+eJbO33A5RLf57gwXcHjNCQx8wdwwIhZavV3czE64RleeFWErsHmg
 2CQw==
X-Gm-Message-State: AB4q+uHyGZ4OU0SNFC9Zqhfjsbo3z2dELTgE64HmsMctizboynrHZWXG
 a+4ir0k2YmAhFsvn2VSOH8zyfzOnt9ACfOJaoutrNnx7ILH0XOgQ47sS4KZYirhTLV8YWY9gCOL
 3Cqive2UspUTG
X-Gm-Gg: AZFdTZfugcFPFORSMMDE67S8QU9jk01SrG5Bhzm3a2tS3M1gjnvcFGm7sQsyRVthBqW
 OHH54EJE4Z8Q7dLQLpK2mT+kh3ab2ObQfGwpVE5Xx8z/GXmTUdcz7KV5l4nFwMvqq3k25pdz/hX
 xjPD1zxNxckb1mHnUFQTwa3zqGZLm4s8YKYjetgMrxwPrdRu2TKulXW2u+zDbog/HjoTyQH6Cgq
 On5ei/J+CdBuxGRXey3GbDDLI1xTXA+9C6y0FUtByGyC1bm0urpe30QcKur+n7WMLl6+yKcyGln
 qc5AB6GIef+FXtPb0lbfC2RhqUujsbB1B4hkIxOCj71Pcob8FWU9Qqj2pYkUDgI6T2I3BRL+1pn
 qo8JGlYZCoebS/yuGQYwZFizoMShX6SJbqO+W7UbX8Wt/vGLbmTVX8R1cxap3R93ZnMp5/6vIJn
 23d8u2dDeOnMkqjpPaKbEY7g92+baySDA1uDAhcvMW7jafSp3hDqYWVbnYtHIu2RQm1x2COEAXo
 zpV7rfrEvs4W44kYu6h63KCEq0w6n7/L+t+eoE06gKVHMy8QyRTpChj48rKIT2tdNi7rK7Oo9CM
 XLQb3ZcQiUlnqxTDKd4t3TQTTP340vQTdshEOp8sRCgPksfZRVOMnRiwkOKMTk0lHVpSoO1B2km
 WTqOtDJW3GIx1E7tMFnGqLOLojjlobNYTDAxnFA5ZPumVPasaj5xkGofkNFSNNSEBwrUON4y1/Y
 IKGzocHjRij44FH8kxJa1eVlxT46A41uxuSmUv/wfHalyRlmsPnlA=
X-Received: by 2002:a05:6808:178e:b0:57f:8780:9cfd with SMTP id
 5614622812f47-58542affcddmr23729b6e.50.1797630995627; 
 Fri, 18 Dec 2026 13:56:35 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:35 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Dan Holmes-Mitra <dholmesm@google.com>
Cc: Raymond Mao <raymondmaoca@gmail.com>, 
 =?utf-8?q?Frank_B=C3=B6wingloh?= <f.boewingloh@beckhoff.com>
In-Reply-To: <20261203022028.03-00-dholmesm@google.com>
References: <20261203022028.03-00-dholmesm@google.com>
Subject: Re: [PATCH] smbios: Guard invalid ofnode in smbios_scan_subnodes()
Message-Id: <179763099479.1640626.16243195494264430271.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:34 -0600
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 02:20:58 +0000, Dan Holmes-Mitra wrote:

> Return 0 early in smbios_scan_subnodes() when ctx->node is invalid
> rather than passing an invalid ofnode to ofnode_first_subnode().
> 
> 

Applied to u-boot/next, thanks!

[1/1] smbios: Guard invalid ofnode in smbios_scan_subnodes()
      commit: 21d37ba811de6454867b25f47bf62bc8d05b30d2
-- 
Tom


