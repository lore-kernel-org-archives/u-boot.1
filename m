Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDBD606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JMS3toMy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=F1CgIGWg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9329760AAD;
	Tue,  8 Dec 2026 20:19:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GVjRFHIqiEsx; Tue,  8 Dec 2026 20:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC91A60A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761152;
	b=khlanOJvSAflzpEzUKy20kAEv9enE3XNHY/0ToFOby/TcSyTY1vFCCJX+dVobFpOz0N+
	 rn0+z9T7A/4VwAQQR22A8rvOhhzK/XO3/BQdFvHGxqkvziXehN4C7vxXAO+jNiPg/DnHN
	 dQ3K8PlLQhDfI801+WcQEXsw26sKpEElq56NBsPto6uOcP4ty1xu/5hCyG1szPi+1JeMJ
	 AZ7N5Ya1nwHWk2B7GFy2bcB1+dQ+IeKpRhxcmoy9IUyO42YxFRjieMWM0H+afnK7uWXfV
	 VPm2DNuIcxMTvho4Hi8Ra84ku2Oxdras7K+MqBMfHO94/Fcom6PgpEeU/it/AqkZfgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761152;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sjd6lenvMpCiLy0G/H25EtBrKO2JmWJgQ/r/VtXQaAE=;
	b=sX2ks1tmxcVWK3rDAILDBugIwjkbSGRb7vy/GnfG16IvfJ4NVJhc1nvAH21nL3/NwkuK
	 SksdDnPsj5Ye6+j/jhg1kN0gEgTvCj0fLbmoFg3xlm4UAesaBaK7fULxp/rZ/4N1+qqSg
	 yxcSdX2V8A/xGrXqm4HzRumny6ANzqfWANJ09lefQqcAfkYflAr3AFbwfsa/uho5atD9Q
	 2VDJkiSWGC6p/vHuTNjJmcYztPkf3tsODgZwUuVcJaq/ku22qVKhhaWVpjsyxd4IKoJk1
	 k6yBJ0xEa8zxsNHFEuqheZA43xVl7smRZvKYkyMWW9DTayXfwTqZQPNNShJwfHD81Iw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761152;
	bh=sjd6lenvMpCiLy0G/H25EtBrKO2JmWJgQ/r/VtXQaAE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JMS3toMy0lP+XfCvj9dPNKAKgqWSP1q/VxR2M0YdTVwHi75w1dP1s9bV1v5SRn5pp
	 8LwRthkAVoftAnVYRFf/jsM5GOBcKQzydFT8rvR5HPoBtQe/7Zi+CapoIzOZR8+2Jo
	 7XEMmxiwZ2LWIpgos3J9DPKBIuHOp40KQGR3DUUnEzw+u8HTj33FCsta+1UGPJXBt9
	 uEzH5ibD0I0XNEmC3r9NOuH2MFQZiEvRBjENOGlD+LOcMgHaxKTO2PNX8Zifk25ORS
	 mzSUs8uvFrwmC1ehykfjOyElrGo0omubWSddf1pPKoOJBA8wnoHxSz1peWjEm3sInx
	 DFX8a2O210r9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC91A60A8D;
	Tue,  8 Dec 2026 20:19:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A91B0317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9AD86810A0
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RM5Tjj9-_HBU for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 81DC380E1C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=F1CgIGWg
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 81DC380E1C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:06 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc0b0c5eefso1084855e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761145; x=1797365945;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=sjd6lenvMpCiLy0G/H25EtBrKO2JmWJgQ/r/VtXQaAE=;
 b=F1CgIGWgrmUtwCE4eVCEraHvHe6uqnwW/nBGQJx4adhmyAbuzG0yOPWgTvgZNQ3N4z
 ySXDrKrkPpPMnn872IMF1v5WVC/WxyA4QKxddgCGzSaafdIJfhu3SdbsLdJHDH4Au2Og
 TmE9hxah1fTVOc/fz30iYqQXShC/q/AHkU8eerNscTa+NWaS0uCJLEVjH5GYOy5ozDaT
 ensp1U/WY6SYNvM/5Q+LHtb0uk191+n0lxZUhgPblDrE8hCYeol1c+LMPW0ftUzw3AKk
 mHue2d2zx9JVPKkOxeukInOcSRdx9Z2zwZ4WqMl3gaPky6q+TuT3i4/c16jPBYYwbxzN
 9qOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761145; x=1797365945;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sjd6lenvMpCiLy0G/H25EtBrKO2JmWJgQ/r/VtXQaAE=;
 b=o9fWw8mFQ+vs3J/JebT8ye/WxNMApbEzOnbluH3OpGJQohGq+fofK1RGmryAg1h5Ik
 Li9EbHZUnrJaPjC23Leb/UeMLa9LY8hGG7LWwfU9TTGiGJVN1KGgf67zDn9BVj1TZxlJ
 z/goUXGMKvgIDqm/I4q5E6lHNDAWrCrkqzhUOysudsoWaW491j245zed37SJ6dtKr6oU
 n8Hj0Zwc3hd0KBNdevX/xkzJ16oBYTgYbTKAmor/CK4Wd0xcWFXtyW1UVMGbe5zPQ4Gv
 pBIuV6+Mev4Ywz1W/uko0dk60Mw0RW0B6frzuzixS4LocKG7+wbOluSm2YWLqbw+Bwje
 KWyQ==
