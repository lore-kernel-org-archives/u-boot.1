Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D90606A337
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pe4TnD3L;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YsW1hGJ1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6EDDD80E1D;
	Mon, 30 Nov 2026 17:38:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qmF5vPXWHLut; Mon, 30 Nov 2026 17:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CEE880E0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796060280;
	b=dxLeh3kPqlU+L1Shw+DJbx9irKPQMym4uVUwUwA8u2RtSAQUZpqgOUVlJ+qOcZ0AKIRw
	 tdmattVrp9EowWtqzPVNjehyYaqlu+9alnWOMdkztKpYTBaeCC7C5ZXdlmpVRhQcenkIc
	 0uMZtwubLojWgGBLcTcXw6KxYXUGNtKCOUuHf3E2hqEn1qN7jlK1+yZEu6KRed9UL3dn6
	 5dAling0gE6FRgef8G6fTdsyG4oxqYoqgX6/ASzzbofhJLD8Chxsd46JWsXecD8BNOKPF
	 eJN0bjJAdadyPTyFUolfhs2K6f0s9iAWm7xMu2OO87bK4mKAMDEE8LKSkRtjABhelmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796060280;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RTMEglQf7nLU8AloX/+LNNDBinIC0WHdo0Ir5GQ8H0I=;
	b=heosnZtgS8Aao92EYDjovjiok1Cfj+7nsmveOfKmC7iwQUi/MJEergWr/2Ofla8r5hbN
	 xu+/mRoxa1aqb+IIGb0IwsFxfIkFNPNguCyQ1/T/qVVIfmro0uNH7MbCKenDgpB7RP1g3
	 +OghlTi2DHkymQU0n/8e35RFrE4tyqERUvKXM62s1Gtxa0PQNf5NZiRqUUWcMWQ2ffO55
	 8kCx/Z2JpXy5ETS+W3AV3csCOQOS2sJcRuO31aRAlAXJwpRa7yqb7F3y46Y39OZQzMoNU
	 j1zLpfZjmTkh96dfvPFGK0WHoKipMEfjE2OcBaGe6mqFWdu2HoCyeD8WKZr/QWPIA9g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YsW1hGJ1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796060280;
	bh=RTMEglQf7nLU8AloX/+LNNDBinIC0WHdo0Ir5GQ8H0I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pe4TnD3LkJBhoF86Sk61rgSszZ6uac9MYIna9VAAgMfzM1JJeada8RkQQcakAZzgS
	 gNw0/+6K0JCqwX00ASCDfhgSFuSnV3vXE0qRIDNgoQ3DLWY3gJSHvQXne3ZxxkC/V4
	 37u6qfrhsNTaGigjy5UP1g+6E9UYJ91Xu5io8QZCScu+Tif0s0Wigqm5KuVjEza2q2
	 NJVPr/amfRM/QY04FTPpL8ubrvReIB/UiO1H2U6JbEUjtqEhCIF42CwPamLdDLHr9t
	 aRHnzZVkgMlOGE+BiraZQrYprZQZFe/70zgmzaB6qrs72EBz5TwtFX+/5MHJv0nuwZ
	 6mQifuPDdZoTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CEE880E0B;
	Mon, 30 Nov 2026 17:38:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 83EAE325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:37:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7616B80E0B
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:37:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RiXzFRu4XtuB for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:37:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F4ED80DE8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22d; helo=mail-oi1-x22d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=YsW1hGJ1
Received: from mail-oi1-x22d.google.com (mail-oi1-x22d.google.com
 [IPv6:2607:f8b0:4864:20::22d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9F4ED80DE8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:37:57 +0000 (UTC)
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-563a0462094so5129099b6e.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796060276; x=1796665076;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RTMEglQf7nLU8AloX/+LNNDBinIC0WHdo0Ir5GQ8H0I=;
 b=YsW1hGJ165eU+javn+B02B9rVLFOLDMQkYRcMaK/Kp4pkJCPuh6IuA2c0fePM9syIS
 rKjpxZnv/w2hIYTdTBC8WtSOLIBN6iVSqF+fZB4vy+WBH0WwjJO1uFMv5GaSiwkCUKh+
 seU8P/C9PtGzhukkSRpc1qmcGtsrSjFNDqF+o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060276; x=1796665076;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RTMEglQf7nLU8AloX/+LNNDBinIC0WHdo0Ir5GQ8H0I=;
 b=DglVFf1nXY/1hqsmgWQhPS9FhjsYliSeDFCEUmrGFLF/RI6Ho2tF/Lk6ekjg6ICB8g
 7ZUfYQcS7JxzHmA1Hl4jXQmPbGZQsLN4y/LiFCBjVToj6/19g4g641L+MMfG/5XXYFtg
 8Z9QBe00v0fCkrJNN9rCSXORyRmJJRzXWFXpOfeAXxJI56A3h9rva8D1qYVEG2BOtjdE
 O8AOX88ZWi23EuAArqUnxEy58OxsJha5E4xrfME9nRt8/LGFgV+OpAJRn+8avB7w++ik
 BBaZX1indiLRCcRqiCUmxA+58UA+A0nEhbUOP7od0nmeFUcd7moYJ3hNJZgidPTWziEr
 pZ+A==
X-Gm-Message-State: APuU4Z/+kiFcQ4OTrZJ9LYig/ANut/RP38VdQ3KwlbJlxRDHbMvc0y0E
 E8tJ06xC2gMmjbvUSaljKetgypx37m8lRZVPob/bZfIpw/KXphV9nkDCd172D74bswE=
X-Gm-Gg: AZFdTZdFX/eSHIOIR89CsP3bKhkH3c8lgfLwuxFX0omYKCOhz5GbuQ92mbIrn63wxlG
 i0wZDuPFPWdUEvRR165iUNKvFrfXJxSHJmZ5GAuZJgxv2DWIHU14d/uGmKkCzc2J2FJ4Qe0anle
 TBGYH61lwB0YYRtHtSCOEN0HPwjxulfax3pjh7DOwUjilFBdEjYetTSX2nuIsomMNOw7o1ZRAIP
 SMj1aH7kgdetHR9SeScP9WMJBvHPlTs6IfdyC4pj77IjOK645aE4CAIV//g6uLe1KXRlPABMeu2
 VxtZwGJGP4QhB5jOMpRol3dTyQ4H5/JxpS3OUvDRAGaBK0u54p0bWV0SUR11QxT4iS6qtHpvKQq
 m6AePGVQ6DOyFbsLqojTxFJrAMMB3P94p5V+i2Pr/iCAQO4TIHxGs9i77byX1koV1dLoQ+kXAE+
 Y+cZAl5c5j61MdNSfEA64RBOyXNCPwgFDzi0z9vBKXKHvmcXPXftvE435OfEZdoztcQ5RkBx6u4
 jAeAW7XU42tpMtOHKnJL8eyO0lKRnhm8OTHTZqbbdKY+R/9FMbD4+xg2iUphv/uuh3oPW0ariyz
 A8t4u7mF/SbuFMjkFvwDXRx3vHV1YpzsVYQVOdaoAGH6YHy/jARaf1EvFeY+op5ARq8+YBIz1F0
 Gq9t7D7vI+HEfhQ8+ooWpOsu7ctDUiYTJ+hzezglKYoIpfFattUtWWHwzqr1VhFFsPMPSaWjzhV
 vwaWqH6ufLsjnwPgL+AUUW0ff0emK+CfYtKj844P7k4mXzDOspiGY=
X-Received: by 2002:a05:6808:5198:b0:55c:928:69d1 with SMTP id
 5614622812f47-57a0b750439mr37754212b6e.56.1796060276008; 
 Mon, 30 Nov 2026 09:37:56 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a35655a5bsm25545519b6e.13.2026.11.30.09.37.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:37:55 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>, 
 Heiko Schocher <hs@nabladev.com>
Cc: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>, 
 Peter Robinson <pbrobinson@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261125044740.549518-1-hs@nabladev.com>
References: <20261125044740.549518-1-hs@nabladev.com>
Subject: Re: [PATCH v3] MAINTAINERS: Remove Dinesh from I3C
Message-Id: <179606027464.699483.11969107759947497337.b4-ty@konsulko.com>
Date: Mon, 30 Nov 2026 11:37:54 -0600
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 05:47:37 +0100, Heiko Schocher wrote:

> Dinesh has left Altera (Info from Alif Zakuan Yaslami) and
> has not changed yet his email address.
> 
> 

Applied to u-boot/main, thanks!

[1/1] MAINTAINERS: Remove Dinesh from I3C
      commit: 51458d6cf3275d081a567bcc3cbf37e69210e661
-- 
Tom


