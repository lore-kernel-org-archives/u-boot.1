Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED524606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vO6e97kz;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=eDzvQr2t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CB6CA60707;
	Sat, 19 Dec 2026 14:50:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TVUWLrwGoXmH; Sat, 19 Dec 2026 14:50:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32A5160714
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691856;
	b=W0F5Xyonc2GD6be3cU7LIRI7RpM4VAsR6J9sLS+WDSUmRewNpK7y218Bzg5SdbS/vrBz
	 kXN795//5jlhciMJOIVWqRi1f7N8pYSArgMNj40lBHX1S1jb8YLI0e6HkHPule77wd1Gp
	 DefwTN82fKpJ24XMjgYKAq347WE1R36kl2LhIsw/cDIsS/pAneSuyjYlCxkrQuiy0lj84
	 QKhBhnWGofmTpMGDwgzHhc2hedD/msWVi5PiYIpV7L0z0M0PAvzRHH65zNdLI4RT3FaNr
	 VeY79gTxDkuYW0/fTUMzwCu754Fzr4hzoudhq9dJOUW76TS4i2hLUmUyE2dhPe5LH5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691856;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=eOMN/2wCI4eqwPkvseO58CxqGRHhTfDcle5nU8N8wgQ=;
	b=W+y9hCzWmij2/naHtzjQty1JW0Pi42ozqovOgg25fb87Ny5dub4W1tVAosEKA+Bi2cz0
	 qno1PRai9JFv8S1rfwJSa/C9cjSthRxCnjkY3bCNx5qynHZSZlmaxv8pmXVhb+K+I9FsV
	 SGqYp7xubVmMAxYxbtlW5uXbZ6FCl8JjxmYBhLKDNhtPbCHa689dYAqi4ImWTO4lrfQlv
	 AnUFshhfMHgDPZWaKyQvKUBKcPKnqt9Zb4N9YbuSbvMeOXTgIRJ/yEqabm90uW1ncVVVD
	 CjoaL7fadSLz0sCit2DgFkrAani+WmGP2k1EBkUsU3/Otjp0iJy7G5cWhRTOs+1H2wg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=eDzvQr2t;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797691856;
	bh=eOMN/2wCI4eqwPkvseO58CxqGRHhTfDcle5nU8N8wgQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vO6e97kz5kw4t0ZRE+9o+uZ+99WK+SuXxTK4ez7YFGCapPmCRMy01ehEyNnmzsWi6
	 w6jmZhZHyXAOIUEeW31/4MdZvGTdQv7NWA8pHuRbRuN6lotO5P5ZKQ+4q5sE+qsLDP
	 4YbR4n8EHE4LaCaktzBkSl9ZPr8s/xIQ3Qj29H8ZXW0Oa60yczIdQ/1DZ0xIccRdXz
	 x15k3Et5sJba1nn4t3WxAAygtUxIZME4tOIU1e1FwdP4MYX9tM++yh3Sc6GjyG9Wtr
	 0LLsGJaiK+ePVJbvnwOfqNpCIDvVtyW3/qYCa4gLLxDswpNCQ9+BP6PCTOOTZgIwfJ
	 kRX1y0GYM+Uew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32A5160714;
	Sat, 19 Dec 2026 14:50:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D5B1D6C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BBA0D60667
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7XhtlKIev842 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:50:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E215260662
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::230; helo=mail-oi1-x230.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=eDzvQr2t
Received: from mail-oi1-x230.google.com (mail-oi1-x230.google.com
 [IPv6:2607:f8b0:4864:20::230])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E215260662
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:39 +0000 (UTC)
Received: by mail-oi1-x230.google.com with SMTP id
 5614622812f47-4e4a4d77e5bso992672b6e.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797691838; x=1798296638;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eOMN/2wCI4eqwPkvseO58CxqGRHhTfDcle5nU8N8wgQ=;
 b=eDzvQr2tBDSq6AyS495m31UHHIsYbw0L9u2qkNLS0dMjDOUy62ZpNdqlz3ywFWapeR
 sS9wl04XAAY+E2YGIbl6wjiF3++jagLHbryuEZTnxCN548R/AKgPt2AwIdNAl9LReDqt
 xLZPMO23wDBp29hbPJkbbzyO/QON/oDF/XqVU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691838; x=1798296638;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eOMN/2wCI4eqwPkvseO58CxqGRHhTfDcle5nU8N8wgQ=;
 b=se64HAjTjAzHPLi+d1vDBl0cWFQpOa5hBVKXURqQwOQNxZfDV+MgBBtm1PFe6ZV2gA
 nq1LgpzJmD0plT8JpZN5A9W+8LVMnL+ZxGgk4xpa+Y2cQFx+ymIWdZqvRzhrioJrXQQU
 qxYqolDOMR5kpl0uG6trbmUhuaq51eBbN3fHQJurhEOsPlPPakQ8hCP40Kdn9k/SvfYp
 XZTq56SqYRE1dBiBWy9N2j6QycDJIpJAHJ+q049DkiNqsgXA35IGi6jgzsvQpcadJmGH
 D6QVzsVCKKmGbRgWmwNOLWnza5UiMru8VwNzMezNIZtVgRYpkvYBbCTvmlReOqahJy5m
 ul/A==
