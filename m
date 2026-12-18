Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B84606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OL3yRrNh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWjwkmKZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 345B640D3C;
	Fri, 18 Dec 2026 09:46:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6gyVJ9H3UUb5; Fri, 18 Dec 2026 09:46:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B83040D4C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587212;
	b=UJqyJhAU7L2OwJUnanDellZJ4L73T3DiXagtcexmdZSsU/tG6TY9VvotPjj6DjKmdURi
	 nqmu6FuOUa846IHAt9e01bYWNI7dnpMk5kdD71ZarSa5AIrw7u6nKSqRLK9mJyMKrKZuO
	 +cMYw2edNWpe5cMotcs1G23y8mV2s0zlAwAu8eJoXuAQ7jiQkeytBwqqYYZY9Arweznm+
	 pwbvL4T/+mV6bCTOdrcsOXWNfxPCsygdzrNJP8WlCTeVDPDCMm6aKqIHc/QnGiLVzNyTy
	 0U49w354av+I+5vH09Wgo3f18oM2SupZneak3WXtf9V8B1GRegY6bD2wkQ3e9gsrGUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587212;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zIhDSGwwyTB+Kgq6ncUatBfhAhUvFC+O++9Z1+7MRlc=;
	b=XGbHkxTv2X3ke3NUHSe6FiutNf7INTLA/R66rTa7Ys3zW4v6H0KTGjxHOL65EuAxFidp
	 AdKGcD018kTfHjieS5l5ZjE05mYQy52qNWIfJlgM8uiXR4L0gjtrH87rMFQlgIRtp3S8t
	 rUST/v0TEVcIGv+DZs6I6XmyIA21Np8Zx8ZvRkhRxtrzEsa5BA8uzCfltEpapwSCh4Axh
	 jDwhQZptXduJskE2Buwv4+WnLIygfcACbexUHr4Oeavh3gqcVlo0qKoQ3Yg4OWYJrEyMs
	 hh85p+owOJEUjAk48QfoFzxfparALkHX9zrMfuCkINnWWrDBOwucYGf7p4udQeWgQmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWjwkmKZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587212;
	bh=zIhDSGwwyTB+Kgq6ncUatBfhAhUvFC+O++9Z1+7MRlc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OL3yRrNh+KioYVsuC+LhnkdQepisS2+YgCzDucqrg8IBMymbY5xZdxRqfi5nSHMOJ
	 VxMcnI+ZxvQFWnHs+CI/IwMy7HZCz//d5pmE5Uu83pPP8/Zz1/481UMIj9EjYhTrPE
	 usSbchg4Hf3vVPTTJq5Krcc0HktkHwCaGxA1AoTLG8yK2lLY8d3PXB/afMa3LbcYNT
	 uXHGw7a1635cy7o2mzUsgFvPdPCftzjCNtFT7wjFuOAo7ex62OyqZupLHP5eG/XZCc
	 7QWsbFcgfp7G/lCnmcgiOgCvYqCiDwffkPSwB8vmfGA8aWQQ3nb2pYLazAX+n5o2zZ
	 KlL8QHlnDXr1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B83040D4C;
	Fri, 18 Dec 2026 09:46:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 77141169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:46:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7412440D4C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:46:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UHtkOJxNavbM for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:46:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C225340D3C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com;
 envelope-from=gigadevice2025@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=NWjwkmKZ
