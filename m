Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687D2606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 22:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fkPtfLzb;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XfiTpplZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BABF60ADA;
	Tue,  8 Dec 2026 22:26:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rij7G-MTC3qF; Tue,  8 Dec 2026 22:26:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0E23560A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768778;
	b=XUorZvwk7vzF5pKlPT3l86qxAqZxi/CKtcJA3V2lWGCzFLUNWmjkSq8AbSDl5h9m7dgw
	 uQyT2o7PBX55wgWnYATf2v+Wmvatm1DT266aXfCre7wQR74t529f12qpviS21NpzOy20V
	 TeTpw5m49nkqt7Rlr8BTXBiDe/2dYlniCeI59ufXJBEfMAkQsXt6z6EBZ9AiAc9K0O7MZ
	 14h0ZNleeKADfZbKOqhm8lJYy9BsP4o15Bwahm+L67iONmnkCwSX2RYThzUnI0mDYeo17
	 UBxUuTOESZSSouRfqJGG3jLphHdu/AxSt2CCK3fl3Hh4UQtoqeaxyOKc9VOEw2pDypg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=u9LE9YM9YSGK0yB11Uvd2bTLEfFGpSP30joF6blLMe0=;
	b=BFe8jmwbHVBSyBxyAdA3exIy/ktt3wsNgK/22zFMP6WQGlL5gKmOE+Ec11RNcHRIpfdo
	 MCpxGYtLPEQTuCCsDZqlU2Nv+575o7oU5OHkLwz/Jn7oEB4PDvcFKiuVw7dkGMnR8ryJW
	 zAtSxIUHPMhZbHArML0wne6/eIYwwvaeWeBnAmtDUIaUBceouNo2UackSEAeYvSjo0EcM
	 /agWvLaZmbulyfQwCE23zIl8jQPpBGsI2+LXKH+9U1aAFG2nBvbCbkMWSkEs1uE1xoPMh
	 /PfIkGakEGapnOBCuAmZCUYYTDd/jHYatleaVg+4y8DTfQ5x6G1hucuVCF5wymuPKIQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796768778;
	bh=u9LE9YM9YSGK0yB11Uvd2bTLEfFGpSP30joF6blLMe0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fkPtfLzbRTRgnE05eUx9PCUuUqvZ/lzm/ZznR8PCnTB9Bwy4t1x8gB0KzyksD+Mhj
	 iXuyY42tYuS0jMEnvDgnRtOaw7YL10Q7YofZNnE3KJV5Y0FJb1LJvPi6HAxj7+DuEl
	 KYhQYW/LOLwCGO6RNDje3zm5kUGh3q7qUKD765bxFpXsRur+x90cyMwNTHzocD2Yql
	 wtlS4SDnXz1jClpzKLaOv6fB7c30a47lJIJ1qIpjob6CtywC4qe4yOZ0LFpWl6I41V
	 rGI5okCExpaq4eui86+QfCphGGBnt8HdYCHS2OqRnAZ6xLQdMiEeyCop70Df1LApEN
	 NwQorBLRI/rRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E23560A8D;
	Tue,  8 Dec 2026 22:26:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A31132FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 88BF9400F2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z-KQLL4vd7ts for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:26:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 64FBF4005E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=XfiTpplZ
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 64FBF4005E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:14 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-8633b750a12so182713a34.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 14:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796768774; x=1797373574;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=u9LE9YM9YSGK0yB11Uvd2bTLEfFGpSP30joF6blLMe0=;
 b=XfiTpplZ1toMW0iATgUOvXdZak1wE8E8y8O3cDnjEPt4bhgqR0ZVYWAB2P1K8CJEoq
 hp6ay3h7zcdJvOwBvcUQtA0rzRUq0usHdAfuATGKRqMgS54heIHnBs8xc7ITfphTTrBG
 9f+vKTLoh2BLSjyH0M+/O8SvYJ4bUMC1mMLZfzCUgLVm/h49rixzR/PFZ7cY8FpZRDTz
 gix1JexIQ8DvUhn4OTNTfd6wQoofsH9QBThz+r2t0n+HR7Lh6b7wdVKtLfCH9Hy1SSr8
 ED4qLS2fxE1mUciesMR/mfoz7BE2p+EEQSMMc0wPNX+WvRNIgIoJilMrlbnP4Nu4XUnU
 GpXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796768774; x=1797373574;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u9LE9YM9YSGK0yB11Uvd2bTLEfFGpSP30joF6blLMe0=;
 b=mqlXpEISlDuoy5WllfAaLQV6NTYHXMvBwrcXUTqzyjmXEi1lQ2uDfDXWO/P5oCzwK0
 S0m2+85J7GK2vjdnPnZOJgY2VlmCUrGUADnOvVBhojqMCNkw5IWU/okgI3Ziv7EWVcXX
 vzK1Wa3HaFlzGUVGhFxzYXkM+jKfI+ziAWL+kUwkdkP1tda1XgheJJCJ0mxtgoJuo+uR
 NtL6v0apFLqDblTj65opbYC/WcLxQmE1WEe8sK8XO7O3QDHD2FgOzmzYiT8OrnxixnYY
 Gic4S0XxB0MOdrNbvJiIUdsK97z/MXAeIkjYwQbpHjo+Ex6Yf/7cnHX26zr/r8QmN1yJ
 qKFg==
