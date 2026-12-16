Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D47A606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 04:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c3zgV3oa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMui3xMd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1A4060AEA;
	Wed, 16 Dec 2026 04:11:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZOGqGKPkYT68; Wed, 16 Dec 2026 04:11:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 523FD60D91
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797394264;
	b=OCUDVsyRMQe3PlYVirJWhZMVH9lmXRgBtvNu+W5NybseL/pTvNMm26jR/xfkoOf8x9Qh
	 e9VUdC/EjHPofxMAUUvfVnhcu6O2LmK/ykAQ30uH8UvfyRJPO2EIYN4XuR61YL+EIPXoN
	 zG1JCfwn+qU+zPsvETXRANcIgMk7h8Dbl7STW1/Xum7Pg8x4ydFPJKbF/U9jAfmBUwb27
	 FeDyVqCp7tYHw6/43rlEFzNzTJzO/7olOwq4/uy1/xvvOZ63kKNMKitPxHU7OjNEDc3Rn
	 i6r0rUSUJdHFusAjQeEWK7qEnrt/eUxbLSssI9+Aq6O/0e2/HNgEbbwM5ZcwCEpKfOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797394264;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lBqAZzFgtdhasugnn9wRCjGNGuydbXFbYmC9ojMSxig=;
	b=AwPTw2AbzALbUd5PQqW0obZb5VqhUdizy08gcKiGCcpwPngvb9NTeP0UXtcDaNR1OGgx
	 0zg2OteuYZojECuBliSssLYVit1sPkKZtKlUdGGVapQIojfnKkbFHc0gBTot9LceAPAm8
	 fnzOHd8xrMiPA6Nn6n3Est4hWDZRD0qWom8EV1vRE9tWTVWMdtl1EzfOExxCdg4SejRSW
	 RWxXvrra9y4zv5qJz+MD3+kPryG8LF7rK9S5U6j+7t0Ez1QwqbS4SC/Pgv5hVdV8NjYDN
	 43hCiuR8pvay5e3nyaGYqABgK9ZKcF/HE9g6jpodu2nr28iwg7e4/7QhiZ28/oNyb4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797394264;
	bh=lBqAZzFgtdhasugnn9wRCjGNGuydbXFbYmC9ojMSxig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c3zgV3oaKKh0Dtlj1FLgD6ARk60NnhsgAs/NMct42RnWo3XjzGOIb4gLpsTZBYjOM
	 w9ZsObRYRTN2wle14iuCr9C2OiXCFPf5qm873UQF31/M9siSweww6buK6gCNwc/Z9V
	 jR0BLcRTQNPicjcIkqiBack4ub+0zb151VXdmOYGm5O48JeEKZlDGziMx+e+eOKZMC
	 Z4UzBHNP5QNf+WMo28tUpGl6FTYr3cg/icqkBvGvqhGlr1IMQYxlqqGNac96Ycktkm
	 YH8LXgYO8kzGUWqQXOCsnLr69HsXSz4SrbVtIb3/3EvevPM3nCACUggGarJ0n2/6Vi
	 l5udhojrWcgiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 523FD60D91;
	Wed, 16 Dec 2026 04:11:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A885D7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5BF228202F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 42ChAmusPhz8 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 04:11:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BFE8282024
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rMui3xMd
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BFE8282024
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:02 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38a43c0b706so2387816eec.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797394261; x=1797999061;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lBqAZzFgtdhasugnn9wRCjGNGuydbXFbYmC9ojMSxig=;
 b=rMui3xMdSDxnuaGW8qxnpZc1QzbYNYBQLXbb9XaG+4E0o4GHwqRq040HVUWNq5r+jx
 49yM8xkeGiOFF2oJ7AMeMW7G9EKzZVwLRCk0efizw+B2IDCnRTdkrX//oIsy3no6OH+s
 XcETnhj9ZFsqMQ30CcZEQqxqi6EEC1UIDx7QbmnLzxZuu9UayI+A7ThEdld1q/o+TUBP
 Nn75DLsr0ki/vq72z1ZMyCk1KP0jSdUUaXAd454mU5CFDSCByskxwIu7XUwwfZVtvNOP
 0mWU9vn4vmsryc726lKABvPEPihbd5nerMIub0eKQ6v0LgYoVpsSzeGwveMQfFbrO8Uu
 tg5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797394261; x=1797999061;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lBqAZzFgtdhasugnn9wRCjGNGuydbXFbYmC9ojMSxig=;
 b=e1GhCu5MxTPeXZ4StkXN00zyEhYFY8dfxf2I0JXTEjnpmGnpMtirOtqokJ027gt5Lm
 pxwwqrlxvHQbmOsW2hzm1roAeFtxh6e8WIZKn0I9N6FE4uur2AosgpFV2YYq/Ls4jDl8
 DVoO+Nyqcae8UDYN+YS7INT3TZ0tUL2ADJsdO1jG3fk4C8XNvNehY7fskM4vS5yqfAkr
 e8sji15Or/b3vRVYuWPp1qdWxn4CUftqQFMh7B/zbt/y08JaTaijR0fZv3CYc+IEGKEu
 VkSnxPh4mn6bt0+xbvA4FwpzgvhWsSHFiOjn4iZtvSQJc6T3QyRolmoUK8XyyBlOTnKo
 vXdw==
