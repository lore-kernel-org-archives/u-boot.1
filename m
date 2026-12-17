Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87840606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ibOTmiHs;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=B5e0ijQX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5727E60F3E;
	Thu, 17 Dec 2026 17:54:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M5uHlpfb_j_G; Thu, 17 Dec 2026 17:54:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A89D560F56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797530045;
	b=VbDhESNSBT0kQCd21NTZubiV+QzYofVWGvKUQZJhLhZMh1VtC6N2PDEBHSyopXr2keec
	 Qv0dnH3eXUeBxVOm5UW5SAb4GKU8XMHBpFHumPrWKR4RzEVGcWVLglIdtZF4gxjex3kvF
	 EWrOWsb696GCJhl5YhFrJ51l7bv9fzaNIFrWV/bKJAH9Hu1qHMtWv3HpoXah1gOeP9noA
	 2gLYieNdaGq3xwwAD9B293Ap7oNpsIEIrUKPDOsNP/T+L8tVSEfllnXs8P8y8ke28PffO
	 92X/s9udigk3kOFqpYeUG60rSt8+AxYp85ehQs9HKFpOwaHqITdw7YXPuRIeG9Vb18g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797530045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qUoC4QwBzaZNyX+Zfspf6pMM6iiA3nd19GuZXzRuAKc=;
	b=lpkUJv0DYqFmUMqdqbLZk8jYewGTtvH+Rb2aX+80HU6nOuRqe1kD++M06ImYenbaAhN0
	 V1wIxIvjIsacaIYsCuvmlzNs+nb8azYfXvVfOoBAg28T6CA2CsaL/hMCyxgzKbMSsnYnm
	 hCa24g9DbjF2HByl25SdXan+m/iUPOaKQdz4Fimh2D/FwxYgRas8tcatt+e0wEPsJvxFQ
	 YFEM7k4jbzM3Je7jhvnrA6we9SSDjxEjANkHPj2Fhv6KrysUzsY9qhRFiMBdQtuCikctc
	 M8dENxg0SYIje7wepttYXWNGKLyKjTv0cP1hSvaN5XXR+JjrFbrzIuYvLI42GJ0W4NA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797530045;
	bh=qUoC4QwBzaZNyX+Zfspf6pMM6iiA3nd19GuZXzRuAKc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ibOTmiHs3OwCnl6A83Kg3Q8Hilt0575hvujaG9BouGLw5wTKi1Uw9QH13P68Y0vsH
	 YPH8KDGBv7DBJU/XGpMxsOpDitBOffsqZFoL1ppRkmp17XjJPpZF0zK9m9l5PyixRm
	 iXJcKOTyldfz5/UV1xFgBObUZaASxbgi+aT0FTYAse0qqC0c5N/XbMoU1a8gc4gOQ5
	 y2TPr3HKEC9vnpe1NjfyWgdte5GNuEVVDGg2deQSmaZBWSufxYBDQ00BdJ8QQhnAia
	 shJjF0tYgsY0eOKH94n24aMWVbZ4HM0e184kXUEDUnoS1x0JZXOPwWAVfQ94sOVok6
	 AhdCXNaezc1FQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A89D560F56;
	Thu, 17 Dec 2026 17:54:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 81B49E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:54:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 67369400D5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:54:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FMp-K5-NOYE7 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:54:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A7460400B4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::234; helo=mail-oi1-x234.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=B5e0ijQX
Received: from mail-oi1-x234.google.com (mail-oi1-x234.google.com
 [IPv6:2607:f8b0:4864:20::234])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A7460400B4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:54:01 +0000 (UTC)
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-582f41d47d0so329803b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797530040; x=1798134840;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qUoC4QwBzaZNyX+Zfspf6pMM6iiA3nd19GuZXzRuAKc=;
 b=B5e0ijQXik8R5nCZWGQQxwORxTyFU8+tr2M02c2jpv1orEYcaZhrs/faieoF+ssuUG
 e7P/mNsxkNMbaBEBbHYqnjpNjQHlFrxCtCzjuAzQCbwD03eilgPPdNOq04IV8jCPICV7
 MMhgSZVsilzxv11tBQ/hWmy2MpO9LiEdp6/9M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530040; x=1798134840;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qUoC4QwBzaZNyX+Zfspf6pMM6iiA3nd19GuZXzRuAKc=;
 b=KnPPbxp2Tm3TxNRlrh/RONAbG10YLRQi0P069m9B4wMW/GinuwOKUmhtyOtGukNuNL
 x+NI6PEoP5XBjoZ4gFmtpFPTgNdCFnqI3VFGt1HQSUScvIdZ5brt/bCL0qD1T4Ho4Ut+
 FSydkwa4dyerpNnI/ycuKDovzHf6WgKS0+kn1NEBYPIIP7X9eP2hA+6xd/hIi3u1E3Jr
 EWZZbi/7ClE9cHVso04jaWoyp2AUdRdpP32U08m5du0w6JjYrFkojtCdJGk+CD/+LxZ2
 LwAjHYF+6y6kn1X08jHoJR2GajYvYPAa4+bq4oWNHibjSrTD8+yGMN7sv6eH+dfu0biC
 fLCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEnv2Nbxv1yhE9g/c2GSzikHmfjsC/9DmrbS/kvLZE5Aj0n4+l+ue45S4SaLpHXfPZS+kzHGhQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHcH6dz7eNt3fBlIadyeNH8gKS3QtDM+hbhXbfEu1SfoCJDKIja
 A4eFPrp6OcVCvVOO3KODd7srvR5SoWbFTz5vkwKAqk3Rx4J3jsgaUs965CfEy+g7EUQ=