X-Gm-Message-State: AB4q+uE5A9wtcNxceIVj1pAnYE9sbMwUNm2Oad2kEWWULeQUMe0rBv9S
 xr3yRbykjHsqmSfFAsQTD+JOVP5kEyN+2J2crZmiHNPVLY7cqdU862qxQUhFajmkbYw=
X-Gm-Gg: AZFdTZdMJhriFvHELwq+CG84g65ZogF0pk57Ku0qF//W+Qn+/h08e0SROf8TbXHzYj2
 Ijgs+9E3t/ribN0ZAbcZENapDt5vBanNw4KcPT0eZB/gObcCftGXKgiyFFuq1zBZfrizUNsEvb2
 LKQD4JcmJORm0qLPiYNPv1erNPl+BlcZOaAzpiz5mO0geibWsQ9DEOI24sFoRojpbZOQIbwGooE
 0d0faapOVuXqcaEqMlQMU94jsPdKPbFQCCaH1a+aRZcEHU+IJHC0259Sfz+LzQGJ0tFp5lFHU0s
 uaTeN/oeqZRrqMEdyWDuwnTFl08jX1PHESLs7PMfL/x/Q6JhM6D2GF8xdZ/8knzUJMRrjmDauOd
 dYZrgufIqN50A1YVDV4XzbiBqxrW261uxHj4nUe1Wl11rzzvBLVngAfez5oToXs8uy5mCgPPtu+
 iO3Uvv7K50NIKT+EOVh/DQoUpBJpxr0d+ISnHedAgcuUN3ylb8ZfwuAjIIRkx0Fubp9yvaSTJP0
 UU882IQZHFfAXXQeE+WvImK5lPyblYRhCI6+5afFTQWjICasJ53EICVUmfdEjDmYIv9iQh+lfEK
 EFuMBrqn1MXTMi1Y9SIluRsONzgGP8jvWZBDc8BWY4PbvYUdbhjTIqfqr4MmsyOZSTI7kABfOJn
 1euf9hY88xeFhxEEBuSS1Zshdy9mR3Ydz11UUrbPy3heZ0OQEglelHwu6AkcKAAPbE2VymtyAis
 0DInXuEYaxGwkdDY6/VBjYC9B2+YGa0r1SIQZu
X-Received: by 2002:a05:6808:23d6:b0:4b8:46e3:e221 with SMTP id
 5614622812f47-585422c58d5mr1030976b6e.13.1797691838656; 
 Sat, 19 Dec 2026 06:50:38 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm1323205b6e.8.2026.12.19.06.50.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:50:38 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Bart Van Assche <bvanassche@acm.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stanley Chu <yschu@nuvoton.com>, Jim Liu <JJLIU0@nuvoton.com>, 
 Jim Liu <jim.t90615@gmail.com>
In-Reply-To: <20261128170217.3127962-1-bvanassche@acm.org>
References: <20261128170217.3127962-1-bvanassche@acm.org>
Subject: Re: [PATCH] arm: npcm7xx: Enable Cortex-A9 errata 845369 and
 794072
Message-Id: <179769183772.2134190.3206526268266113481.b4-ty@konsulko.com>
Date: Sat, 19 Dec 2026 08:50:37 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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

On Sat, 28 Nov 2026 09:02:17 -0800, Bart Van Assche wrote:

> Analysis of NPCM730 kernel crashes shows that ARM Cortex-A9 Erratum
> 845369 applies to the NPCM730 SoC and the rest of the Cortex-A9 r4p1
> NPCM7xx family, as does Erratum 794072.
> 
> Select CONFIG_ARM_ERRATA_845369 and CONFIG_ARM_ERRATA_794072 for
> ARCH_NPCM7xx so cpu_init_cp15 sets bits 22 and 4 in the Cortex-A9 CP15
> diagnostic control register (c15, c0, 1) on CPU 0 before enabling the
> D-cache and the MMU:
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] arm: npcm7xx: Enable Cortex-A9 errata 845369 and 794072
      commit: b93210ed5f54bd80c4f42c451731613526beb517
-- 
Tom