X-Forwarded-Encrypted: i=1;
 AL+hErFe3fcIhKjsyQxf6vm+6snNo0so/suoNeZvuuy3/G46QJsAAiEmfM3KjStuJxDl8Rr9IncI/B0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGQuNPnuPuoQ7FN5oQCa4JL+YpRkwF0Oftz3AX861L6yoDf/B6f
 NaF7KccEtTWfycVNYTRhSZ+W0nhfmQsuVm7OWWfAZa+SP/YPt4zgTInX
X-Gm-Gg: AZFdTZfJZSVg/vgxFrJB58QmbDXKly3rdL0eMZ1V2VL8whHCvYdHxJ5atAIIIjKN41D
 vOGEfSwVrWDpHnWf+XrtRb6yEfcdCZL1gcPhj1cL24Pyb9/T7RzU8EYU5QdBumq75LMG/kidgTH
 etrJg7TxUxTfQGOL5V8chKoKdFjlduvFmZr1mcAxeVsUSZCqFghLnhX61jkbU5cKaEEb5qtL3HQ
 5I8oSABHNRMYXoDGP52I4fjIzIf9gT00cq6vBayTHArRtZwoKvYLN4BySJElqpafzxoKN4nJumW
 RdVk4UeNct3jJTqaRIwWhzagVZnE5/YCGpuiy/U3xtEHzLhdGdi8iyPKDsdx/xcm777f7xk48b2
 Or8dyj4JT2q1ivVaAS+Dd3/ttRBt4W6H8sx65DbBeaYLTNV3UXD/WaHIm+dpylxkzvKLb3uvpur
 UoVGTzs/XcOtg94ReqOm/KVE0/HbdX35ZlrcXpBOI6/bT0I5BIVIt6yGFKLDSxAKG1r7mOEi44b
 zPkemZVNwPRx6mXng/3oplOhPCE4kVplVdDLuPKl0mnCgmBC60yJXw1kBum1ANOKnRCKzYphqER
 DKHKq+hkCW9uhMHR6zCly7W4hOl2VrZWDBeflOqmzm6Ohct5gu3Ef9p33ViIzqLfyJKJ9s2rF3x
 nTvMkqOG99qL/+vugeGXf
X-Received: by 2002:a05:7300:3b03:b0:369:5583:bf4c with SMTP id
 5a478bee46e88-38a577f79edmr1032265eec.28.1797394261281; 
 Tue, 15 Dec 2026 20:11:01 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm8771440eec.28.2026.12.15.20.11.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 20:11:00 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tom Rini <trini@konsulko.com>, Vignesh R <vigneshr@ti.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anurag Dutta <a-dutta@ti.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Udit Kumar <u-kumar1@ti.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2 1/4] mtd: mtdblock: fix lba not being set on MTD block
 devices
Date: Wed, 16 Dec 2026 04:10:40 +0000
Message-ID: <20261216041044.2116696-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261023-series1-spinor-mtd-gpt-v2-1-5d29d32c1289@oss.qualcomm.com>
References: <20261023-series1-spinor-mtd-gpt-v2-0-5d29d32c1289@oss.qualcomm.com>
 <20261023-series1-spinor-mtd-gpt-v2-1-5d29d32c1289@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 03:17:15PM +0530, Vandhiadevan Karunamoorthy wrote:
> +	bdesc->lba = lldiv(mtd->size, bdesc->blksz);

Hi Vandhiadevan,

Tested on an RK3588 laptop (YourLand CodeBook) with an 8 MiB SPI NOR
(mx25u6435f): v2027.01-rc4 plus local board patches (none in mtd, blk
or rockusb), U-Boot run from RAM with "rockusb 0 mtd 0". With this
patch and 3/4 (not 2/4), the whole NOR read over Rockusb matches the
sha256 of the image flashed to it. Reads only, no write or erase. With
2/4 added it fails; details in my reply to 2/4.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SPI NOR, rockusb read-only

Thanks,
Weihong
