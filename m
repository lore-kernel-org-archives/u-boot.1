Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C36D606A327
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p8LM3Ou8;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=LL2S0yzL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3742360802;
	Wed, 16 Dec 2026 16:00:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rRVGbESg6vGz; Wed, 16 Dec 2026 16:00:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90A3460AB3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436819;
	b=dHzbXL3Oy35dkhCu60OsMrgr2kmeZreJtogzSzUZB3qZrcZBRd3H11qC6Ym2HvrmiHps
	 obJ5gyIwgS/Coap+Y++XJ4HYoMw+mYnldVoW/sTBPzn4NUE2OL4HlglWrpI4K+C79PFwe
	 02wwgxY+i27KFXdRkBkpbe2N8vPwn2t46EnqCwts+uzlNgAk4G7eYa3W+bt2kBW/K1gC/
	 fVWBIrtzg4+FMhRaNpMWOGgGpc3/GVB8r3iEQihbx2anewvCxs4pDpPs5PQ22DCLjJR9V
	 ZBpgSwCbzcG7ejIBiSIZ7NKWzlX+72vcVMG4yYnLqURCeXZD4LeOosQfFNesT17TJLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436819;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YS/Tt2NnjmNsToeqKo8NIFWRtfa6C5ZrkhoMvaftgts=;
	b=tJSJECne8rkzq8X51CaraDHXm3Jff49Q5NrZQg/xe88ld6yjqs7qn5G6JrcdXghWkzgt
	 1Nfkr35nstIgzD5DufnAkan9c/ou7GyZLJ5ZsLOixmX74iegHEhrLEI4ir7Ft+lkJX2YM
	 eKs9A1jBVX0hD9JPfyg4YIg+UiWL8DMo0cGXL8SDLN10G45JTcjR/FTMCyPWvsRdKhyp6
	 rQYjPQQIMRhFLf4aKHEO4VnYBhx5DHYUFfBgyxx6VbBxvWMLSrii2MYYgwoQTJNRx6Ri4
	 3mwO7Z8uH84yWBICCacmd/9GIgj5tnl5qACs3J77CS5S+HRpvwJVfOq8chKj98T/usg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436819;
	bh=YS/Tt2NnjmNsToeqKo8NIFWRtfa6C5ZrkhoMvaftgts=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p8LM3Ou8X1jUQ/32F5ojTgn3mspS++1Qf+yTCNP3MGwDctZoxQzTiFPQWTfeoFjGR
	 6coxRDxhy34Fd9+a/FasyaZ8TfV1Ev+UcdUVEY73LLP+f4YAj8T3ikr2Xzw/ocIyhn
	 XpN62Z59s3nYp80SlYqvCo53aVB0KZh230W+/10ejMfxgk2yGNKSO8wKMNkwlal63E
	 ZthZUf9bCwRv6iQZSCn/EDd3xQnHBb3VwbhhTr+OUOZRgLAF/TSh2WXkQAk6M9DwEW
	 rjP6IYlceDTRSFVaZmI+kxH93K77G6t0+V5TxLxkX7E+hM/yOPyq5R/BVvD9euMBZA
	 tpNLoUCaaIKrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 90A3460AB3;
	Wed, 16 Dec 2026 16:00:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 61DEB1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5B41E820E9
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3n1-1Fv6q_dG for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:00:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B8195820E4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=LL2S0yzL
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B8195820E4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:16 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-50b4d20c635so137654fac.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797436815; x=1798041615;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YS/Tt2NnjmNsToeqKo8NIFWRtfa6C5ZrkhoMvaftgts=;
 b=LL2S0yzLmOtG+95X9Zbxu7W8xkecupkilcc09JM7Ry3+eaVrABQo//MOI8Zx9W80/w
 NSzebcqFQYNTTuuXj7S4BwDcCgQjo0VyN+ZCsDP8KgWwLAuCMTsPg5RIvducWf+dP70e
 ZkGotNNwC/mC8oKXT+yd+su++Gc/wQSZkFzbY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436815; x=1798041615;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YS/Tt2NnjmNsToeqKo8NIFWRtfa6C5ZrkhoMvaftgts=;
 b=ckjfY2WSYqR2jastd7GFl9RDGZ51nHGJCCFTq9L5D09TmhmN+smbcoesMV4IbsqLWz
 +tS8PrPQ/p4FolJ78IEGoLGkttTM0rWxU18RPY5pb/8iVfMIYrol5Amc0pP3/WHvdAe3
 bZreWI20TKzpZ3Bgz74GYPrCTOk8JEvngUdggXxwgDaYFL3Tna6wwI+uydgbd8r9199p
 lZPw8TDczrP8nMqXKx8iOookjIycGExq9KiXzmQr5uL+rzIovPXVUSxCf5pqojkOso2r
 1xwrp5nQRBdbd3KnqQIQ1xAy2LazI9Nf0dwP++4H2xwb0cwlL3zhDJoz0Po7dUnlARNB
 vhJw==
