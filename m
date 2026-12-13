Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898C7606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 04:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0abOnqJM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sc3X9kDM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6594960634;
	Sun, 13 Dec 2026 04:12:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id asGXAjFLhDjm; Sun, 13 Dec 2026 04:12:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CAFB60638
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797135178;
	b=gygbODEv1PN3a1AMenjYjtqhxWL+LdNbhc+kaaeVc7pIPiJTootL/YRC2XS5n0mCx7iF
	 oYYwtmH+2e7jdWR7SjGEoYVw7o4Qk/puapO1TWzUwJI1zTvdXPC6FL7E+sFPL9ig8Metf
	 ebXOtwvlM/eJArOnhCxDoNVs+opdk6/UoacI3GqAVJEw9pMJIOwe0zqzAmcVhuFSF65FD
	 y3W4DSXIaCKQPbFNO70IYzCLinmpv1kO+YK1bVKW4h7BlXmhM8l2oBLrjj74x7e6mflNV
	 cTthmgWk+3WeypsEA9VwMofSGfkM/r3ZCJ0J7hTIotXNDWm9Wwwzq1KN9TIH5ms1Qjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797135178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=V7jmnAB4j1WMHTDwexDoGYVPKFoETLAUa+C2bu9bEiU=;
	b=suhFdcsbAMqqPtvQMf78L9t4IR21HRKqkHyWAOkczOaj1b2gfxxb0dZuoMgrN5lvIseh
	 g9CjEJTdumvZorhqG/3GkdqBaVHvs9jehLiZSHlrbQHZ4I+hJIzvOKLEFwGpeGLelqoZU
	 2P1AURzG/Hx43a57AZh43jmBzuSDO5RQA4c0J651nXBuX85ijj8Ub+JSYdYFdh/IjuG/9
	 dTH6LwJP0jstUlCFto/uobgjOufjK4Wv1f2/biHtCc9ie46u9+ccio4rB77gqxrW/HFw0
	 +uRsmm6SKlu1iTLUvO+AXU+9InBdgrgbyMp4ywYZVtL31MR8iEPmGv2wtDK7PHsqDxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797135178;
	bh=V7jmnAB4j1WMHTDwexDoGYVPKFoETLAUa+C2bu9bEiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0abOnqJMg3JEK3dohPEQlIe2wMSGY+5IZHn+L4gfENUJ6Ns2yS2pX5ZO0rVNdpxts
	 vdsM9ZyUePPqHU64Rfb6mw2Q9is7idPodMPmPTCnjqJLy+9efV4YecXPD1I5yssLCh
	 B/X9lsCBzYTqAxb5EbR8DxVWYKf2WVw8MYmIO6u9YRxWgj1HnJqd21mPcP5pIgog+w
	 ZBV4hM8Q/O0BjpKgNAIdH9okn/Ow5yF2CZPg6PSI5rt0gtK1gchp1FfqfWdk2eWmKt
	 kGP4ZvxHMtoMtUaLP+tk3vG9Bu/ydcHdOMkoilKE2eKWNT5CPdz/v3l8lv1rQXjl2O
	 XsLIwLVSsAyTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CAFB60638;
	Sun, 13 Dec 2026 04:12:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F1EF778
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:53:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1511A80EAD
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:53:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lVl8d6C70WXD for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 02:53:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3A08E80E73
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com;
 envelope-from=asai.6265@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sc3X9kDM
