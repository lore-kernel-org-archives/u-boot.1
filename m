Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E52606A33C
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IHC9b+Tm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FowZQuDd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96A6F60AD4;
	Thu, 10 Dec 2026 15:37:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T16OQC0PEz_3; Thu, 10 Dec 2026 15:37:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6A51460A58
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796917059;
	b=pCTropgZHrnmiG0TWzHSMMbl7WsibGZmaTQeeKVwMtjKlVq+uyGQvrGyLIF7LSCSx4Wi
	 K2z/SfZMMktw26jHAxYUVPN2DTVlS/lvJ0RcG7Cfoueuun+82Bw+EVjl6HRjrS+8Enpu3
	 V0hUXNsUoCuhqJgCKGBdyfovf8hvx3/Ol60sfbI+A/QYwx5Btc4HUTGMUR5ax1ibIj9LS
	 O103ztlWbO4zdHH+Gw4CzEPutfcnHPu+UnqHe4hkFewU9MZv38iwfpDyj+bKp0W0gYYKc
	 xL4jfMMB5R7dGe0C6IppElJEPl7DtNsn3NgILdkhaILghueJYTrfBWrvmuciNDrRMFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pL1TxErglGO5JVJ0UjRNi7cRyzLkkOlj8AU2aAwCMK4=;
	b=K2tMR1tDRlhOUgLMDcasY9jS/kKXdcNJRRk3SOjo3K3U+jqbJUz9FMOWA6sLf7hGTU/J
	 ZTxxmKvBygysRySEXkkiDPvLmyIePEZhXTUTf581A2pqE34SeR0YOTVWYHyvZIfDGtqUY
	 vvwjqJZw9SI6vv9KIb4uDrwxW+V0hKNDOw1zVURGp06LerRm7Q7vlgACmE8f7Ekz7FvWg
	 4ReAXB+pxLWJidtw8HSQf8O/uyGAkc0RHXGhAVVlFoFrIi0j9E+3C+NgfE6CejsJNswCW
	 oZEYqP6IVvIFIx5efSbJq6py7SveEwd8limQI73vhuBkLx60IfPfdfGf0aLIVG8OTMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796917059;
	bh=pL1TxErglGO5JVJ0UjRNi7cRyzLkkOlj8AU2aAwCMK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IHC9b+TmnCDfdzFB6b2nTYwhEkY0yj+hZ8soqBGyMj19vjeDkNErJrb6JWkAL6lYr
	 gP/BEj/JY8b7gmHVk7oXQfg7hVnyRjjga4NedE14kb2vnKKgqH8qZsJ/aJjxbtccml
	 VYaQDYSBYIDc20Tc9aA4an8NAJ+ipgFGFXkqcFWoTF0SJ2Mk7+9QMNM6aO0BCSwPtZ
	 BFSQ5jeeFanpJBcNWFmozeAIYMIjgH89qpAtULvEhLc7tOItjh0VYhkzjS/SlqJI5U
	 7K5q2RUSMmaAHiwsekmzsQW/K0Z4uwysMl6P4Ipbfje68SkZyEUJ6S8rxotsUy7Bil
	 62OUOJ6FbrNLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A51460A58;
	Thu, 10 Dec 2026 15:37:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 50C8536A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:37:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 36E16400E4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:37:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hdxnDbTpy3JT for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:37:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 67640400C4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FowZQuDd
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 67640400C4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:37:34 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso1779458f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796917053; x=1797521853;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pL1TxErglGO5JVJ0UjRNi7cRyzLkkOlj8AU2aAwCMK4=;
 b=FowZQuDdLDJ+48n3WhIHs2+YT3NMqcWDBM6I+pkQf05D797NMfBqijh6rPNSDq1GOW
 0jZ3RK2QqY5VJz3GLiXugCmi6ZOJmy+unTQjxXZHIxr6sIRoI+hWrOH5k3y6VHa9aCFp
 7qWDyht+/pPTYnM7FNpUz231GmBiPuWkCeUEojTQlIrO9klhRdFehRuVzvrz1/gtEynZ
 kQ/kpZFFtlsju02SzhRhwZe8Jw0yHMME9CobZjozhC3cKzkNikafjKYxxkReVN6Q2iaP
 1gIth62jNWfx15frhScSnXL38ILKsEmUtaj8PRKZnUnh+gukCbIuf986tUJyq8qHQo2A
 ouNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796917053; x=1797521853;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pL1TxErglGO5JVJ0UjRNi7cRyzLkkOlj8AU2aAwCMK4=;
 b=xB+OgoO2piqu0mUYzTs/5UjV9EREirqzB3NEoT5XSVh/ftO2yZL8eloDHgwA5BM/nc
 rgvbx9H9Sg9g5K0ES5q8hdsPyY2KKUGrC2Jy5xYnhUDuK5lrQv3PKS9ohFJtA92ND/OQ
 B6HtQuKPq9mEepgG1cxbJzMcgRi292hDZdWxorGGtL0vK0Ng9Kn7+TVsbW6lWb8l2tA1
 acRmvN8TG14VwPcBb8K9edxED/NN4FM8HmLMhaQzd7ypduLXerq0eSNiUg52FH+Be2sP
 HwoDnT/O2hXnU4736ZSFtssiSe714Y2brGFcIxFhIRBybpTpGO+83HRt2WR9/VyFF6Ly
 wpeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEXA7WAlWWTdQeY8o8CFGZUfim7AN5unZu/SQFv/hC4Hl1+/FXDRipznHqZIk+4t1ezIipZ07o=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEN2bUaPBQ5W/NTAiv8MvE92l+z3JYuYLwJBvm6FEDmgGDO35xo
 EudYZXipx9OdGW5MoCJw2lrXqh3Jq5WuX2pIGRQNeOOpivy1FgMHORxQ