X-Forwarded-Encrypted: i=1;
 AL+hErE96TLgXxQV7zJ2Aub2G3lj68Ww9BAhxp9HlCVPiqv3ZI0RPwKzJer7rQi3y9oEo1patcXVJ7E=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8x6ltXUKpNioqNgU5KOwrTNlVlDr7EdEecn2jiIsL+Tz7TKaNw
 mQEc+q4rT1uYUoY+xgjIZiDM9NZQzy743fGc1ps7HEeRR+3TkUpiHUXUqYyP7EOfA6Vjbwb8riB
 OYJyb
X-Gm-Gg: AZFdTZe/e1iTqVTAmgwmjQmX8LOpLNTF74U0Wa2JSdfgx/6FVzBugsrxgjDU48d8LAR
 pza+SYSiF58S3OpCFsn3JbCrIPMGmegq9JoxwL4+0vdqQebXZ6bxpJRGocmIUG/oMMg/0JI21cU
 GZ6bNR5m0MrlnZX8glbjzwpS0nrWFPVPv3i4JHkW1QS8upssti0IUG5gpKlEulv3KCf42hXGMgO
 VEcH/kNx5UT9hk8zjvjqDzW661UJ18oZ/BxTmF7y5friHSug8NZi4QwiDcles+Ud7VR/RLchSUn
 q7rWH4RxrNhv2BRf5FMo2/dpG7CXF/D8Ax53w4+Ftv9igL8RmEdEGpGYN/aGKmBUff6SWJFnV7z
 KSygIZOGZATy1ZpGbzktFW463+kvcyq8MPbLWNppHiGiKlIiRJpE8oZx4TiM31qCHQZx5gZrMdx
 UTSLVvXbrsUsezVRAW7BOEunzrVZczuElhSPhYflcHol2zCNr1g+OKSZu7Fe6LZGp6rababjXqG
 JSmkANQwJ2jZiMGGMb0puSk5eZHj8o5x0ETxYnk8Ahq2mTjdL8PUaanejmgZ3rKX/ybvULbZpHc
 OSmUsGC74C3F7SaMlL45GAHyg83FBzloJsIRgE9sklEuTVJit0jOitg=
X-Received: by 2002:a05:6830:6410:b0:862:ef64:cbe with SMTP id
 46e09a7af769-8643c539b76mr559132a34.31.1796768773742; 
 Tue, 08 Dec 2026 14:26:13 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d952067sm381117a34.13.2026.12.08.14.26.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:26:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/5] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-openssl-no-engine-v2-2-b93d0d3f1986@cherry.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
 <20261204-openssl-no-engine-v2-2-b93d0d3f1986@cherry.de>
Date: Tue, 08 Dec 2026 16:25:50 -0600
Message-Id: <179676875089.2112139.13837870491482939281.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=917; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=C4nUQUMO2x+D7xpqZCY8lz1jDpMZXcyi6Xk5nalTYz4=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGIPx0IOkNm4yTnJxLRFw8fjfhtDDqi36nIxum
 HjY7JRvKDGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiD8RYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AcRoH/RPACxGppH7NINWltCtnqFhOIBoS4ZRABVcnG0a
 F3YmsqOkR2yBn88GkaoaKug7SoBJr+GzZx6YP5HQyyG7IVK2IPS3W0bwypy452R2AKAL6kdLDYi
 HtOKFj/Jr0it30kcnru3Syok3dHEKaauHNGPiQq6KX/4Joucisc5tiHzrrqaSi0R51IWB8GNwp3
 JzmPHUVIvayrHNCEo3szTJ++ldFd12xDP5hifeGK7aMiqco61wiW0Sm9gFSZw3+C+kcvP1V0YZe
 3o3dU77cPIcAp+x7MtTXWu3dRwn+PEXt99V4ov4+TP3lrzumgGYpZWjScIleU2RA0tvmu9miWYy
 bvnk=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> OpenSSL 4.x has dropped support for OpenSSL engines in favour of
> providers.
> 

...

>  include/u-boot/openssl-engine.h | 12 ++++++++++++
>  lib/rsa/rsa-sign.c              | 21 ++++++++++++++++++++-
>  2 files changed, 32 insertions(+), 1 deletion(-)
>
> diff --git a/include/u-boot/openssl-engine.h b/include/u-boot/openssl-engine.h
> new file mode 100644
> index 00000000000..ea9a5171d98
> --- /dev/null
> +++ b/include/u-boot/openssl-engine.h
> @@ -0,0 +1,12 @@
> +/* SPDX-License-Identifier: GPL-2.0+ */
> +#ifndef __U_BOOT_OPENSSL_ENGINE_H__
> +#define __U_BOOT_OPENSSL_ENGINE_H__
> +
> +#include <openssl/opensslconf.h>
> +
> +#if OPENSSL_VERSION_NUMBER < 0x40000000L && \
> +	!defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)

Is OPENSSL_NO_ENGINE not enough on it's own? OPENSSL_NO_DEPRECATED_3_0 seems
redundant.

-- 
David Lechner <dlechner@baylibre.com>
