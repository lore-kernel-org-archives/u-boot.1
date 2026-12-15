Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346FF606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0B7Jlg+Q;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YXgN9Yun
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 548F04039C;
	Tue, 15 Dec 2026 14:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 83o31kzIYkR5; Tue, 15 Dec 2026 14:13:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DAAE40AEE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797344012;
	b=T0Kj/LdxCC7/DRBmjzOxjZ/fJG1aS2JUFE0YoZG6U80cPALcaapcxqYEIK6Eirlisecs
	 rlHUTcUg75dfdKw1sM16iywKiVHGc1yHJiJ7yZsw1zxnFxc5clv/gKFvRVnkCQFiK+YK/
	 UttjywacgtXMnsQZfxZwgvCK7ByK/4ARi3nKFMSKk3Os6kTGpxlDez/J8LRwnUgEa5whg
	 VlC7qw5BhGlVAkCiePrYqaHvSTxUQswNJgLmO9qqkUrlgaF7+KPWnygMiru5ZFEHfnQG0
	 mHH75FbKBOR7uCe0Q00c1Cu46JQNGpIw9A5SVK/xmcD0JbeAYqIvQ0dYP6hOXFWr86g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797344012;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=KgUcZ1sALrg45ALuTpwTPd477qtCDZDFmYCmkYHB7zg=;
	b=lNDQZPMiQ1PGg5vnw2/Gi4r8ZqvrhIeYOIGsQiy7FHSZIp1tZ8un72LE2CCVJbuCn+qJ
	 qXtSevMdrmOY3HXVeRUoDLRWomGWOZiN7zTG8MMLycqxVWrwbeeF0e5dfSMEkzhKUaxof
	 EyhW2xaPLA2+ogTzjHN2PVn7xR/QhYUb5+AYKTIfjBqDkY26k76stYkBP2qW22EB5wrcY
	 LeXjLyPf82mWDOlyRhm5irL6k4gu9BDdIixu9PDNLKauaBOm1pKf9VR37JUK1s5VPv/q6
	 2xDazZHODhwy2DNTK5zacrGhj2fNeCdL+9AuLbowgtuIgMkne6gbNXw9ZlBKqKc/jfw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YXgN9Yun;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797344012;
	bh=KgUcZ1sALrg45ALuTpwTPd477qtCDZDFmYCmkYHB7zg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0B7Jlg+QTZq0J1OwcY202SVehyDf0sabUC21lneNpZlbp15F4B0h4E2GCfAq+U2O3
	 6Rr8MVyHLdzd6mXyeAKLyFBhmMzjCH5ykThGNw65zwsDLIYBPhy29kAUc/oOVdY7rw
	 SbeHeUBCv7D7JcE+qZU7yuWFug96XvenxMwyScxS2ln8Hex3EmJPFSwaupoNEf2kjN
	 LmjidoLAfIc8vhMloIPL2lcWZloSKRTBeEJXUiIg8VGanGi3ViPqBZzz0FaeS7NjfI
	 lPpMT6s9qKgqd3RN5QRLjdCMOg+aO285oQsughRte/3RpHiAo7l7EIbIQ3cyeaHnsJ
	 8roBRzYZ5QeUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DAAE40AEE;
	Tue, 15 Dec 2026 14:13:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D2D8E364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CF1AA4039C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RC_Qs10FGLcS for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:13:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 17D2A40355
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=YXgN9Yun
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 17D2A40355
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:26 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-70b875f6f1fso575748eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797344006; x=1797948806;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KgUcZ1sALrg45ALuTpwTPd477qtCDZDFmYCmkYHB7zg=;
 b=YXgN9Yun/t1V6ggULE/Ru6xsqCJ462UErlTRCxG5atp+McF8gUl4zvHH5YhKa+KXo0
 NadbXmYV8RWwu3QwQRbS+Y8ouglFvB3hdM5Y+TEKgyObc8K8QPYZdXl4qNgSwre/ZczV
 C5eiFB19lDwp3uckUuNCVZ2WjWJwQ7VNTY/eo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344006; x=1797948806;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KgUcZ1sALrg45ALuTpwTPd477qtCDZDFmYCmkYHB7zg=;
 b=foTFAdd/WFynYJlA+syreJBMmM9EqZT6CWD0JDBjiLXNo4x3mLiKUuizkOlWyFilB4
 Y0FszQ5qSPBlvIKCmVpD47RvgQZLtP7/K4p0yt6hjqpL63wmBDARillWUJ1blkKUjDb8
 YwCnjpMjGaZ4HMYZMzVw5zyLdb1D0H1tW6jS/VxKe3BW3kzUnQiAj9NnV0eD2/Ygc5SQ
 yFtsnCOaHgvG25+GN35fGc0YiO9KSeHjqPRfq5UZzpcidkVI0tyt2f97Z5+HmKbcoTZW
 rH9pgBRQcoNJw8ZpvW+pQpva0pWtJJb0aBxrqgr2d1X0/QScbNjlVnqO8oyzZ8dJJhTV
 4yFQ==
