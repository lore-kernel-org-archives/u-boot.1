Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C099606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 18:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n9taq6H3;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GStq86ff
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B8FC86728;
	Thu,  3 Dec 2026 18:05:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 72b0EJ497xJf; Thu,  3 Dec 2026 18:05:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 37A12866EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796321157;
	b=nccgKGRJbXdFBA0r5CfJ1KWzTTjiBGNCW5D1uXLRU2FrTZBc9M9kicKCHPalLjlNnfmg
	 knyKk4quhrOqX2uLdkvVX9JuaaNTxvSVGKW/xiVJd4XX9Z5JeU85k4Vj4bIjZ5qjsTlpx
	 /LhJrpdnYDhBEH+cHBtqFGnIxgSGqNzTWfzeilJNB1Lv3tjhy/ErMUPeN8C/DRoman+OP
	 iyy9rZdgcPxqQQOVpVUIphKiVgcnYvNsSMGz4HMnDwvEXsiCNzKBRHaequeSv4FNP9WyM
	 onRWug/oQFZZgVRf2kwQiidS8Riy1R7Wd4CSN6LhDB54jatLZDqcZisuKHEoJ+9argg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796321157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Zna0UC+m/cR8LLmbt+/n7/qV1uejQ7LmLTxpsSdvKLY=;
	b=HRqW5RqVbQIcBD84kU0yiVia82tGX7PtYAPri9eprDgWeU0xrtvqzduU/0/Dlp07SamU
	 TkkYvWO9xRtjUFGOrit1SVPR0PSMveAdUN1Sq3wGqZK93M4DNBEBXMa9sRUnemwxuawT+
	 VDoS3MJfsX9mqLfqYJfmoY+lZEc2N5x7AcvsauJVEmwIr2Fr+X5IralUY/RqY/S4frNNQ
	 aFDxvtD3M1QHIfaqOu4ylAkFVgeNQMm4NsbqnbF7t3oL7OWQ86t8rg0YqiOIkfRrk8uAS
	 NXv97X41rdhnBNTzzjzL6+ZQb0AmU/WkARSVxHDTGMrPtl7i0XstYZDdrAzeJrAbJpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796321157;
	bh=Zna0UC+m/cR8LLmbt+/n7/qV1uejQ7LmLTxpsSdvKLY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n9taq6H3LNn+tw+RVvJRIgFoqbHocv9/u+0IVu5AlFn3nfjLeqsfzuF16i0NmtzKc
	 xOvKrgrRZmMUzGpZs46Bs23KaJEgKC5UOv9qvaT0+liBrW9qhKCxa1MoYLCS59UpOi
	 aIsXC8Ge1p0heGwhsf0J1vBSXIizDMWA1lm6vIkAnIF/YyEHX9NemOPDW5UWbMKpHJ
	 ABraj1n1B+gPd3+nyuB93Vwd4uJ0vwVPOr7wUvo5bKJmOGV0JV0GU78oW66U5bExEU
	 1kepQqOSccu0sb53Bu+hf/CQlA6gxUoY/AOtexwvpuiuU7eOTgCtAl9t9F+EH6Djpn
	 p/XLbnTMyU6MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 37A12866EA;
	Thu,  3 Dec 2026 18:05:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C31749C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C1494407D8
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fhEpTMq996Q3 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 18:05:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE4FC406C1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=GStq86ff
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EE4FC406C1
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:47 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so89076f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 10:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796321145; x=1796925945;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Zna0UC+m/cR8LLmbt+/n7/qV1uejQ7LmLTxpsSdvKLY=;
 b=GStq86ff7aJ41cz4o1LsLTzztLggx7UG/TZpXEVq++Xtsbt8HegRsyU/mZbNj9bO8D
 igj/8aTcJVCWCFMJAgpWpl9s2GBvtZd29rxnbEGzuGhnFMlrLDlsM04tkOAe07Dn17sn
 hW/ziWQ13JvHtstyTakkaMaj9pTxXQ8KVevhTfWtIOZSOkqG/4/lJSQp6Fmphpdd1kt7
 Uyv3VDdLHD0wNdwmqYzMpQAFsz2Z4Cf/oYfma9XToDZEE1i4JJMw/lbDHoaGAA/1caCz
 sqtKBdJeBVj4CshHNGEVHu6iiUcBXaEz/0NamliUgYdHk7VvlYSSvJQrWTfwYDIIogTQ
 Pt8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321145; x=1796925945;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zna0UC+m/cR8LLmbt+/n7/qV1uejQ7LmLTxpsSdvKLY=;
 b=uP+vfXM8jiZK0QBONKClwONrBKIBchWTsar+ZC7PmzoqsKFHrY1aV8oPCmmjna46Ke
 vDSU370Psa4Uf3vLMspOPpsYBgnyQi9ryb+fXOSDMJv7qT8tSkCXx/OR6S3D5ty3/M6d
 wVne+NecsRYmaWJFx4xyzyywMeRBE+woHHic8b226f4KtPIiUbhZWbTWOkllmar785zs
 avFhMB+XjgjUksEhiglAoVjabljV6LXBlHvLVeGvEfIQTxm7QHXs5Pdm/K9vCGQorOjy
 rFzMfPWUQQMbwWr8ZXwmArf8zkkm02//R82sIglJgHQoK353VidoFcrPKUVsdxRsxa8B
 6HxA==
