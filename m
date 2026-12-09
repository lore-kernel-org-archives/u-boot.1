Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1972606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mUeDo4H3;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=fIvYZgj1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 53ED140C42;
	Wed,  9 Dec 2026 20:52:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YS8b1ZIi4Xt6; Wed,  9 Dec 2026 20:52:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7C19240C35
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796849551;
	b=JqKehJBUds/PEb9x9rtAS7YDP4zV7ayR/C0NM3OaIaGx0nI+p4NXJiS5jGUh7Mi1xlM0
	 BsBoeaWdLkN7uesk031mmo4Xo76nTwG2hzMi0Fs/zMzWCfFgsGlKt7x/npzLE2185YRH7
	 iclhubZaVacycWhXD6f+sqFdoKRPxYDPieMoCitvQOvKoXEyByALb2+I5vAk/XDJ9T+dR
	 3U42uL6Bwl/OP4rcA7y8axHtNgj8QadxBxnK/bbgTkOtBhX4KtAC0O6YYpqey77OULHFM
	 S16I2YhIGEXC6r2qE7Ry3z+KZe6TDZKKmvd+gif/4coguh4/5iondTknVnMWOsjlw3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796849551;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=v6lUKlsHdnsVFJoKCHZeXNcmDp48xMqrmWRl2fajR1I=;
	b=mKzHvrY8k3x43cNAZptnmROjndmYheXBi06Yo4Zv7Nofdh62wudMRdr5/Y4M77B+aWaT
	 VpnM1rTlBgDQq4bSbF14rs72Rk7BW/amGNvE7LB7EwZFclN+ZMbi/sn0HeGAqfl8dJyCn
	 7+LR+0RQ5mklL/2LphkVfTsMF8h8Km5Ix+E9XT7DghQcqJ1fQKVyAyfipZcUQ+CgKBcps
	 Vr/lTESGijR6ZBvQgK/lTPhY3BYA9R7CeCkMpJuY19+E8uu2HqCOyBHqcvNEnQWZ7D/y/
	 oDlj64dEGl3oCm3GBqG2roKujK1muI197Y898KZxBNJUb7vVwE79ISRyfiNWLjTWF6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796849551;
	bh=v6lUKlsHdnsVFJoKCHZeXNcmDp48xMqrmWRl2fajR1I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mUeDo4H3d+79X71AB8j8706CLsz/m4qbRmqdlqCfvnRe32HuYEfRM26IYOaRODmkg
	 LrIHRJo1erKKN7RJOCn+umLSXdIjTql7pbIu16tvTVfp3mUMlp9X7jSw4H3DAFE/eH
	 RdeRkttzV497/2Qo+pbr/Ub3l1QOYuXJ4kjnH5jijerSPihFia9GPwdolkAPvcKfew
	 vUrdb66sKwFONYMzyXySjcJX2//+yLWlRikyamIINdNNiQz/Wu/QXMN97Z8yxy6XLu
	 lZVXUhSJOAtwrJyR7KeJ2LF7xkmAESPYuHA7W5HL3R3OWBYcRNbeW24ZBoEgoeJmau
	 hKrn2jyieU0dA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C19240C35;
	Wed,  9 Dec 2026 20:52:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BDC02FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5CC7781ED3
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sd_gYOg1yJWV for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:52:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 82D6581E4D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::9"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::9;
 helo=mail-oo2-x09.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=fIvYZgj1
