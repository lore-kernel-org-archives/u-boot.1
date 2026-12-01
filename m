Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8072E606A325
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wj8ambbI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FxzEFy7w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC67F81F2F;
	Tue,  1 Dec 2026 23:37:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M3Z1sux9TajD; Tue,  1 Dec 2026 23:37:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E1AB381F27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796168238;
	b=TMTo3xZw9j7u2UFwemSlXe7q1YX3EueaNK72g//b4bl0NyVSXBUyKI03eqsiFYOfwsYu
	 +o+pgzVo6q9Z7iGAgNMbl1og+gIXFBS4bhrtfiu937DiXqQAanE0HmYAIJHfSu8v7cZXb
	 ChbIudMLkJ6W8CPkdmBkhgQdXjoMPfrrvtmbb2UH1Yv6Q5W3izKX1t+894y0ib29nu4jj
	 fBeANkCYXojejyVsmyFrkKtVORRVg8q6A8jell/PWn+Jx5+JdVY7hGsZhkuvw4WiiNX8l
	 3kt2bBBfKKY8CNoxu4n4Iw54sqFoubjXU1J5OqpgrjjcCDjCUnPi3+Ob2Wmx0oxlWzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796168238;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ojRsXFbQDld6CzjAXEnGAYs4d4O4tAXgsvL4g3hGkdc=;
	b=pTYV0L6rWJtSR7lrop+R66vgpYJeh/ZF8RocNmATuMAEavsgK2SEOyE4Ucua8G7NXot2
	 oOPWbVevFxFVo1IRY4BOFepZLKSgSv9NoLOEXLygU6c+HBCYKT3gK72ce6Q95nH9KQd4S
	 pGDk3n0K4tg6ayF00zSwKOhg0Zk5QtRYF50kf+DiE+ixxQsV8WpttM7XRoxVwTa91oN4P
	 euSlV6oN0ijXVIjzCo9cx8UcIr1yI3iGMPGjsOmGgdGNAXDMmsfCmCP1VrjeSxDHsclXP
	 64Az1LvhD/fKF4zzBN4tQroHLBnQzAqoyDZ/i79wKGjp+JBm7K1voO4+BFbQmM7+bEw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796168238;
	bh=ojRsXFbQDld6CzjAXEnGAYs4d4O4tAXgsvL4g3hGkdc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wj8ambbIZn784lwCbCHRezR66PHuSuBKexXwbs3WfASZPoCx3IP1f+NBzJK5cdFe4
	 +Sg2vtM43eR/rlgaWjPVNkdUQAoKXvP4xd9WcvQO3r9+QPZj3OzExHUooHkuNhQQbd
	 nLbq4IAs6LsnsE3QpKt142I5CH+hDDZNgzDMMbN5PS0Fv9F+tVXChhubcJ8E3heRLL
	 WQR8mIDCoXNcBBAQtGHaHHzK47n8oH2xjIGPAwQGMJolSOiFwczbbWn5NHm74AMYHN
	 jXIvJJ41sgEZWJWRZy9qfYshGcL5Kn7lUbsIRlwTQe2h4QOnfIyXGcEsiPSfWBQEdw
	 9Q1OM/fnHMhzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1AB381F27;
	Tue,  1 Dec 2026 23:37:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E6CB2AFC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:37:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D8C1A6085A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:37:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cbAXEFQJvqYQ for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:37:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3A5D605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=FxzEFy7w
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E3A5D605F3
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:37:14 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-833e671ee9fso10505326a34.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 15:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796168233; x=1796773033;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ojRsXFbQDld6CzjAXEnGAYs4d4O4tAXgsvL4g3hGkdc=;
 b=FxzEFy7wgmO1dTMCDBA6wmGU0nyI/FRuGsaL5veJl7sF7NUrlRm8rSaTCAoFPduz1o
 OA+pAsDwqjxhYWqtQ+i1M+SCK0RLY/5+suPJDN1cG5qSv+zyV5iMH3hg01vdUax/5nJ9
 U9Bu69WbS+lMfkQJz+Q8SHChQeyI4la5Nk5nwfJs+n2No7qNPt86r9UwXOFvLQzQgUlB
 52acLHbIbiLMwLhfAJJcnp0+N+/Pyum0NfDXQQ2aRUVjRXkgxuJMOy8Ub2y/FWOczIVO
 wJ6+WKEEn9OeCTmsmKLF+QFJtMZd9qvFsvMZvMr4ZpuntFca+Yo5jyRUCctlCQperkL+
 lUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796168233; x=1796773033;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ojRsXFbQDld6CzjAXEnGAYs4d4O4tAXgsvL4g3hGkdc=;
 b=J1AriumAuw7ZVx+gH8cdHGOdHUZrB4Tje6UuTzS5GYXerKoULPuSa4ZLDtvL6Ao9Iy
 L8JDWQit5of4T9EsjwVH3GibHni2UWmecNk7fQyPsySArASjUuCCN+TTnhDSxhYfn7EL
 m33pxNWtzeYhVAQxhXU0cFUBtBqT+PGIL7VRsXvVEVYy3s08kie9hOxhciQ08xj16Wu4
 2D+eR5CdTH7IiSThm28iG8zHkn+KBbv+TACIy1OvEvJ6u/lXkTYK9jBXOPIiJX+juM5E
 o9uIdJhMXh3c9EjOMdYMi4nJc+MwacMWAP/hOUVgNsMuhtJaH+n5YBW83lObwvSg5EVa
 MfSg==
