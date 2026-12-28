Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B58606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vaF1oSwe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHjxME9H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1C4440509;
	Mon, 28 Dec 2026 18:31:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VoOEvLZbCWZu; Mon, 28 Dec 2026 18:31:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 15AF040555
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798482707;
	b=XRqx78xc7B01GFFdB8ZCGcy3fMiCG060hBSnV8i3/Bxp+RwZpsF5XwpjnM3/uTQWy6aw
	 jH6We2P8Og/FWwScsuNS4tuWf41cwF3rSNsux7Qnuu4mc79CA4LiNZZzNiHgn1YMlgH4d
	 yZq49m/OLdo7OpsKLbXEYSH+1bKcXB9AgBV6H/Nsnw7vOCe7vLP70f8RHXsFEFmmZSJIZ
	 pMsx+8vmmYhN9q0Q181SqlSi0pYKawjnZRzRS6SfUCSiRIapq2XFVGsItSbsQSfocm9xc
	 oSP/7SEQIw4k3yZ9YcOJIeTiAbJ1s+bPbtfgywG93XWR3S/ARl5ntc2eMYzvSyDfeRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798482707;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2rYtmxzwXgQCgTL7LSS6wjXnpPvopPee3qVNbhWozFM=;
	b=CRPvIG4LL78aOiOwifBR+LFzEtcM9GOoOiurP1a9n6oksY1eq/VALPpkj7fzqD4BPa2n
	 vrkewBES5eS7tIrhAV7lg3yAt+WhMiUTy63z7xgFieCbE7ynrZ/gvywy0a7jbEXcuxUd7
	 4yEm39FpXw7NHvVQel9b7TMOMUodZv2EblqQSZ6Z+SyRWnSQmmWGUiZOL+FtgiGMJKGUD
	 2SjPfpEyGGOZKVE0oXjhiTZbHaRuogiiev3M+KLMoymKcCuqdrPwX35zaZ3+fm8cmrbXM
	 jrkLT0a/CswYXo4xEjrCQsx4Zy+QiMs56HrqKJunCdkME2jqwjP3hKdpEYaVvAPe9lQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798482707;
	bh=2rYtmxzwXgQCgTL7LSS6wjXnpPvopPee3qVNbhWozFM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vaF1oSweyIwloUzUG3rXuYCM4DEKGdKV/XiHnNIvw3rKTMX6za6xHAHqGBRI8Jmbe
	 pYu/stYS35k6PWj6U3iE5hpDN8vRNyWq7eZLmBlw9fEPajULlb2OQuYKEDYNGtfFtu
	 qu+M39tKrKvvUAaSddOjMZPpjh5i+7c+dkwby0vgfOGIna9XiXN9breGOphpUzbYvp
	 9g+5FYM73s2FyDCrKD86SqelQ6A3BTYSJYxnLj4FCsRuJAKsn6SQV8stK7RXKEyJo6
	 bWFmh9fyjDb1K35k2OnUKE0Kj3uHFKofwhiz0ZY5+wWwg778Y78FNpZLsCiMctg/Pr
	 lr6uVGqvN6R3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15AF040555;
	Mon, 28 Dec 2026 18:31:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9050F43
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:31:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 825E680748
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:31:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HFDzeaLvnDRr for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:31:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 95ADB8071F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::130; helo=mail-lf1-x130.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gHjxME9H
Received: from mail-lf1-x130.google.com (mail-lf1-x130.google.com
 [IPv6:2a00:1450:4864:20::130])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 95ADB8071F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:31:44 +0000 (UTC)
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5c5c110dab9so4659469e87.0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798482702; x=1799087502;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2rYtmxzwXgQCgTL7LSS6wjXnpPvopPee3qVNbhWozFM=;
 b=gHjxME9H5WE0qXkvuCeHwvhhlG7sQT47soklE12pJrpduwIQXfq7zxI8K5lFg4E8Af
 U5pRZrgjABZdA/ZwE2my9HBAm/UVxh0IvsnuOUepQhu2YK7sT7k7MxS3Cz1f11eyIqgE
 lgfgspXfrVtvkEFVzOZSVMgzVlrVBet7W2SKC3ZSpDIWlbpwIXTzSIbLxjqbVn6+XEW5
 7zMq/IGbE38tTuMPv6nNefhygdn6kDqpu2wW3IwbqFhacC9KUTja7wvVCdoBGOP709lN
 APNObw/OgS/UmNPbudxmFOwvji1Un2UuJGm0feEHO+FQVlB8IcnLg+IfNnlJ1ty5z9m6
 7hsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798482702; x=1799087502;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2rYtmxzwXgQCgTL7LSS6wjXnpPvopPee3qVNbhWozFM=;
 b=Wx1BuGHxX6xAd7lcxRbY/gGd4WK6YHJPG+utdRBX0asEo4fRCIrgjzQrdf4Cl8YvKK
 xbK1bh6B7bfoRG9/VwlNtBtE7GLCc+aQXeYcbR7SBll5q1/Ui+ubvbDxznoV0bxN4nV4
 6g/NQRpXQcB33yOpjNgFpTXYylvHqPcovxLHlmCsuo4JREKmE2M2wrHZxES/qvExUsd+
 aYyzrgmHjJYrY7xjFyhmBvQcTK8NX1bFp5byWF/1JaLC65TCx0gVyR1GfmBwJ2HRw+2G
 V9tGHWK6UNLwNGLkx04hCh52enrL8bFSWsJZM5vCLwjfvPVhJ+TRKlpRNQ4fnJ/na1nS
 Z3eA==