Received: from mail-oo2-x09.google.com (mail-oo2-x09.google.com
 [IPv6:2607:f8b0:4864:31::9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 82D6581E4D
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:28 +0000 (UTC)
Received: by mail-oo2-x09.google.com with SMTP id
 46e09a7af769-8644561c828so180333a34.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796849547; x=1797454347;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v6lUKlsHdnsVFJoKCHZeXNcmDp48xMqrmWRl2fajR1I=;
 b=fIvYZgj11ZcGSwIkEd4/BXhp72KDevrNeJDf1oOwp4BqWH9tDsCxl2Cnz8xcLqNUw+
 UTNgNBS6663fVcbKfHC2OkDbtMUKd9MGv0gtgpghvtmDfA3Xk6F2rjrdSq3mazcMBjoe
 9EhrhQPDnYXMVarHV5CH7Hr1rTUOat9lZ1Xq8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849547; x=1797454347;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v6lUKlsHdnsVFJoKCHZeXNcmDp48xMqrmWRl2fajR1I=;
 b=ehrNOy3bupM6KrX4MYB+ZTv8wWeiPhja9A3TLfYd7JycnsfVrqXUHnXhqeThbuCLEF
 iduSCcwDcJIw7MNc/m2SPykuR3ZoEEzeCFF1o6Gox6wT9KUhuaP/AH+g03zadsmJNCgJ
 1tgocE5bVvsn42EQ6ViJiDrukD9EfUJqIWHGZjPSm6XBss/Ic7VsKFCCv7A9zmxsMCAw
 sRObBwma85v7Q6ir9NmVkLuJbJ4h0/8oreAeAgI86N4GetcMPJT/lnv0AmADaSxd3xQR
 Pk2iTKEog1yiYhMYQIxnJr7L3UElbYN4KL2lkBuO9OfcgtprLkw/5yIgsSZJJDJagOBK
 Stlw==
X-Gm-Message-State: APuU4Z9PMQkEt773cfTbgTbpyA/PBpOMAVG/zhfFU1MVBGmD0MAEWb6j
 9z2dc+CViwtkMVM7m4OqrMFwYgi0wf/KKTgSiLwlowYJKKOr9qhDjGagOyfSBPZek2Y=
X-Gm-Gg: AZFdTZcxxk8tAecMt4fRmIxr5c3NC+hQ6Ifk8p06EAYB78Ig9vs4BOQQ7GvAzvsqpOo
 AAbl8U+9TczTzARkFVnaeuu3OFiuW4ZClkREClyoAY8UkGc6S76anATj8B8phTXV/86CluCmgl2
 qHw7TbEJZxU8w63haH1qXda2F2FxkY2RacrtTJX1GSgKeSfOUMSnfOPb6YBjZz6hHmTZ6TRcs5M
 O9RfcecSwLnDem6dRep6Y35aT3kNnmx/2+7Ogto96zy1EwBk/bCLumE/Do0gME6HrQhrrU6JSka
 q2iPUn9FRgj3z1D1jloK4NcfK9kLcXgYtt2ZStTQ6D+YmnDMCajC380TYte4gBhvujW5HNGT2n4
 5mt2wAEsZ+X1d371XCJ69RlIG/LBLpSjeWdKwm7pfWlqgct1Z/YRj5BVQovwe4fmw2dXPweyHwZ
 o6zGFZrYJjz+xZPvQFAmybyR50BTXQ1aEeDg655MDJ/H9lRmlbISIhLVOee+FHF84XWKR9PDf8/
 hrHx00wqUsVmi5IQyREuvpWkk8ooCH3Lvo14+6dJU+AU+6vSF/4XjOrx2z+V6z12qkgm9K2wdTu
 8fe3wiflTS7vCT2EvprXkTEbPvLHsX+T20HrD7dVcCFf4NN/oVcaak3yIRqtWh3pZuUgWeDWMJi
 BsCFMt4M1QAS/g47dJbXaM9ib+uirfAcmKceN9WroXOCySAh6lDIDs7beXBPU5ptJj3DG9LU6K8
 gIGHUWAGwDpmxn/+nHN80cBxzEcWHzOw==
X-Received: by 2002:a05:6830:2685:b0:814:8259:781e with SMTP id
 46e09a7af769-8643c0486a8mr3266645a34.1.1796849547339; 
 Wed, 09 Dec 2026 12:52:27 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d997c2dsm3045634a34.24.2026.12.09.12.52.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:52:27 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, GSS_MTK_Uboot_upstream@mediatek.com, 
 Julien Stephan <jstephan@baylibre.com>, Carlo Caione <ccaione@baylibre.com>
In-Reply-To: <20261207232408.1087737-1-dlechner@baylibre.com>
References: <20261207232408.1087737-1-dlechner@baylibre.com>
Subject: Re: [GIT PULL] Please pull mediatek-for-next-2026-12-07 into next
Message-Id: <179684954667.2707913.17621779263141374923.b4-ty@konsulko.com>
Date: Wed, 09 Dec 2026 14:52:26 -0600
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

On Mon, 7 Dec 2026 17:23:31 -0600, David Lechner wrote:

> The following changes since commit e82ab63cb18f9abefde245ac9757e112749dcabf:
> 
>   Merge patch series "arm: dts: am43xx: Switch to OF_UPSTREAM" (2026-12-04 14:51:52 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek.git tags/mediatek-for-next-2026-12-07
> 
> [...]

Merged into u-boot/next-for-ty, thanks!

-- 
Tom