X-Gm-Message-State: APuU4Z/+sA26ZOwnE1XTV9vVOe8SfUCz9p14cO1HZEE5vjBIESG6uYA5
 qqtaq3CoL5x7KCM9x4n8BLim9P8dJjemQsLf+mo0mAt3kSt1KtHVLrhJ2bNztrBdnpg=
X-Gm-Gg: AZFdTZdcMzgMghII9S1iVktV56UUSWPac544Q3jTWEZrRW9RZ3aXU74+/09Ry9LMn/y
 LLktNA2cQzhVi09TofAd5XR8II/d/0WVUEpZ7AVt1+7b9UGrYqOEtBs8WNP49lcN6bqYKwPuFKo
 +5p/a35hJIvslW5QWwKAWuZFmMBSqowF/NbWmUiXYd8w1rRu3pnwam+hPFRmXZW2a+SxS88BcE0
 K4L4YnWDFlb+dssn1d1JaUY8JTjci0Ka56Cj6xEi9g27MAMQKZG189TOhqGkB/whExbz70V2vFv
 eozBspMB2LtmPygG+JojNitcUxf9FORlPW4KY3+El3QbLMbM43vcV3z/DnUcDEVSDVn4e8HMA/+
 hHkk6a9Jw2aPg30994z45x+hc4/ZjZA3KZcFxv3NwqGzZcLHSjsRYzBv1P72iHVYwZF9KWN9rEZ
 OsPurJKoqa05S1ZTKf88Q7k1/ny5hlsPcNdyGj0+ipvwL0a0iEYy5yYNPmjih35z6HwzRGMPKXz
 JqnnW/SB/VJQTLYZqOefH1rlw4GLfElQq+VufvnCuCo6HvMKomuE9oh6RQtl4ZYV9/s05Gl0rhs
 DaupKX/oUoFGy90F4hxc4VuIcuu5VC/zRU+t2qTyCbJf1Qi9820=
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id
 5b1f17b1804b1-4bc0ed409d2mr9660325e9.5.1796761144989; 
 Tue, 08 Dec 2026 12:19:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 02/13] riscv: dts: spacemit: k1-musepi-pro: Drop
 redundant DT overrides
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, u-boot-spacemit@groups.io, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-3-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-3-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114178.720960.9487930944279486373.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=512;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=9rUT2ZSj0j3TZiGb0krMalSymTAe7y21fQxNrtiVZsc=;
 b=WsGpIqsAA9Rn+NIkpMMAhtimR19MfTbORgwVjvAfWitD7Ggb2uDXqYxQIMXdn7xv7cv6nMltK
 5uk3LLxTTfwBdsAXQ1RDCp0rXRmcxsulJgd8R4IDMmXNhI2cxd4nEUP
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:01 +0000, Anand Moon <linux.amoon@gmail.com> wrote:
> The upstream MusePi Pro device tree already defines the serial0,
> mmc0 and mmc1 aliases, as well as the chosen stdout-path.
> 
> Remove the duplicate definitions from the U-Boot-specific device
> tree while retaining the console alias.
> 
> No functional changes are intended.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