X-Gm-Gg: AZFdTZdbZ6ZBTcydGAIEwVkGdBn38fx8f6jDGPbRikKHN8bjUdn7x4wrmZau1lr7Dew
 VlltQZyCM3gQAIQX6DJH4o720xyeuBIQDrSXCLqwFxtE7iOONrE6uSbuRHLjTmTDlZx+q0pLN/6
 b4hS1M/YsmXm25uF2OGxGUPnWfJ7f3/sMepvElL6pBJgchlFiy5wlJHwMn0egR/1y0XxgNTHv7p
 5nzsZPtCZCTAGC0WIDYV+1pY5hLkT2n3vvqqArFIdR6TXfWqk6XFLyMfedauKrNxnioU3t2ItXP
 Jck5ShWqEqsubS6P8TOf7u/VM6Apk3vL2gwBKUtwFkGbZ3mQzajgW5Kw9INNuEUxt12+hXtuzD1
 3jck8CByehdKCiIdwKYkDLx5LmuyElEmZM8qXmV8/l8yMARm38p2/h9g9Bs/hwLHDLgAAi1yeSN
 sOdffNLjR0o/fxcmmMKlamsO6rILvbRVExb+rCtEJd9CPXS5TjxQvkDlwPUSmlFkF5v5emTqwZi
 rkaBbksvTiFvM9K2H6CftcYkueBMoF1uPX4VVIiZNdMHLuBwXi3tL78uvXjyCiP/Zq+pmfEhMvG
 tR24+HdtRC70z20S9EALFaivRt/2zKAVbr8EcMDp1QxJUxtnFIHIfzwdkqq9ezT6OUKaUNF/dm2
 KkBY/+zVXsQVilCwYAtHIYtyHnWzXZo9t11JBaTbMgrMnVhER5IrGV2om7Byjq80YWA3amLtkBS
 HLo2M4vXRObmi8fibj5wXlecZd/gMpF/Pm5r6gnUyfzRLhnfdtyqU=
X-Received: by 2002:a05:6808:152b:b0:580:47f7:5194 with SMTP id
 5614622812f47-5827285d992mr1554263b6e.23.1797530040621; 
 Thu, 17 Dec 2026 09:54:00 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043e90b5dsm7136066b6e.12.2026.12.17.09.53.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 09:54:00 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org, Quentin Schulz <foss+uboot@0leil.net>
Cc: Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
Subject: Re: [PATCH v3 0/5] fix build on engine-less OpenSSL
 versions/configurations
Message-Id: <179753003914.1179575.16085071783738236767.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 11:53:59 -0600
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

On Thu, 10 Dec 2026 22:54:18 +0100, Quentin Schulz wrote:

> This fixes build issues on OpenSSL 4.x and later, and on some OpenSSL
> 3.x-based distros that did some tricks to "disable" engine support
> (Fedora 41 to 44). It disables engine support wherever unsupported, and
> fails hard if a user requests an engine through mkimage when it's built
> without support for it.
> 
> This has been reported in multiple places already and patches have been
> offered[1][2][3]. I was not happy with them, so here's my stab at it.
> 
> [...]

Applied to u-boot/main, thanks!

[1/5] lib: aes: remove unneeded OpenSSL engine header file include
      commit: 9bb03d0e7c3e614ab82a359436b9f70cc0326785
[2/5] lib: rsa: drop support for engines when OpenSSL doesn't support them
      commit: 6841b5986a35532bbcdce56913817720d9c413f7
[3/5] binman: test: dummy-rsa-engine: make a stub if engines aren't supported
      commit: 570c2146a872ad076d8a7740c0e447cc673ca9c5
[4/5] binman: test: only run OpenSSL engine tests when engines are supported
      commit: 2402139e8b0ac384938a0acf3dd7dd8838a6bab0
[5/5] binman: test: mkimage without engine support must fail when requested to use one
      commit: c9f58628b9888d289ce8aad51c88e065e4eb8a8a
-- 
Tom