X-Gm-Message-State: APuU4Z/kK2ivj+64YxmgVhHEp0Bf9ZknppGnW5M1ZeXRGf0Aro1pVN+K
 qhmdjDXlnkscZNVr0QvUfiYIjhI7+MfQPLbLHayuKQiZJ61bpt4mm5e3kfM8itnyuAs0MjsrPOB
 1A8kchzA0iQc1
X-Gm-Gg: AZFdTZfL6FTFp5TS0J7LSc1tryyJNLo/eZjcrFaT9VS8ONhlKayvwiuo6Ze3oCa4CAG
 2uayP+/qLIwAUSBpUkx2RLEJUTrtD8wBIl3WtGjoMrvQ5r1/IJnPdvgbvZNyBgddgUp44wxNIKQ
 NfTASNaCY5FN5F27YHru/qNOl7PBUx9qzDWMKs685S8mUkPUCriLtsF0ogjmP6qdwjvsl49TxWh
 yfhVdfLJox/N3W2rOPWN1ep9o9M9plCHX1mpBqHMw2DKGTpTreSknvnqEHH2EvkwzrF7+5wiOAW
 juds3mJdLcWgWDpVxbch5JffuSiOXV7tdZwqWR5WRDAJT1lsUegdi3BQ9oDFnQPTDbvTCSfx18D
 8AWZNJRn8f5O5b/EAkpgKIGsTZsi52ZZ4j4oreCZ+poRzqFC7MEFgWa1dFGE1qlMJzJwglOT4Rq
 NhF8MgYP69/SMVMZ38/FSW0oxwBNph+8Nuqx2m4RYSbJyKgymXeyOB36G65le/urYGRObE7WJGI
 tHwWk1qGYpIxGRpVNYnDw7BUCCdXudZqBkgQm/meLBsOx2azaWixhMZoWMJGgg5C+K3RHpmqutZ
 62G7qZDHM/WUlmV8SMbgMmBCxXkWG+Iw7qE5lE3jov2NeYVcqptWW9iUI335ki4OHW9438bBVXX
 4eR0CVNPf0/JyJiGtKncArpK7gesMDaOZ9b0x8UkmmYWn4e4OOqNGBolvvkZH7PtzhW7wFpIKJv
 GIrqwoVrUSQj78rxQ=
X-Received: by 2002:a05:6820:f032:b0:716:bbb5:fec with SMTP id
 006d021491bc7-71dfa2475ebmr1815165eaf.83.1797344005807; 
 Tue, 15 Dec 2026 06:13:25 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa2f2e70sm1766941eaf.12.2026.12.15.06.13.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:13:25 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Sam Protsenko <joe.skb7@gmail.com>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261209054433.12532-1-semen.protsenko@linaro.org>
References: <20261209054433.12532-1-semen.protsenko@linaro.org>
Subject: Re: [PATCH] MAINTAINERS, mailmap: Update Sam Protsenko's email
Message-Id: <179734400526.254654.7678728631538423065.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 08:13:25 -0600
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

On Tue, 08 Dec 2026 23:44:32 -0600, Sam Protsenko wrote:

> Change my email in MAINTAINERS and update it correspondingly in mailmap
> to stay reachable.
> 
> 

Applied to u-boot/main, thanks!

[1/1] MAINTAINERS, mailmap: Update Sam Protsenko's email
      commit: b7a17dff7bd4f8d0eb11c44f97a404660fd8efb3
-- 
Tom