X-Forwarded-Encrypted: i=1;
 AL+hErGLPLEW1oMLWWCWxBqDd5Jhaev5lXgws11F5dQ1pTNBSP1DIKVYvZlJpGk5PR0f3xEY+yjzWgo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE3zl2cCjmyx4LFNaZnSXEmzDJ/0/4J/rv6ia5H/wxe8psmV05z
 0uNFmsO/g/C4CIN3Kaz/X8c8Y+Rn8PWtwbGdkDU7V7X0/rq3jsyibguVgvuSvq/1XYA=
X-Gm-Gg: AZFdTZdKxURS6qlh4u2Nu8bY3mZSO94cNPcN8r54OhcnT3jM0oKm7fSDZpcYdbDI0/H
 kwO8IZjCi1FxaVsMR+5+ipvJmrO4R3doedbIL92i1cYmQxxNUi8YbSugM49lSbHfaqoCEE21N1X
 GFPqehLqURt5V0PcsXmvKa9QJMOv2kTMjIg/HIWlJ3oaXJa1qvaa16vZoFZy/hGDfgjJApRXSYE
 qDtrWd5JsgnH+xqEc1MeVg4OJYev2BNov/R99FrXuEOGS2RVx58xwtUCPn6B8xRgLucrIYDFb96
 ZI4SIF4BwPBCrk+wTq5HKZ+Z2ezhivgGlFFeECy7cb2fMNWx11E8uw8/yIc5gzmIqOiaDv6MigY
 JSXXIzrNwdqZcAZ4MnJE5BQaymyVC4Iyl7kdpFHh6N+/mj0ej4+WXgZvONJ6T1rvUpecOPmqYen
 zEpLymU5jLg5k4UBQ7LN7EGfehGlRwM6pDqhrELhzb3rqPa0F+gblGKaHx8m2s10l5FYhJF4zUt
 bEG1R2GciZunWm3/Mz/glM/OnWvrMi1tkooEMWgm2pZXEH7UPiZAD0Cq6YH6VXQWaGuYIoaz2gR
 rfG8f4tumH/NH+ClAhCCk1F8CrqMqA+I16g7WYKItZ0zE6ksLYjB6KUo7tFUU3EZv+iXGfc8OxY
 JbUqlQWFkVRcJY9n/fcpZCDhhP8T8OdWdn/QMP4P5vCvXWygcgCuT8vi0eh+ZeotMagHCqe+PG2
 dQ19jzjCEy8VV9k172la4DpI8B41YX9BmMeySCc32pK2+bPsxdq9I=
X-Received: by 2002:a05:6870:1148:b0:50a:3032:cd70 with SMTP id
 586e51a60fabf-50a3033c325mr975875fac.17.1797436815321; 
 Wed, 16 Dec 2026 08:00:15 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc013686sm5122133fac.11.2026.12.16.08.00.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:00:15 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org, Steffen Dirkwinkel <lists@steffen.cc>
Cc: Vignesh R <vigneshr@ti.com>, Alexander Koch <akoch@initse.com>, 
 Marek Vasut <marex@nabladev.com>, 
 Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>, 
 Yuho Choi <oss.patchbox@gmail.com>, David Lechner <dlechner@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, Jagan Teki <jagan@openedev.com>
In-Reply-To: <20261208-std-upstream-spi-nor-wdt-v2-1-bc6c57a9e475@beckhoff.com>
References: <20261208-std-upstream-spi-nor-wdt-v2-1-bc6c57a9e475@beckhoff.com>
Subject: Re: [PATCH v2] mtd: spi-nor: service the watchdog while waiting
 for the flash
Message-Id: <179743681430.849810.18380929112564697409.b4-ty@konsulko.com>
Date: Wed, 16 Dec 2026 10:00:14 -0600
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

On Tue, 08 Dec 2026 10:10:04 +0100, Steffen Dirkwinkel wrote:

> spi_nor_wait_till_ready_with_timeout() polls the status register until
> the flash is ready, without calling schedule(). A chip erase is a single
> flash operation, which can take longer than the watchdog timeout. The
> board then resets in the middle of the erase.
> 
> The MediaTek watchdog cannot be set to more than 16 s. Erasing a fully
> programmed 8 MiB GD25LQ64C on an MT8370 board with "sf erase 0 0x800000":
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] mtd: spi-nor: service the watchdog while waiting for the flash
      commit: 846e892dfa6bc168c270cc8f12ea21f71b7ec72f
-- 
Tom