Received: from mail-pg1-x52c.google.com (mail-pg1-x52c.google.com
 [IPv6:2607:f8b0:4864:20::52c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C225340D3C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:46:49 +0000 (UTC)
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-ce1b8d16c31so853215a12.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797587209; x=1798192009;
 darn=lists.u-boot-project.org; 
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zIhDSGwwyTB+Kgq6ncUatBfhAhUvFC+O++9Z1+7MRlc=;
 b=NWjwkmKZLSWyslY1Q093NjbQR1dsrqSJWCBnKfMkrDZYwHsjo1CIdHmKvX3Rp61tta
 4RRhyINsOkqZX+vappGBXtcjuVYIXLGcbiiPjX/fDZnDDuJnq2wjYb3v5C8v+KPMUJOv
 eJ1s/SvYpHVR7L6c7A5c3b3gdTeeEeoFmC5kiVWD7BND03wdGplXrt8yiKPVfG3HhFQv
 5P15z7I9khu3oDd2QmMolqonX8dGgDRXSBVfInQp7Vx/NXfA99CAOrOxxJgVG6m7nc0F
 a4cmdXFk6X+mol5LMXP4PY7yxRPp+R8ic8tf5VPhc3LzDV8i6BTbxY6eEe5SU0rhNaRb
 rVLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587209; x=1798192009;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zIhDSGwwyTB+Kgq6ncUatBfhAhUvFC+O++9Z1+7MRlc=;
 b=hUkHikcLm4bqk3exmjfRg2/nBYNrz/1OBItTLicDJvyr+6yfiE6U8E3JnpAULfGoGR
 tqyaehM7a4tb/o0x+hLXwwSjfkbdil/V8Vu3um3tAFT9I1hRsospZQ3CyWrGLQV//E7L
 DwLdTCg6YlYFz9QBR5tWIC9D/wwAF5xQGaYZOt5fS7+uEJW2EQ8BvAgmX2+yXW0bFqFH
 mlAwMopPbkuO0XG3erjAMgGCIS+t0sZQsolifsELwKs+2esyOoMxOr8eb4+aFKoRr4hz
 mIeNSemev5kHwVZIUDcL1euYKJte+vXhghy1Jb0Y2RMJmK9QCQN+6lCo+Wzs2qQX3fB4
 JZBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHrHBe63MQU7We3QtmEhQgplqIdU6bSpKW6HE2Qe/GunDls7BuT6t3q9FyYeR4nVboT9DOt5hs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFXyVAmCnI13cNsgHZUGFJNPOdYbq/cbSl9N4HRA1N8DNgmsGSl
 Gm+FKcZyy6P77YjV+Y17kMwwV9sBjyQY7yt/UeFjJGRyghRkNXpSYxnS
X-Gm-Gg: AZFdTZcTlnIVz8l6idxhTtVAWesoKtAcAVpqYR/m/OXpmUJ4tRJ3sM/gmPOL+eycQav
 CVGJYin1llfRzNfCNnbtj+mISagV8BJ/2QQfsX8IgARUA/FxDtbCmPfOIbJLkdBCcGtqi9d4aPT
 IZHenOG3FBVXDxN4gzbalQK3EOrBjJTwCIPMScby4pvRl33o6Ag0xBftco4JSfB1KXuFb5yXSjD
 mlcxWdfEeDy0z8dZmOFy5wxtHnNbptNT2WbnHy1dq1Y94cCUiXQKYWeLee4PKHo/JlCSvMNshkO
 b4uxyEsrvqhNn2bMS37/ADDU1y2kPxNuupk2ni+fjSt/HEL4FVkwXG1ABd/94MlTFMDcp2IdRnO
 BUTfhbRzFs/Hcqnu0nsgewYazssZ9qXhqrDKBWe44BSDIYxZCDTDYTfBLYw9dA5keSU+qlbcldf
 Xs0JMr50/OPDUzrvcTw0eDH5HEwfEw6L4tLYtoVkgtK1LhgCi48d8Zq+VnV/zNfiwmk7dKfMVYH
 sAdrO2Hvq0i6rUL7fHK7ONo4rzKlFmCXdtsOj3nUUpZ/5hU+4ol7eQ8siZt+Nf+rNdTsRht33ZN
 TurcoiSI+Q3GCmMW/mdCDzqk3l0GERIgibUUcJh37ZxjeyMLUlo43PP/
X-Received: by 2002:a17:90b:1d09:b0:3b9:73ef:d3e2 with SMTP id
 98e67ed59e1d1-3b98f5dcc36mr1318689a91.5.1797587208578; 
 Fri, 18 Dec 2026 01:46:48 -0800 (PST)
Received: from [127.0.1.1] ([218.17.198.186]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm1902727a91.0.2026.12.18.01.46.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:46:48 -0800 (PST)
From: Teng Wu <gigadevice2025@gmail.com>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>
Cc: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
Subject: Re: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55
 series flashes
Date: Fri, 18 Dec 2026 17:46:44 +0800
Message-ID: <179758720487.293179.11850013460620633377@gmail.com>
In-Reply-To: <20261215233528.GA604801@bill-the-cat>
References: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
 <20261215233528.GA604801@bill-the-cat>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:35:28PM -0600, Tom Rini wrote:
> So this makes gardena-smart-gateway-mt7688 too large to link. Any ideas
> Stefan? Thanks.

Hi Tom, Stefan,

Thanks for checking and reporting the build failure.

This patch only adds 7 flash_info entries (~300 bytes in total), so it
looks like gardena-smart-gateway-mt7688 is currently very close to its
640 KiB CONFIG_BOARD_SIZE_LIMIT.

Could you let me know how you would like to proceed? Is the plan to trim
gardena-smart-gateway-mt7688_defconfig to free up some headroom first, or
would you prefer any adjustments on the patch side?

Best regards,
Teng Wu
