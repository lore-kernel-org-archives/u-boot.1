Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FBB606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VDkNczxM;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lOLWt5K9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0B6260AF1;
	Tue,  8 Dec 2026 20:19:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZuTPAu0GRgW; Tue,  8 Dec 2026 20:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7CA360AFE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761160;
	b=X0xD+pEBH1a+kzbjZr2C9nmUHhRaWz1WIGtR1LdCzO7Qa9agkHXMmGHt5L4cIIkZdsmA
	 d53H7UXVoixROTNpV5dBUCbvts3hIPQcXutFYAEFULKoEcVIo3AmAvgbw4AJ4Axib5X9c
	 7spRLi1WGBXwiN+Q6tdKw7pHy0Kz8oyL+7jNxYKIWQ1LV87G5JtCKnI9q0m8DhPP7Gh6+
	 SNxwiqCBXDAifQ4lAdU9oEtTfbeWT+l8fwyaFSN7Tx/Iag0qIo0/nAeXkf5hg4sm0cDW/
	 egWzuqIKpHYxSB1PU4VPn27ykLnebJZ6mKEJrQv9pDmmML/XB/PSKELZYtVPg/QMGyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Kp5uqQy0S0i6xiU506DRbCCxcWj4MF9Rp0M7do8kudE=;
	b=ARqXj+/ZWftxzBeUKJNQf/lvyJfeFhpVTI+bpuPxo0LJ02YDw5UkRXBiSAkxCac6PQzB
	 Lu7r4aUon7gSDwoYBSBZSFnZkjC7wgTJpmdnCTO84g/rXQIuwM0bNeBS2WmnZicIFWiMF
	 4ttWuUYiVY/Mzrenb4Vbce42Rl97Cp5iq4Glyco0ynU84hn3UfI60QJ1Bs8C4gG/2k/GD
	 qncNHAW5L5g99Op76ArAhRbkadlQgRrjRZwtvg2QmyQzJz3fMvCDrm3sf99GyHuW93eHd
	 IrS2B/3FTTTQS51SRXBLqyTxO/2kWI6BTPs+dAvPUtjjFz7KqnVQKkEr+vVXr+tkEyA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lOLWt5K9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761159;
	bh=Kp5uqQy0S0i6xiU506DRbCCxcWj4MF9Rp0M7do8kudE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VDkNczxM4V9OyF7BzVycGIpBBllYuWJOMXGQK9QyBLZHAjRKQXuEZTW/cka+/5zIt
	 bU3rb2AjDFPknLRachSIzhMCymTGn/XqcQLH8Bp0D5tf9fcUh1o+WXp7U2vP/5wP2U
	 KjYJy8hO4t4rvspWet5jYZWUNuSjA7jamMNqz/34h2VznTlLLzCTqql+Nd7SyombM/
	 KnG6UtY93Y1JxUcFpdzCYAny6bQOLEDx3XU2+DDHEhvJVArSo4HULFTsc3YlArYr/d
	 7143zmzFHH36/dB9O38PRKq1NIU7n+aCB8dSY6C5BB9DoHj1X6cDIyHudBhp1ADqCh
	 7OfHMjo4rkoWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A7CA360AFE;
	Tue,  8 Dec 2026 20:19:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DE9F1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E7D986088B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TACacUOeHGL0 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ECCFD606EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=lOLWt5K9
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ECCFD606EA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:09 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso1146975e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761148; x=1797365948;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Kp5uqQy0S0i6xiU506DRbCCxcWj4MF9Rp0M7do8kudE=;
 b=lOLWt5K9tpY2YHqRiBjGtCLQ7r4NDF3Ihv6ZGrClSp0AuEg2aNcGoN8wRoC3G0oyrU
 Hs08nv8gR7ILderAGFI+HLTfKLEjadwgrRK+i9XMhzx6DHdzViSFJEhwdyxttHS3PH5K
 TzNjyG/XHwcTIvK96ckUt161MNkRvAuJ+0z8/z1vataObTduA6STXLaU4CTrXOQNmeTO
 jHc7UpZiFJLpXehPbv4qKiU7ghj2WP6OWpuHQM8kUG0pbz/Ow7Keyq8GKjK2rRMY1NAK
 SLZCcifx4NDvlV9Q2vNsPJy5SfEOI/lqAk2SHPyzV0jxAQCXaHFLYCW/hQ3NBOUjUWqQ
 T6sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761148; x=1797365948;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Kp5uqQy0S0i6xiU506DRbCCxcWj4MF9Rp0M7do8kudE=;
 b=CR5Dnlf7smJ/z6Tuj6JTt6KOrhya58q9zNjsbGFKFS/d63AwqcTCouciWUblm3DWEQ
 10x2MGsZlstQEWDA/CW7UJRweqD19QjKSZwSklTHychDxUCekKFa9rIeQskUSUKo/71n
 ptWQ0h7edhGp0UAGCjQGoCOSc3Ag2+DHZme7zKuAQlIg4t9ZH2n5Ch0dvC2/jeCzwtTK
 8Qi/lxceCxnXo+gcXnk8amDioY43xffUyksfqWH1Mv7oo6Txj7Ch11zo438KLgO3qng1
 pwDzguTS1IoJ4m+kxRuct/qmfIm3sVT0rMa9VAD36nHu/medZ/O3EtcG4eftGySZ1zuZ
 OX7w==
