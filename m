Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43275606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yXcxOa7z;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ADdwOvNV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E00580C5D;
	Tue, 15 Dec 2026 15:17:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R-lItAw3n_x8; Tue, 15 Dec 2026 15:17:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6437380C3F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347850;
	b=KwEBgQ0L++Rz5QXSnWIqnGUuJb+uAY+vCVesH/MyrHyaDLwI1F2BOWqXnaZo6i3R+4BG
	 cJfPvzuvBlMyfjpKw26JesM7EY4TbhSBEYNL/vR4zb/jMeAGjyf3vn3M6NI8KXNXAH1c+
	 PrScsrVLDW53asPjcJ3wzRKcbJmoy+MdpJkWFenfkxjAT5X5AO5Z8rk9skJ3UJBdFr6IJ
	 HmO2MwkBM4jZVGN7/HGrcaiXMb2CYL+dfYFXNbFf9U9CX04FsfSEmZOVrmzMeouMi441m
	 gWqc2q/9bWhfPET6XwYG8XvTgJRRCjZDsQ9eO7q+AHG1X5lTmVj2jfHxifz1TVrRemg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347850;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2IZIBQ/1uL6+9fOOFMPx6I0qfTveDOGyar76B7+tlH8=;
	b=dGJS3h3wfWsYUoQ83gczdtGVaD9u/x9X1igV46+MqchfW4/UQYkQcTKvWMuCjaEpQDga
	 EvQ51/DYaZjntJBGQzK0U17ZtjLOWrgEUDycCoTvWEXJpvxc5WNiOUHtviIDBGDIrIEnZ
	 SBxLpf4xK6Pzmw9LKduqgyHkOxyovjsE6b9l+qKBhrMIp4yWv6GF1fatrnps7MWYgG4K3
	 gOT+U9QFnxsOqzPK+uxWjdDDjE1kfgc/A3TeUH0dwVM/v6pBHyv6/VqgM6gNJ1fbB/ILc
	 wv/2jH1qUUTc10NPYiz7qJwlcnkCn1U9S65g0NDtNyr6bkHm2v0LosiKomBw4tDfKLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ADdwOvNV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797347850;
	bh=2IZIBQ/1uL6+9fOOFMPx6I0qfTveDOGyar76B7+tlH8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yXcxOa7zoNMfQuax2S6H3V6C604YTegOFMcSqfeGqCiObPWMF0kpu6yiv02duJMtG
	 +btTJjoxEz9Uk38YjBisDwtbgCbMVxQVz76gyn7DXzg8nzRdfNrjZb6fxSzCDqnwzJ
	 caelojOJul7ob23Tn9hM6AATjH1CreoqNc6fG9luDYRPbyrUNsocqEcMR/sBuucaCr
	 ED3zgdFg70fferzGd98WZTmLjAcli9CrfjClYCM0aEYJj4rZhpyJr0xTrqFMVhKuKn
	 TcKuiaJpgar15UUUJvnQR/c+ze+dNcO4RKYutP/mAAWYl68TuUJhBuNss2L1voXbnK
	 FTtrXqCc6V1tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6437380C3F;
	Tue, 15 Dec 2026 15:17:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8074813C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:17:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6655B80C3F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:17:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QmhM2fIvrWF1 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:17:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B21E780C38
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ADdwOvNV
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B21E780C38
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:17:27 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-4ab8cb2a6e4so532903b6e.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797347846; x=1797952646;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2IZIBQ/1uL6+9fOOFMPx6I0qfTveDOGyar76B7+tlH8=;
 b=ADdwOvNVdZAgxay5itjmRxBu15CUCfuHkOUeMt8nVu0oS9MT7xa+oYaGnGLmJ3GZqb
 maC5Gq7vJXmLnxieotzy/2HqJcVq/j0Si4SHaR1MZiZzGV7i5eTVuhGApFgYMauxBAkW
 djBEMQlLXUcGhgTS6g2CX0SBfwARz6yxrT4E6NseeJz6iQtxIT0oThtRRkFROSyhYZk2
 81XVToynG4gjSBAWBIqktXzoDXnyRoHYSTH/Pfp2tHTV0vIpC23mr01+lXCD0Z2KCGGQ
 S4A+/SNZmSgrWHBVPRw+lezRpaiN1bAf8JQjnjkfQaxh4hgOV0wDBNm8+lwiSW9degJg
 qC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347846; x=1797952646;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2IZIBQ/1uL6+9fOOFMPx6I0qfTveDOGyar76B7+tlH8=;
 b=kQEdPgMQ2oBBxa3u1s8QfjVBL5dNDFz0ef8jAFZCcfVXOJFJ/0fQ52R4qEHrjb6t3i
 F6NvUJvW3OX4cqMkFhdxJNAA7DlDDORuU8+iS2GvAQvbXATZe4WXigOacgC4WK40t3bM
 g7JPtqJ46TBNM+OFvabL5qUegS3nwG65aHhRmY3f336bQG2fu/joZyJOFuNIl1ZrrcsX
 XcAHdrRbbQHDMjhQ8DxVOZwMu4rlz+vcj1QA3z/vDmh12dGKEoZ0O7LrZOF9gfaJjMvz
 j2GOPYxcY+pEXC9f2V4uAABU4Ea3Ne9foSz/I0wI91zbavP4UgxtMT6X8k4vxDzq9gYo
 qFQA==
