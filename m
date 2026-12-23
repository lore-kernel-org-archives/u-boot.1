Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39010606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ltdqdax7;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=W3BYEyQy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1061E8100F;
	Wed, 23 Dec 2026 23:27:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a-2YTNT1sMM9; Wed, 23 Dec 2026 23:27:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6A0F581094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798068428;
	b=gCdVFQFuDRERx9x7CXr9dKyiKaxt5xdg8vOqtiaxgl8CnyIipIt0qxpEepiygtnwzEOl
	 ZKw8z6D75niXdt83DdDcKo2VIEyRj4WWBf9DVBWmpe+rTNnQ77Yx0N+760Qrey418LVBi
	 SHPKEYYy5+6zC01lhP89KXTA8kWqw//3+91tOtJ4jgMAPHv/4HbVBXRaterDEdAh+AV5E
	 akKD2871LZMgmmsePOGmLxs7D7Thtk6Ed1NAiLbJuJBAYkhwQsqkyRm2gvHnECw7K+m2r
	 2Y5UIU98p5kpY9F3waPelqAzCfUte+2m+KiuRZxfgbju8QJpU6ATTn8UOBXZRGP1gqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798068428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yQuQdUyDp5mNA1Y2tWqT66yJVcs9VavMU8g3aIFhBDI=;
	b=mBI7dTiSfnNd1A5LGFANZVYGjxJBed+kV3SdOMH55K1WzLONb1jewfBFEBbpFdyAvbGO
	 jwjXx66bZCKeHTcoV5G5FwaJdgfKMrXwmaGSVxuOtTINX+7p2DZEc76QLtt6fMbFX23dT
	 4v5CMojemt68DtmK5ZwK0xSM6Stm5dmbLkRYI6r1mDr+IgJd5R9mvw2kLMEhG928J8EKx
	 ckXlHtbq3fHKQVNuFHqhOcwTUsJNWVM0REI88SxX13b6BzlRD9km1dP32oFhKMZ/Nk3F2
	 wzjS2AlJ7JaB6QZJJEqqdJXsubdzxtwb2IMGaN2/E0WwbmVt9NBC2qHBOZfcAE+76AQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798068428;
	bh=yQuQdUyDp5mNA1Y2tWqT66yJVcs9VavMU8g3aIFhBDI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ltdqdax7Y6X0gPOtLCyoTpghwlN4jQVbBE9pGwENloCgzDwZkn4wkS0Idypm4GQro
	 vrJjur9POEX1ouH/dKQvGbKtURlbPXtpnBx3VP9f/L9OPiinLz10e6dCiTdDYKWp2T
	 Q9FFA/zJGKqBtZ72iwm6hZqKVKKqqfb3IoX0QxVj60IYSNe1cWSnc7EF1tFlj2+5AU
	 dfGp50+a28+GCVXbmXgDmrXpXXMMUfenihByXujR1SEoQMvGaPO9Tx9Dm1ai4j0p2W
	 3mg8uEVuKJ6YvRIm4BlWPGDvY7ksVwEMMAmEDv2R6QYGOoLarCOGqwudrHrNBs5jBo
	 vDi1VwcAK513w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A0F581094;
	Wed, 23 Dec 2026 23:27:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D547D2A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:27:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BB34840C09
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:27:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6-yIR6tg6i0a for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:27:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F23E040C04
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=W3BYEyQy
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F23E040C04
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:27:00 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-48ed0b68895so1488920fac.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798068420; x=1798673220;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yQuQdUyDp5mNA1Y2tWqT66yJVcs9VavMU8g3aIFhBDI=;
 b=W3BYEyQyctgnJyq6wWFwqplfrrWrK6fTgkTk7fOoXf3ICpIH3DKw3WPxj6b+fedBeV
 sNZafvFixsGSCdGv+h5SIhFlo4fRvPGlFTKC9VvGH/qHtR/SQqybhKo+JT6HT5B4n+Yg
 xmokxfhFEO1TUDly57kUQOTCJ93p9ow/71HNc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798068420; x=1798673220;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yQuQdUyDp5mNA1Y2tWqT66yJVcs9VavMU8g3aIFhBDI=;
 b=KCtojhu1okuibGBjcccQmqlFHD1njWJMjshSOhERQ0j00jIiM8D7hL6lR4Vfx7o7Hm
 HpXxkf8Ru5Iom201X1Toau8TvtezXjoXYRONoRsOiwJDJ7LBQrh00ti82GvipVEBksa6
 dPLN7P9cyfTgI6VV5LFeyOSL4m8bQInIIkhpypgDdS8+JLyluHGxSUJltfYPSFqmpBbP
 g4BjxMf2UueK7/zpzi2t0W2jv2uACpSMgHa3T/XRpjnn/im7trm4l/F9MEDD2bY3Jmnc
 /KNj9sCoqSRycLjHSIh24Qgg0xqxMCbDVZkpHTMx+TJ0zphhHdINP+2t0xYguyN2qyeS
 ZLRQ==