X-Gm-Message-State: APuU4Z9HG6uFvz+27lfORuu6hSVp+RYa/o7FUHiS6jFqxXypRz+DIGDv
 YjUTqrRVi5zth3XCcJ6uZh7j22s6MyXBY/P6fRe0sSVHw4BK29h5XSFWZ51MJjVEydi53ee4xcb
 jUbnX
X-Gm-Gg: AZFdTZfXiho1UXSaoLWLZuDujCtWiM4fi+Xzb7WtHXqBD47BWq42oqjbXV2T3WvZsGy
 8/k9/q85LfloYHGoTEhtZ7ZQ0dWnixOSHaqSFJ6FcGKPJGfqqtWPhyM+cSSAvMD3NZZwTNc2cQy
 SohHUy/wOXhXmB98zJeKnuJ6fLBtiyK46aTUy8jlnyT6le6bP9+DPYyb5H48QwthVrQ0icDeuLw
 Un5Idz+o+d6ZOcRjc8PXGKNrdGPuYmxPa3uhXuyw4enR36Q0fVmL8Wk2PkTqvD8JO32WVZiDyC3
 oOMh6f39Yi92sWsyBmnvwTBnxf/89MSmmGA6hbIKnGmP0Q05l40VMp6eRPOtlA12T4LiqRXum5E
 hEVQ7vilHooZkDkNd38TY6ifDeLDebKGqInBVuzNL3whXsYMAXRNHAQFhsqyiN1vom/fWEJ9fxb
 93sJvBZgsXDEUqGw2Aj9oo+iw80bf6ysf85z1tdvY52biH8g+/PiH5OuowFB+j4n7tL2rPWTJSX
 XqKgeu9fNA0q5t51bXZvxUDxyfD7ZCwjLKDfHcTpW8TzUKvLU4TC61F8wBvpFELAw8Co1JHjJ9W
 VbShAkovdXf3lZP0I2+KNufnOFTUbfzI
X-Received: by 2002:a05:6830:2302:b0:862:c4ae:7fea with SMTP id
 46e09a7af769-863157d4ebfmr37413674a34.17.1796168233608; 
 Tue, 01 Dec 2026 15:37:13 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8631670c44dsm26743918a34.0.2026.12.01.15.37.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:37:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] binman: nxp_imxcst: support PKCS#11 URIs with
 percent-encoding
From: David Lechner <dlechner@baylibre.com>
To: Sergio Prado <sergio.prado@e-labworks.com>
Cc: u-boot@lists.u-boot-project.org, sjg@chromium.org, 
 alpernebiyasak@gmail.com, festevam@gmail.com, sbabic@nabladev.com, 
 uboot-imx@nxp.com, marex@nabladev.com, jeremie.dautheribes@bootlin.com, 
 trini@konsulko.com
In-Reply-To: <20261117093953.3812080-1-sergio.prado@e-labworks.com>
References: <20261117093953.3812080-1-sergio.prado@e-labworks.com>
Date: Tue, 01 Dec 2026 17:37:01 -0600
Message-Id: <179616822189.3054856.3006899613153673868.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1119; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=gP9+BwSBMJ71Q9suJ1JiXQNZSzz5PHnWjG67YAzI8ag=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrD1og+jabqHDh9z6RCHj/hpPyxeTnDJpSLLnNr
 DpuaY1PLlSJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw9aIBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AR+wH/jsmh1KkGzQWGBv+HcDHufbpz2D83Pr4dJpUagb
 6EADZBMg3AJ/WOgz60sX+rVMROKr9pq3vk4psWYpKp8er7B7QRYAx/BgHc15BPUWlfEprEtITlA
 h2UESGYm9O7ml6ZUDLrFog1n7X7EjW3muZ4g/xQYrJD/6fp578go9L2sAO0HW7azKGLbz1tP5wE
 w47sLv/EzoXS+ikldlrT72AJyEUA5+0m1eLAf+6FJzhj6pxdhD49AcU+55wSGxQ3G8OQwVJzV3q
 /XQFiXOg2M8hxDdCJHnBg9HtDAyUp4fH9McHYVnwHueh/FFPeOmj9yelw1b6PF0C05hPxGzFfOz
 mcwk=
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The CST configuration file is generated with configparser, using the
> default basic interpolation. Setting a value that contains a '%' not
> followed by '%' or '(' raises a ValueError, so signing fails when a key
> is given as a PKCS#11 URI with percent-encoded characters, which is
> common since token and object labels often contain spaces (e.g.
> "pkcs11:token=my%20token").
> 
> The values written to the CST configuration file never use
> interpolation, so disable it. This applies to both the i.MX8M and the
> i.MX93 etypes, which share the configuration code.
> 
> Add a test to check that percent-encoded PKCS#11 URIs given as keys are
> written unchanged to the CST configuration file.
> 
> Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
> ---

Hi Fabio,

I recently volunteered to look after binman [1], so happy to pick this patch
up, otherwise you can take it through NXP.

[1]: https://lore.kernel.org/u-boot/20261130-binman-maintainer-v1-1-dfc7df20971c@baylibre.com/

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