X-Gm-Message-State: APuU4Z+vmh56L8wAwB6GTi1J1zvIh29T7KS+t381rZ19P0b7jC3blk3P
 M77UQGVfJdQ/OCRtuNNZYbe8TvMRIXRAR/Tdl7OO4BgRl4rI+ji10ft7gGxgb1Lwzdw=
X-Gm-Gg: AZFdTZfsRbZa6+crwX7MMq44Xwr1h6WQDzlliQeEuR0bZrMaDWvI6dSj7/mfXXCh6Yb
 XlD5bTn863fBrs5vL0qFQ61buAgAkvYPqxS933fRXPjXIsBpEwETsUQOMktklLAdwPHnWOBKXOS
 BDEFi128lt8lz2HPME2BNNbmVnEdAoAsRWMfrIZTCobUD8lTUGgFMFpcOnITARpOd9FMc/LMGDX
 vygqc4hsMO1MQusKNWmGdM5OcFuGXZzoNyNWBawIZOh9Qw7dB65OCfiWfXBRe7DzQJdfwrLOQOc
 enu+AkdLFXG0EHtsv4c/keWiJMe7uQi54/YtF1QxaN1JUkf4LYVD/gqBBmwOY+LgLIl7zIIFcgx
 l+JXoiaPfK/U5I+u2yhob5PzRfHAi4GwrKJZq4K5vCRJAA+ebqPrkFQMpCA2p3eYWHYtMntc5ZW
 o/DIKAz69wtweWeVimTRikNq0+ONTUkKY4No2wHrVqqwJw2Ni6KCPwpcPfX77RTVFgmTOtiT95G
 FxMdp3g1eCgJ3tA2Z1VbqRIF1VGybp8oinO30yfx8HeQ4cBnCmUDcIUGIU57AWfPcuhiQ0a66XV
 FPKHucfcYf979ImJjmxIyJ0PwnMzcCQIBh5mHw4hggEMzwpCyLcDqbJJ0cFxaXflPPd+zousWqF
 7
X-Received: by 2002:a05:6808:c1ba:b0:4b9:a8ac:479 with SMTP id
 5614622812f47-580407bb21amr1949489b6e.23.1797347846254; 
 Tue, 15 Dec 2026 07:17:26 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc20f3e3sm1682997fac.14.2026.12.15.07.17.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:17:25 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: Tom Rini <trini@konsulko.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261130-binman-maintainer-v1-1-dfc7df20971c@baylibre.com>
References: <20261130-binman-maintainer-v1-1-dfc7df20971c@baylibre.com>
Subject: Re: [PATCH] MAINTAINERS: Add David as a binman maintainer
Message-Id: <179734783631.353028.16572967967433550794.b4-ty@b4>
Date: Tue, 15 Dec 2026 09:17:16 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=318; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=wnNQTFMGPdXLNQfgrHCgTVHu0f/OndGq4Fgk+wtr3ZA=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrIVn+i+oOERbg/yjhfJsM0fj/BluL48XVi/sTy
 jVns3z59BaJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayFZ/hYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A10kIAJuYnj+f1jumjMLkReFO2COMxCy8EhFeJP1Vs0L
 A0H13cNX1HA6ZHBUDhwfTbpQG4tD6s6EXP+f2Wkw57/TqaGxV7/lsnh9z8PIpDYb6bhcgQbQivl
 FRNUL//7cNsl1K6MWhVgn2APT58sKsjvSBzIiuETWKl+mmkzRGf7RnEul910INARbOoAcHLLrwh
 dG6LUvjcPfRuCbQ3s92jDL4eqCdgKqNjL5WiUMuJFbMMKZgnxy+xIgytLgf6u7Nnk8TylwcukLP
 YDyqf/IqCkL+/Z+OAYPYpJXlX+J+tPTiAr53Dfv6at+8jMfI7qsAvWWzSy1Rk1ty9hHMA27sS+c
 U7g8=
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 17:23:24 -0600, David Lechner wrote:
> MAINTAINERS: Add David as a binman maintainer

Applied to binman-for-next, thanks!

[1/1] MAINTAINERS: Add David as a binman maintainer
      commit: c5528dff1411d69bffab300f5e25d5f1fcb8c812

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