X-Gm-Message-State: AB4q+uHhBXH2935UuIq/8A6366NtGAye726YPju3htIh+s+gsrPzA3u6
 dIAHdIJH8kp5qy8axM9f/a7MzWounPH2YhmYuph5h0J1JG9icTeIF11nA8vgNXrSUTcccpUOmkA
 XFx7YL6yWSEKquvlpmoyOVC6rpr6kLyiu66kX
X-Gm-Gg: AZFdTZdNtu25dlPAxpgekf4t21Oc7sPw3CCZcEaahT6SP4zLxWwaYv7xy2CcOx0ZaMe
 OotcLCQx8j5s2fQFqDHRKw6G9vKOoP+1o2pm5S9JX+O//W6FeijSOWacufUIR73LvlZ17muwT9C
 GTM8n5BaBpS0+dYF4ThdXTt5+3ELk4OMa2iW7k+oeLXt9+h9RW4wSyGkln31TMMqZ2M9Evm9RRr
 mK1vOZvil1uDhygyLUl2CHqbm+EV6b/aZOghE2Cypont251Zx+i1rE3GO+VpMGl0yvcfnS04va1
 g6luFLrB4P169ls4xN2rHs87fSLxYHAgPuul3EdduRmFF/FGlBara5ijpfjiK7ckz+V2NB9QoX6
 cBcSQ9EO0TW5CBqTUo/rKW4cAqsi5tfO3pGXqlBVZJUT484regWlw24nuVYt6YfzA/IV6HhbXpD
 fa9lqKJ1dRIJ86rOmOAEqXh4liA0HOM+OXGzL3qLQKIsL7RpY=
X-Received: by 2002:a05:6512:3d1d:b0:5c5:da98:2014 with SMTP id
 2adb3069b0e04-5c5da982216mr2731217e87.5.1798482702091; Mon, 28 Dec 2026
 10:31:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-6-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165350.1402014-6-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 28 Dec 2026 15:31:30 -0300
X-Gm-Features: Aa3M54qEGe3NrycksX-DlQr_hj54Khr4DmyratGspzVhRF_u4a7oqbFZN_JfrIw
Message-ID: <CAOMZO5B4PcCPJTMAu_MX2BW0tcQVC+vzm2eqWRUxXjchMY00Tg@mail.gmail.com>
Subject: Re: [PATCH v4 5/6] clk: imx8mn: add video clocks support
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 1:54=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> From: Michael Trimarchi <michael@amarulasolutions.com>
>
> Add clocks support for the video subsystem.

The display-related clocks are excluded from SPL, but the video PLL
clocks are registered unconditionally.

Do we need to register the video PLL clocks in SPL?

I am asking because of the SPL size constraints on i.MX8MN.
