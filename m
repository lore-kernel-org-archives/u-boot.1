Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD7C606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 23:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yWLkwwJT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9yZSymo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 255FD605DB;
	Sat,  5 Dec 2026 23:24:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 249_Ctv-xNsF; Sat,  5 Dec 2026 23:24:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CB3B605E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796513061;
	b=GoJi0zzsgqz7IS1InC/BKemUDsscSB3yOPcpB3js95vtrHYqsGopR0GjnnCV4ikzds1q
	 Dde+hrF9IQ3egikEzv4yw3KdANMXjGgQTr++7xQWxx6COc+BPaG1r1FVu4Ddt23NrQElF
	 QVasdd2p7OZW0yJ/VfWaYEOMjeJr/dvFgPm0h3VidqsrA6TkcRSEWxBYzHPdI7xPPuo5E
	 BUZLL9bO5s0rXi2y1a77d750iq45NEUghcvTNOsRNaM3NJnFY294+Ud5/wX2+O6od3umr
	 qT8TpHvb/BuZ9H1x1fh7/fi2YKHswzou20lUINm8HUseJvLMUNz0inbWONgh3KXsqwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796513061;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ctL7FlSkaB/ByiQReT0acJ0T0lzIaNT0jZHpufuzT38=;
	b=TKwB1VJJuwFOx89cR2XYZmI7BfThWOdnD4h8QmmDMPEVEEmz8dbFDu0gNqs3RFNl2WIf
	 9Io6TlNkri65JzsWJrl+drygMJDo+SxlIVfl+3GyOWv/KJVcGyqmH0AsUFJiS3NVB/VRk
	 a4wdcjCME14hC+yWKutMqvBrNsm8MpBynJjT6CaXqy/lbVu16Nqy7OLnelvaFUfA0UNOT
	 +IyJEj43cz1U+vzgwL3PF6zlnl9EB3cgMICZ/1TQFUq35Em4hssW9iCR8GPO7tuIc3RAw
	 5iakB28E4D21ka9mp0HSCunMEjvA9Wc0rvF6Ap5EbsnIBGOP3DuO0var6p13sCgd7iQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9yZSymo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796513061;
	bh=ctL7FlSkaB/ByiQReT0acJ0T0lzIaNT0jZHpufuzT38=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yWLkwwJTsZLaGpLAZXeNYSaq3gUhbkXOCTaE623PbCiJZcIaKTv/jIPd9MQCybL2m
	 AbxY3QK5n60BwQCSTpuanALPp3LnXkf3kqnDD3sr7I61KtA3TCF1c7fSE4AoxkY1UQ
	 wmMDuqzbacOSrJcztuDUp9hcLKwzZNTbgNO91AndR1lzjVguRK2vRG8Nmkm5zYKgns
	 C0ZJ2qgJzh7uxV33X+WknNCjbUgjKdymr4+yU6ylnYnkmDKBMXnwClGl/d6a4iUHw9
	 9vH2ookK1OPyDhHp4BnoLpLZ+9q4CUsK3XLBwezJ945t5ruGpPNoxJsNp5pgDufOpe
	 GFVEG+wec7tDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CB3B605E5;
	Sat,  5 Dec 2026 23:24:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A971325
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 23:24:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 57BAC605E5
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 23:24:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6kuNGuxojepN for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 23:24:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 17FEF605DB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22c; helo=mail-lj1-x22c.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=L9yZSymo
Received: from mail-lj1-x22c.google.com (mail-lj1-x22c.google.com
 [IPv6:2a00:1450:4864:20::22c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 17FEF605DB
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 23:24:18 +0000 (UTC)
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-3ace304021eso22240171fa.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 15:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796513056; x=1797117856;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ctL7FlSkaB/ByiQReT0acJ0T0lzIaNT0jZHpufuzT38=;
 b=L9yZSymovgixXAJVSRUFTZtUhuBPUGlOtMw9zgRcd2x764cSWufm1IJ6oht4J8YXSs
 GVNIluua2HGp6Jsey+o42Vrp2m+jI+/gbNpx8TZKvQuwgXGkzGztIuh6anXMkchUhPY8
 wMCyYz6hAd2AmE8rYSndBg4qcBf9RYzVgu8mM6LASjr44F7TN2AdOpTXQgxYYkVaLn61
 hyU+MEj93iH2whTlyx70/jCcOnaLJFeFmtuCsC0HF3L8ZNwU8kCBuOopPE0XDoZ/oPBk
 9e8j+XdxPhp1ZC41714Ox+SPUVmFUNQsZRB78JOTw8xN8SKCtexZnYfjf2G7bMdf0K1g
 cXBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796513056; x=1797117856;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ctL7FlSkaB/ByiQReT0acJ0T0lzIaNT0jZHpufuzT38=;
 b=ZZs/G71tEBPgDhW88dnZ0OSs6iR+kVLHoqD5cGQwULbnsRcBiF5EIdBcy6eemwO3p+
 9P1Bkkmw7R5Iw5qP4vrgsQLAzx9kkH5g1lKFM6lTKPJKWKv6Pv+5QrXm8KCUhBZlAtYa
 Cx6j4TDc9z8fxUb3ZLyC2+uqyou1gbpccfpf101XMq6jQygBm2JTTGj11N9fMltDqag+
 R8SwnZQner5h8OhZshke9R93tDoB+PP7gs9Qhn22jWjv15ui8kz4Rgxg96IUZ5Zadv6c
 /38wDIr4ybsjQZnV769b1+oxqsbV7POqcG5g+kR37zhZp7pcOtEhK3Cf4T8pUY2poanf
 aBnw==
X-Forwarded-Encrypted: i=1;
 AL+hErFYdZ8RcTEl5eCesVMXdFiMoAOYWZKq1DmhWg8t4nGNmkM74FIhAtFsCY9ApV8kr3XBgu01c/M=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFC2fB55f0UDpkr5SqTBcp0C/BCOgHoZtp2TIhzDX5mB9bdAL+2
 WSdySqyMKjAyvz+nad4mtn1xVG3fCCQM5mdYVD6/KyPC2Kr1nBD6m6amVGPLuBcXozCY0IbVNWG
 uQYs4omKy9ZP6lKsCMbQcPkQjiz6zuHuyLaXm
X-Gm-Gg: AZFdTZdm+s3hOEI3IwU9rdSylUCm9KGVDZcCtQcPvlMKvMtKa5xs5jCEknLz4r5ZU0S
 xmzfiCVjvcIXtuhUC7I4OJuQqR4htxLP55PeBdolmZ6lWsp0Z1miqUqddS4z1GMtL3tVFyasQTz
 LN1UZ7F7rZt/O4BOiqt5Cl7HVYmRVOLGeCad49rK5CcGlfa12lfmaSyErBFi14KTAzD+gKr9678
 XWc875razhaacdJ+q5GwnLm4LJxleyAmm66Pn5b0oEVMRto/iKwwEFPohPxKlN/0rBqOZ2A0Jjc
 8aVNnJEAxptjpbmQTu+2bF24ZSNu6izABADAmcL2jh4GBrtxRhLEBlTNf4m2oOSr5i8TyPKdTwX
 LuAkEXWpzKN776Em3pFL//U/p2hdMRRTYFLWUf5RpZXJa8dFu20LsQE2sWYezyf13EYzFAJT1Qy
 v1CR0UfqUzPP5bm8uU9BAF5JCunn5jBr1USkYS3858Qnaz1Q6A
X-Received: by 2002:a05:6512:32cc:b0:5c1:57d2:c1bd with SMTP id
 2adb3069b0e04-5c386171035mr1598246e87.25.1796513055956; Sat, 05 Dec 2026
 15:24:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
In-Reply-To: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 20:24:04 -0300
X-Gm-Features: Aa3M54rB35tgQV8Ky_lQ5kzr0HSQBMhy8fbXLwCqQ00h3qZncHSRQo4o83Sml8k
Message-ID: <CAOMZO5D=-JFG8rpM9XXn1dnhoPdW9HVxtjrBv+e7wkQ7wM4xyw@mail.gmail.com>
Subject: Re: [PATCH v3 0/7] i.MX7D anatop regulator and GPCv2 PD support
To: Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Stefano Babic <sbabic@nabladev.com>, Marek Vasut <marex@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@ew.tq-group.com,
 u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nora,

On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Nora Schiffer
<nora.schiffer@ew.tq-group.com> wrote:
>
> These are the regulator and power domain parts of [1] to prepare for i.MX=
7D
> USB HSIC support, split off into a separate series so it can go through t=
he
> appropriate tree.
>
> The anatop and power domain drivers will be enabled in the TQMa7 defconfi=
gs
> in a follow-up series when the remaining USB HSIC support patches from [1=
]
> have been reworked.

Thanks for the series.

Since this series modifies the common power domain driver, I am
concerned about potential regressions on existing i.MX8M boards.

Could you please share which i.MX8M boards have been tested with this
series and what functionality has been exercised?

Thanks,

Fabio Estevam
