Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47108606A327
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 23:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OAMZnFT2;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=F02iPVgA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D02E40E93;
	Wed, 16 Dec 2026 23:22:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wSvJ8k6sboNU; Wed, 16 Dec 2026 23:22:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5BBCE40EB4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797463356;
	b=HW9RXNF/U/edM4yX0dST7bqeFbSduYb33J4etT10jtXLuX/VUhe3oiR5dx4G0vPySp0b
	 pk8xha5annEqtiOdV8r1TDbDiKz421QBHP7DAsWaJLBHaWKc43U7WHx6FqW6FoFwvAy6U
	 JHhHs+xTFNu3Y6uOnXHm+9e4vqK+8FJrfXBddrSx7v8ifl4B5xFYRu+Hh3IDDqkdMPffT
	 ne4KvRWf4EDoRyoDkzcB0yqE7cYmgMQ4VnpLY5HIG5JAWjEWTJPKjx5CPNe3KJC4aO0RE
	 gdIBeAybStJjQ/ASvM80nDRCcnWWUniTLTPHVVR5kcII8xUpdbduTLxDI9ZNSFKkW1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797463356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UqcRzZfHCfF7Ry5p8ARoDTmTb8b83o9/+badfzVIGU8=;
	b=SJyy8nwH1jZPlJs2cBnRNfQ5AcnovVLvc6lp0Y8p2zLm59pCw/rXuI/yjcJFLKdf53q/
	 U8obSVDDr0GIipIQGxjFNrJfmJpK5CAK+TJRDoOXmPty+/BLW6IqqAXo8nrXchNP7V1nO
	 Of38DpfFVR54Cjsja1KuK6Ys+wzmZKZlWUXCb0t5Rmb524NOIbT+vT4ydiFLWQT5spgE8
	 JqccVsFF9GpysnajSvdikUmoRIHSKZoH2Dg9EI3WHGyUMMQAmel/kFFhLh0uq6jYAnyXP
	 TH5VljRF4R610dMxiJ+7YMh5+HI3OajlsKN9baBW1bTe5YYpX9VqNePhCFpXsOzxb4A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797463356;
	bh=UqcRzZfHCfF7Ry5p8ARoDTmTb8b83o9/+badfzVIGU8=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OAMZnFT2ZpC+AslOPyytZXB5ESPpgA8Po590eIMuCTgydB3LQ487w63sLPX0NJzns
	 vO23ivPhnWgqo7HrKYoOJPVhkkIIDtvytkGj5RFWSqlF7wUA4IMqdXHkkQslIfZ7d0
	 atd4P++M+++h+j5oTHvDmisGBoGG4mFJgJT8y2z4HBx8cP9fqDyRVH0T4V1Tb0uzlU
	 Z+hS0cAo80O31AHx77W9Crio2mrgN4nNhL2RhFWKC4zGNbesZrWOwFSogPD4vYuqYg
	 Xa6/dn1zNTynF1SP8aC3glvmd/gbL+p8zezV6EMv1YAhhzD2bi1gEHJbwoeCM2DO1+
	 L+sW7R5Q23vpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BBCE40EB4;
	Wed, 16 Dec 2026 23:22:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F7DA1837
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 403D58124F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zKcpMvLC9DQF for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:22:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 929EB81223
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=F02iPVgA
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 929EB81223
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:31 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-71ad5f20016so130614eaf.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797463351; x=1798068151;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UqcRzZfHCfF7Ry5p8ARoDTmTb8b83o9/+badfzVIGU8=;
 b=F02iPVgAEstfoZ+w4LC3Ez76ZcScVizSDJiXbAvdgY+CZ81YuoLk4ytaJdWUImkguQ
 rGXt2HM3PBjrBiLh4LXZzCodybfeLQ3avuT7SLiFOt/VALVfdqox7oesn1Jvr09ahblU
 4ZxA0zN1y0bomV2BnCsDzSepyUukig57gzfo0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463351; x=1798068151;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UqcRzZfHCfF7Ry5p8ARoDTmTb8b83o9/+badfzVIGU8=;
 b=McB0cES2Jf4wndTtsMygCqs7/nXZ2SzwNOmZqCcp+zkpM/hEk9lAdxPsswMIfHkA6r
 SOO91KmyPdh8kyId4kWwEY4w8D58gTsg2gmMqjiekv99DrmT90ag7Ut0fv5YfjU290bE
 dss1ZVHUxjGE3gm9hwt+6FapR+PWf4WSjBy+TflmuOeC4mEbYUnHX8guDNzjDO/YwTX0
 4wY+SpFRDkmlmU7IsDromqexuQO3riL1s9yXTLm866qBS+L/rSz0r5iGBHEb72A3jnsf
 PiXz6I1C+Lvk84u3xPvt0FsrIELKExSqF8kvi1S9xdrWsk/P1R7ZAFlJU/bGLU2+OANm
 xpWQ==