X-Gm-Gg: AZFdTZfzb+QGbkEEgHAQJdt4s7HW/8Uoa5MZ4yjI2sEig1p2HDKGBsM/+Zxm7K4SwXf
 N+db2QI+okZHUBCuUr3hES7z7ws/SeT1sQPkEhWa0M90udbgX3jPaI7dFOWkm/eNoShgFSkhYb7
 yMtBup2rF00JnsgCBwicenwt3LzijPKm7eQFoiuslcN7I28Am/tGoSaLdMSO/98xMZSVsZYasJY
 7grEHecEf3SF3CBvGC+OA7Ufj5UQOh/8s+dsV5a6lNHiBsT++TKs/V9X6p9eNCmMvvDZl2vmQoM
 bU4fixxKJpRpTmDp5NZWpyzpr1gRrUv4efRF4Kuk5geAxHELSRkSVFsEJQy52ruH+YQRpEYuudI
 DMCXbGpdWvqcii2cvOCa+Iszgc7ueLFfFAe+7Ps5BsVB5qVqNpZtuTJEeYuUO5ozNT6fJOOV1hK
 t11lj+GuqIRAxbXmHSQTq5Y1bkMH6WqQfFQfYqjH66m1Ui2mTWc7Q/8nbbUnsmILZ2j63+73Ghq
 6dxLZb7eghMW9yM8m4nhAyzNBDfDL/nrKkPj7qzxV9O0rRNJydBUis3YWPGJ8nyMPWshAP450Ew
 nf4UzuELywaTdBhsNB6R0t3t6wBpF4wCBSYchCwkNJhT4wa4nxHQ
X-Received: by 2002:a05:6000:1acb:b0:4aa:bcd2:c3ff with SMTP id
 ffacd0b85a97d-4e0496ec102mr12454506f8f.31.1796917052950; 
 Thu, 10 Dec 2026 07:37:32 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006a91sm13042173f8f.35.2026.12.10.07.37.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:37:32 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Kever Yang <kever.yang@rock-chips.com>, Jonas Karlman <jonas@kwiboo.se>,
 Fabio Estevam <festevam@gmail.com>, Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>
Subject: Re: [RFC PATCH v4 10/11] luckfox-pico: Fix booting from the SPI NAND
Date: Thu, 10 Dec 2026 16:37:27 +0100
Message-ID: <20261210153727.2483031-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <904914b7-4bfe-4cdf-b16d-f6e0bb2996f2@0leil.net>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
 <ebc4146263a3ebc724623c15a2d1f9e06e507478.1796900951.git.angelo.compagnucci@gmail.com>
 <904914b7-4bfe-4cdf-b16d-f6e0bb2996f2@0leil.net>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

On Thu, Dec 10, 2026 at 15:01, Quentin Schulz wrote:
> This is a DTSI added in this series, so I don't care about the history.
> Squash into the introducing patch so we have a patch that actually works.

OK, I will squash it into 08/11 in the next version.