X-Gm-Message-State: AB4q+uG/cxW7VMmKZy7nOem5fH7YkwBu/j08szLeucMy9T34NQfBg7yp
 mNGxME7iSR9y+dR0OOd1C6Uy6PZgUCPQf/2B0wtEbfeRv6XqeyvLZRT/Y2ghOD3kbiE=
X-Gm-Gg: AZFdTZe+sSUBQcI3/hVIzIF/UkSe1jmQh2+K79EBzEfSkkHPSZjcQsM8A1MQMU2AOdO
 w87JvWc+gW1YYg3jeGmxBIMvGA2xEC+Jh1T6VnwxSlZkEEvGDkKDxMi1/7D6zPkj1duVxHhXZiy
 5goxRkpeoXYLK58sVxZfmM4f+WPQh6YqcTSN52BtbcfTrxlqgwZj6OIlbDCX/CwIqZ05FRBWC6g
 jsTHqNIb+4xYJZ5JEv04JssgiQFbK4sxfAv3u4Aix1Aj89aSzNOjAdeUZhp6QI5dHx8hj5ZvWDQ
 zoO6rJe5t95l4i/Ghzvb7AyKs0fgMa1mfbMeb4wJh3EvYV8bUxjrcNtAGoJL+X31LIuIRocSIlE
 jZ5x1xBXKk6GPKOSJKrvFlGkR/wpYYOHuNCrHJ7xIqRUdP8McFPnjPxhqb4KCgKkzRLWM1lmcAq
 Wg5kyr6uUaJnDh6kM+wrQfJKMoAKSvv8gVJ4uONsCCGSw4CeCnhOZ0/rspq6hBVhBLjux2fysCL
 VF6OwxdLmZ7/8gryZh46xc0boY76pyrMr99hsitsBiZKmSSb8E/LXVEu4lrlJhHX54PlwLaoYYN
 AMW1EI5O983NwaupS/C6tsWWj7mRZMxvZd35+epkgjtHDvzrSkjZb9Op0FpeMB4uJ3/tuWQIvCJ
 h/Dm7WTHel7XGehNeQuxjBRzVxOefWT7SboGl0nPdPRDHjlgfwgduIYTIzLlGINdCvxvmOoPmFr
 ZG+v7i/YA4FckqK+h8xMSu7uuLTq/W0p/5VqXtGFlfsgBoYpdxJQI=
X-Received: by 2002:a05:6808:130a:b0:4d6:92b3:c1b7 with SMTP id
 5614622812f47-589a3eaac96mr7868858b6e.58.1798068419768; 
 Wed, 23 Dec 2026 15:26:59 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512097ae65asm13724289fac.6.2026.12.23.15.26.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:26:59 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>
In-Reply-To: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-999b3cac40cc@gmail.com>
References: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-999b3cac40cc@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
Message-Id: <179806841870.1633274.4990338791437560054.b4-ty@konsulko.com>
Date: Wed, 23 Dec 2026 17:26:58 -0600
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

On Wed, 09 Dec 2026 13:46:25 -0700, James Hilliard wrote:

> Older Toshiba 2 Gbit SLC NAND chips return the same first five ID bytes
> as the TC58NVG1S3H, and are therefore identified as one. The 43 nm chip
> on the Seagate GoFlex Home, which returns 98 da 90 15 76 14 03 00, is
> then set up with a 128-byte OOB and an 8-bit ECC requirement instead of
> the 64-byte OOB and 1-bit requirement the Toshiba extended-ID decoder
> derives for it. Data written with the previous layout can then fail to
> read back.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
      commit: 5b6e22d0700e7f2ef28db9a2b6069398f2a1b012
-- 
Tom