Received: from mail-pf1-x42b.google.com (mail-pf1-x42b.google.com
 [IPv6:2607:f8b0:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A08E80E73
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:53:04 +0000 (UTC)
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so1730323b3a.0
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 18:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797130384; x=1797735184;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V7jmnAB4j1WMHTDwexDoGYVPKFoETLAUa+C2bu9bEiU=;
 b=sc3X9kDMJ+y0v03xg69uFEtg3q837rAcVWIbeMzsj2aZ1NLv8Mo6hFN/lQgv5QgNB+
 pb5hmPlNxoCsFrasZpdyWd6pCxd6Jaljx3ius5XOB6gg/7JqxNYa2FVml1az8CJQpduc
 WhOtTuFfRQl9yjadyY+glQNn6gW81A63UhGjd7zsFCoVMLTZPss7CP/9Ufd8GWBX4E3M
 gT4XKBTBTjjBNuZFVp1849SeKj8gDRM0wT0/+CL466kr2ZCnG1UeHYYx6/mZqJelHQHw
 ZRat9j7KDxV/X5sfzJx/u711MF5BdATgN6zpWQG9ly0p4Jw9ngyK8wi/u+IyuTEUmz40
 E5Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797130384; x=1797735184;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V7jmnAB4j1WMHTDwexDoGYVPKFoETLAUa+C2bu9bEiU=;
 b=r8sdc2ucO1Ha6zXbd8iFFS3Qqx+bLPbcPUJJOqZE0PTmbjV+FWdd3bS3Opi+IeNKKk
 7VoeJzvWOS8ibUIJP9cyML4HJTRJQUHY02gIKzYMGsTyh/Rj9B4eretC2SpIrM7XY3Ls
 EEoKd/QsI3EtCyCYYZr0oV41NG1Rbd6sV5pSq/EWkl0S5Kkrz3n6I0ua1NATRh6EgwAk
 v0dB8MB9dGqyppbMLfJgRSX5HqL7XN4RqYTIUOYqerLWsOoEzHEVArW1moiiWVJujMHr
 MJZpW3yq3a5HD/ul23ruDkvs1jvKI14u8h0MpSfQ20mI9+voTE9wMmctfxR7LZEHMQNe
 2evw==
X-Forwarded-Encrypted: i=1;
 AL+hErEmrSXtYGt52tQekw9+mbzlD/0n8bQOgrcAA/25Aefr3Y7Qp+n/WkGJdRpFGv8Bvb0mYjX7dRM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEMRCjuD0s7azzlaejd6CuY8zv+fmYyvJVfCHnE7Sz4d4uEW6r+
 EBs6NMc6T5tMXlK7DBGiXeJkRt5eQYHe72A1Grvn8mOu1kTmoZvsJ8SC
X-Gm-Gg: AZFdTZexQepoQgmFe8Ny1KE9uOzMaFLZfYjxJIbo5ICie0ws814Vmx871zgkd+dDHYj
 8GyWwloRVz54iWGrodWGrJz5Qas6f93uQIkk4tNnfHxhvAM67mcLrNbLZFNMoYuhJhBqn9KQcA4
 c4wDGHcPf4+aQ+PfPWBAiEhfbtjiiFltLoMDZLCL9g0rBo9Od5NDSRvFz6aYiW+IRYJf4qHnLEI
 nasvWuyEUcCJrQiGhLpnnZ22kLGJrfKUPb7r91F0Mu6fLR3r+HV8Sz1Ie24VUJ3qBJ/RRjKae+w
 62GnbXSjhOUpSD4FYTJERTrKmxaPifOQyM1FWGphdtDE50JCXKTi5jPOrl0iUe7OTV33fwf9E7f
 3/zytaOPKtBO2Xmju9BqvAj/8pzQGit4jHn3Och+uIY1HpFdmwUWRxrxKl9kpuzDquzFt1FWcaW
 t8Fv5jlS3L2pLFpBcQAG/2b8iecpoJvdwVHJmmVDAq8gCbxIeaOIXS2q823qTffO8bXIvX3u9Ef
 MAxVVZYWi+ZoZKfNC9cZ8Z902PtIeD9gW0b9N//zS+I+cF+icGG5EifOpkSIEWnIQKIqu16zVIv
 j8tL+yev6FVVQ8Kg4DHpmxmRv8xOQsH0eXP2pKU1dlKPiCVqsnkr+czuP7aJrMcGCc4CJj3RjtY
 v7CszXQ==
X-Received: by 2002:a05:6a00:4f96:b0:8e1:8f12:3129 with SMTP id
 d2e1a72fcca58-8e9e9a08072mr1593003b3a.10.1797130384010; 
 Sat, 12 Dec 2026 18:53:04 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com
 ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8eb053f330esm166824b3a.10.2026.12.12.18.53.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 18:53:03 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Cc: Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Simon Glass <sjg@chromium.org>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
Subject: Re: [RESEND PATCH 0/2] ram: rk3399: Fix LPDDR4 tRFCab for
 high-density devices
Date: Sun, 13 Dec 2026 11:52:48 +0900
Message-ID: <20261213025248.1783494-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAC928Hbq3tLvM4kDKFoXaDaoToF3mGdbmFTSi5kM-yTm=9a8Vw@mail.gmail.com>
References: <CAC928Hbq3tLvM4kDKFoXaDaoToF3mGdbmFTSi5kM-yTm=9a8Vw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 13 Dec 2026 04:12:52 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

On Sat, Dec 12, 2026, Massimo Pegorer wrote:
> Thank you very much for pointing out the TF-A sources as reference to
> help understanding the issue.
> I had a look at them, but unfortunately I have some concerns. The main
> one is that tRFC
> values used by TF-A are in agreement with those in the DTSI:
>
> https://github.com/ARM-software/arm-trusted-firmware/blob/master/plat/rockchip/rk3399/drivers/dram/dram_spec_timing.c#L891-L893
>
> #define LPDDR4_TRFC_12GBIT (280) /* tRFC, 280ns(>=12Gb) */
> #define LPDDR4_TRFC_6GBIT (180) /* 6Gb/8Gb 180ns */
> #define LPDDR4_TRFC_4GBIT (130) /* 4Gb 130ns */
>
> Therefore it seems a deliberate choice by Rockchip (I have no idea why).
> You would probably propose the patch and start the discussion in the
> TF-A project,
> based on their source code.

Thanks for looking into the TF-A code.

TF-A calculates the capacity treating a 16-bit wide device (i.e., one
LPDDR4 channel) as a "die". For the ROCK 4C+, this results in 8Gb,
leading to the selection of 180ns.

However, according to JEDEC and Micron, 180ns applies only up to 4Gb
per channel, while 8Gb per channel requires 280ns. It appears that the
thresholds in TF-A are based on the capacity of a two-channel die, so
the selected value is one step too short. Table 4 in the Micron
datasheet specifies "8Gb per channel: 280ns" for this part number.

As suggested, I have raised this as an issue in TF-A:
https://github.com/TrustedFirmware-A/trusted-firmware-a/issues/201

I will share their feedback here when I get it.

> Moreover, without your patches, do you see any problem on 4C+ boards after
> bootstrap? If, at runtime, on DDR frequency scaling, TF-A sets back 180 ns tRFC,
> I would expect the boards to have further RAM problems.

Without the patches, the ROCK 4C+ does not boot at all (SPL does not
start), so I cannot check anything after boot.

On this board, DMC devfreq is not enabled (only the GPU is listed in
/sys/class/devfreq/), so TF-A does not change the DDR frequency after
boot and does not reprogram tRFC. LibreELEC runs without issues with
the patched U-Boot.

> I am sorry that I can't help further with your patch, but I don't have enough
> knowledge of the topic. Maybe Quentin can help. Kever is not active in the
> mailing list since months and is no longer a custodian [1].

Thank you for letting me know about Kever, and for taking the time to
review this. I will wait for Quentin's review.

Thanks,
Shigeaki