X-Gm-Message-State: APuU4Z9gam+Vtdb+ID7+QGYmpVCzdGT9c2Ze2x9qBh/hh/gI5pwjbfKC
 aGf5Yru/J8vV+7j/S1ovf71yveB1zW0MWK8UTIe8lVx9yDHk1UdHea7fYhwUMZptYcQ=
X-Gm-Gg: AZFdTZet59rh1rycEy1Ue2ANbR1sU/Z7bCulptSiTJAIYiOIbj9THUqh/Q/LcIjlj/G
 NzJRPRDULiy83dOzt7fPJllgn0N50/lDSRVy55XRSGrlBO/7J/IT9205Rtp42RxRu8X75ORPAWV
 kJ6NGDTHc+us2L+KiuhnPu93uACxXhcEK7rb29+5eu2rf9gOzOioig4XhyUxJMK4xbBhXW/jOR0
 QpWznMlhkvg0FpCAu+rukaRapNr6S4fHDLrNOz0WT659EG3s51Q80UWs9XqRxT59CJ1S8uINvlz
 wqsiNE4I6uJtGKoRN6o7CTiAtiyxydjLH7z1NczGYS2OjLuB+xxeAaNBYNPdX8l1bqL0eLh29jQ
 0cq2shgZRcpUUP4mFAjOT9FxP5hI5n+L1ITvvXPBfCfJJ8nw2ByR4cpAtUxWLkJlAlHwIYyekhl
 F/AY1ln7t0bSs8yOQEJI+sr0VcI9E5twZKG9o3CByUh4nTuM2bJMfx/x12Z5cREUr7neEUnuDIN
 s/QCVzEUapwTyrCXoRSno2DlALtF1RwdNICXUFYDXcQ1wBEKAOGR7LcOPEkPkegYvO160RbZdAI
 XzJngirwrviH4M5VwKw5bTOjz/EvxnR/XrYYJGewo8Xh3lGdyJg=
X-Received: by 2002:a05:600c:37c9:b0:4a3:5a7b:6002 with SMTP id
 5b1f17b1804b1-4bc0ed447eamr8240975e9.28.1796761147841; 
 Tue, 08 Dec 2026 12:19:07 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 07/13] mmc: spacemit_sdhci: Improve voltage
 switching diagnostics
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, u-boot-spacemit@groups.io, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-8-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-8-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114179.720960.16990672999439076774.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=1317;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=NxC5V4EscBIf/JRKudt+7uWBQjuskLcgb1j98z8sPMI=;
 b=VXUzuU2mofYJX1oeDZrv6x89wVSv3M3yLQUO29Y2d4+GnfbWgvEP6cgrMxAjlCy6ND7r2Ngg9
 UQDuDHOjZL5D0tseMnnjB4KnKzByLDSb8vx771tnPHLoE9t+zVcMdBo
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:06 +0000, Anand Moon <linux.amoon@gmail.com> wrote:

Hi Anand,

> Improve error reporting when setting or enabling the VQMMC
> regulator fails.
> 
> Refactor voltage handling to determine the target signal voltage
> before updating the regulator, and report failures when the
> SDHCI voltage-switch bit does not reflect the requested state.
> 
> Keep the SDHCI host-control voltage-bit handling specific to SD

The old code already returned right after the regulator update for
non-SD devices, so this paragraph reads like a behaviour change that
is not in the patch.

>
>
> diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
> index fdedb9a301a1..45acab38b4be 100644
> --- a/drivers/mmc/spacemit_sdhci.c
> +++ b/drivers/mmc/spacemit_sdhci.c
> @@ -239,44 +246,54 @@ static void spacemit_sdhci_set_voltage(struct sdhci_host *host)
> [ ... skip 47 lines ... ]
>  			return;
>  		}
> +
> +		ret = spacemit_sdhci_set_vqmmc_voltage(mmc, voltage_uv);
> +		if (ret) {
> +			log_err("%s: VQMMC switch to %d uV failed: %d\n",

spacemit_sdhci_set_vqmmc_voltage() now logs both of its failure
paths, so a failure gets reported twice. One of the two messages is
enough.


Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