X-Gm-Message-State: APuU4Z+ILiwiR7XI0flCM01+ZD7OjslLAnkFLyIN1aQNBMHEORwk3fst
 xalko8aDEYE2T8klI7d70/nwMELa7smONGRl9K80bvXV2nkimtyIo8p7AHWuPbT2AA4=
X-Gm-Gg: AZFdTZdOoJeL4Yqg0PzDfLU39rXESXdOZV7qDOhpkK2WJefkA7b/hhWXX6vG0jb9Nn8
 OKDtSgj4rCckvuatYy+GYD6KSD9CdeDm2QUpEkXruAasM9l5J6mkJ6xfQ0nseuyhnW6q7li3msb
 6nxQWLrXCp1KDistE8pzYpNu9LPcqSREigg0rIrkiDU+xY/YbK8xSi73XmBJ7xl2CUlzCnRiq3q
 bkzFAjbW2GeI24kDWFCKOZqBtpkWkrSnsrJvVKsz7GoeJIHURWtRKq90zAFf4jid/4rWdu+oknn
 qFalbeEhBg0riYzEZ7YmnGjsHe70metS/fFEV84hfFwdy+SlL3moFnWf7stf0T7agNrn2Uh8mqX
 +XMHi0N9YMLg5lpkKu+EA+LskVTYQhgkEfz9S1JW0vKNkc/eIn5RAuvMb3qKWE4BhR8DCb7kj/O
 gq6fkhWLg+125gK/D0gFBHPYjkmmJFlydtDOUuIzB7hYej3MALOixDC7khrEZpiAbbp7ZQ6oNUO
 zv3kEq8RXKbvOZkRlmRpNAarqApa/UtoEQgL5oExWWPR6C+zR9eV4Q854xfis7gQv0yzkrCt9Zd
 RIlDNpNyEP+zaEFogIHJ8+reiqrEfRXUsIOOQD1DVZ8bYK9bobA=
X-Received: by 2002:a05:6000:40c8:b0:4d1:5adb:9252 with SMTP id
 ffacd0b85a97d-4d15adb94b0mr988989f8f.48.1796321145361; 
 Thu, 03 Dec 2026 10:05:45 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0b0esm638098f8f.6.2026.12.03.10.05.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:05:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 5/5] doc: spacemit: k3: Add SPL build instructions
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Udit Kumar <u-kumar1@ti.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261203-k3-ddr-v2-5-44ee34164537@pigmoral.tech>
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
 <20261203-k3-ddr-v2-5-44ee34164537@pigmoral.tech>
Date: Thu, 03 Dec 2026 19:05:33 +0100
Message-Id: <179632113398.1655575.162298988548164964.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796321137; l=397;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=q4ylPDoCznQ/Fvuij0uE9TJmlqxkKGUVyOAnbCBlsyk=;
 b=dg9f3jZewM+p35BtMcQQ03XKrPmzaJzdbSJ8c1uORQKGjIpuHqAMUg5bY7TplGS4QCOiwi6S+
 rcR1ZPUMCWpBAe3XxHBvcor87EJPULQmXa3wZgI8a8nZOSLxFHMmc9h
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 14:26:34 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> Document how to obtain the DDR firmware required to generate
> spl/u-boot-spl-mkimage.bin.
> 
> Also switch the OpenSBI repository URL to upstream, which now includes
> K3 support.
> 
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