X-Gm-Message-State: AB4q+uGTXX2i9U3til2gx2bYxS1UkrNiefyk6esV6LciEnfRbRJoP02R
 ZjFV8HcP8ILQQIF3q1b6FQBH+nn8sxqdqGfC2senJnA3m7kppz7vZEvaXAPXYc2bmi6zVP3wdUo
 R6b4hwwlOwUne
X-Gm-Gg: AZFdTZeZ+HdMtrEshePQte/C8Kt4jAZ3+GlcJaqMkbS8BeHeZ0aiwrWEbQ6kuTTDpnF
 kkqU3YX0zP8RxsA9aPUEZwD22TmFFV+2cu4OKAx4o8Kj8sHU85nbHNEuzgo2CBTCW2g0Diqmeb+
 dkNfQs+PUQ4Aeth3JJYbMPEnJUW8ovL9dYbqxdv7kS2Y9rsz9qg9ndW91eV1j5bcuM+7sKJl1Sd
 AJBPau+bvOs4OjJGlahW/IVyFI3XSVpOibUzItlYCuJ92zXBY+6ZiDoZcigHguOMaOS+q7v34m2
 hgyf4g064+w/8iL7D5yPr+gokDwzjCiu930JJgaao9DdocYJXFWkh+yp4RjVTJFz4TyQpKsZuAP
 PHY9IA3o50a8AW40DrirLl3eeSbf+L7vzwNijpNYjaCOFvWpWZlNcBF7hYlXwkYff/CKU4UZHzi
 DSQmxpmTkWvtNpLjYIMsgcD6n7D05rYfKiaKMapQooPcKBrSo4bZAPyJ2+mju39V/woFWCwOJZA
 Y3TbsTmVs7SmiX1dLVLuTQiFKYwteRTb2UzhgWJ55HvPQtkVlsZDsnyDUlVKUr7tdanZZfpkQo+
 8/trA6sAX2pbzzG907ds1Rhm4EO822YGcIB/QtbFB7q/sw+3zUrK9e5HjgRLKlqj+bvx3BkXQJi
 VZhYNInvOGJm37scyz+/YX3Eqjjsr6E4DcOJfNPVgSJC5mvHiac5yiZ3dzpkXPYeY3vrNlPpABG
 a8SzwbwgpCEVdYv8uqjXMT0ndKmmzeJYg4+ZmjGFWgxrdxYxtDJ5QO45535KgCN7K/4xok+VioK
 Y7h
X-Received: by 2002:a4a:dcda:0:b0:71b:3f6d:6149 with SMTP id
 006d021491bc7-725d974555cmr64269eaf.62.1797463351098; 
 Wed, 16 Dec 2026 15:22:31 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961a2b50sm7267938a34.14.2026.12.16.15.22.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:22:30 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Stefan Hansson <newbyte@postmarketos.org>,
 Stephan Gerhold <stephan.gerhold@linaro.org>,
 Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] arm: stemmy: Recognize legacy Janice and Codina machine
 IDs
Date: Wed, 16 Dec 2026 17:22:24 -0600
Message-ID: <179746147004.938081.695913052086279811.b4-ty@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123-ux500-secondary-bootloader-ids-v1-1-a90bd12873cb@kernel.org>
References: <20261123-ux500-secondary-bootloader-ids-v1-1-a90bd12873cb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 22:17:42 +0100, Linus Walleij wrote:

> The stock Samsung secondary bootloader on Janice
> passes machine ID 3294, Codina has similarly ID 3297.
> 
> Some of the secondary IDs are already supported but apparently
> I missed some.
> 
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] arm: stemmy: Recognize legacy Janice and Codina machine IDs
      commit: 5124b7df35e78542a42d7446e89192a95506f74d
-- 
Tom

