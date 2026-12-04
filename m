Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F28606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QRGWwr0w;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=nACnjyyk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D407740EC6;
	Fri,  4 Dec 2026 16:11:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yd4wXQwWDDXz; Fri,  4 Dec 2026 16:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 059C540E9F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400701;
	b=pQWlOSPgIEjuLTqgAkLI+o7m3W9K38oXL4/7hTfR62gwb2s/LD4ZY1M7vVOhoYUfgufm
	 df+djLSutCbcUaCJ2hkg0/XMuwU0k18KXdxUI2oFFoS/hin7iwgSEI8PvZRPMAwFZ+CLh
	 lFlNwRnyWFEHPze6/pGLgKzyPOqwWN9Q2VJwSFrbVLtA1OPov4wT5f5GxY8Y1/ZljUVBn
	 CzaHJ5I8lyhg9Q9x8Q+jOC3sOrYgESgp2dJP9HDhnzUotixxyOo9itUr7OqyUfYvRx5pX
	 VQjfzHIas7yAqaCYcRYAFMdaM2oZMNqJWwJqsaHNWLcbxQwMUvH2shAmDQL55mKCxjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400701;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7L17XHYw7uDZ1BwpmJAONunVhFtYAECXcnutr/w631w=;
	b=JippzS3MdC25LtCVISWjUPJSCAXmgkRoJdQLMNrRfcY7ZNi47XmSDM5PRiT2Tn/nlfEu
	 BoWXozutDhBwEDaUxLukfou5gjDU0NHJ6TPovf8S6Z+9qoLTArslSCv4D1SJrnGjdUxhr
	 yewVFqC8W1VK+i47Cw6DbIGkRdnOgoAXPrsNLb3pAaC3Pd140Hx7i6tL9tTfkm5cfUJmn
	 Rgbk8Ej8IFl/5HbvOIlXCrMUNAT+OMru0a9lE4DTpO6b+43q+954PslY8jRvuuZfHrSSo
	 vOriJBdeE8+LTy7HfyzqYkqSxu/PvEEGqEB91kJLoVud00ZLNBMpmkSqCrI/1zvlTog==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400701;
	bh=7L17XHYw7uDZ1BwpmJAONunVhFtYAECXcnutr/w631w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QRGWwr0woRTM4P2mEzPzp+CZZQcukq58cyT7XicyMcsYr4HCqQ3sHVq+NSCumxTKj
	 uddYhChklXRiF8/KRNfu0ewdSaQ0ykowSuRpTTenSBGKgxsJLAR03W9HPJ7JmqyZ7g
	 j7Z7/Oqp/lsC5KzgI4uGd7GgcyUVOu97UkExSTSDkas07ACeSoOF79VTaVi3tvmxTm
	 C7E0j3NWNL7/e2sMQV+aGtuoFYcVFta8Qvd68W26hM5sbjBe+Vj18XyZpcsNmaznZX
	 K26nL4sN9yL5JdD38mA/8sFLqz6vj2dzoqBrcek1JQi2klWioLiT6hTCEFFdfp2cKX
	 ijYlBoC4s1MSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 059C540E9F;
	Fri,  4 Dec 2026 16:11:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7799158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D4FFD85F7D
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_J1wY1PH1mz for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:11:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0993485E30
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::a;
 helo=mail-oo2-x0a.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=nACnjyyk
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0993485E30
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:38 +0000 (UTC)
Received: by mail-oo2-x0a.google.com with SMTP id
 46e09a7af769-862ac6a951dso469859a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796400697; x=1797005497;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7L17XHYw7uDZ1BwpmJAONunVhFtYAECXcnutr/w631w=;
 b=nACnjyykpKG2pzR0nJdnch10tJYwzNurnV25pIpSd2wgp4hh6hhF7AIiSR+ZUO0i5v
 LGi/LD6RLJ88d3acCjqRtz/8xy5lNtOEouvrMlY0PBsNVQeI9BQEy/+2hJ7LOtTCjilf
 xdlg7Td18Q2dP8BBjbJWTKLnV9wtx4JkOVB4A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400697; x=1797005497;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7L17XHYw7uDZ1BwpmJAONunVhFtYAECXcnutr/w631w=;
 b=xLjifRE2PXyaougDWpvN52MVfZuK4oZanhkb/W14VVogrKU8DXiTnFZYWbzD7YbEzM
 vDYoFK/i5+K0er4oKaBo8kbwLwxwT6NMGpUAOGIjji92ycmoywTX469QnnKusMv12ysb
 AIq8UsgeqnaeaOdypN5Ctp4Nt6iv+sPRemiyWJtIkIwLuTedemkeFF/zXVCOiFiia+1j
 H2pg2SpJ6orOW24fIsj2NIksy7deg8lLZCh8bSeubI7X4sr38QQJHsK1MwBnb7fyGpjh
 RBZ9oNgXzNhhOGVQzxRkA8FvBeTuljzzzh0CABZLnF9g/HzlOIaKEWMpyNF18Zynjm4G
 UATw==
X-Gm-Message-State: APuU4Z8hc1jcTXdnMs3ZY3h9Iadgatq147EDghoBVvinx4MAAEpcwy7e
 cMd+2vjAPhj9rmGk+Jbzy4jOCpDiDQ/bDrdP42rtRE1CsQL6+BSZPYnw1ib1BaMdZnBkPNeKh3o
 86Jd2TfftpPCyy00=
X-Gm-Gg: AZFdTZfiUNsaZSwHPfXN5Z42oj/AAkLWWKhSiKF31UQ8H+tMTDZnsy0c2TJ31uumCO4
 xbH21fKoTAm3a3/5r8QdRyQu1AVHo9UtoWu9SmBlKnHDHVCCruYDpxNv6BMmu+B3J6zNCGKn3Xq
 kwEBRjq+QYs2zpqhKwKiFUeFK1Ndux7SXQRXrYzgMF3iQcG1d/+pD19aTF8Ng2N8mxX3Tn6rhDE
 CAJNcHiO3FuFaBAA6icqyEMUygBY9h7TMcOYr20lKn4XKmkSc/oi217W40YVpMi/M6yTFJY7DSV
 EZnaqBu9SpQfCHzoHjBfCk39KSVVpC1EjLscQnN4pOt6+ZL25eeKxHK85rRSbNSj6LWzJKxlLd+
 Jxe410cMNrMrPF3ZyyMBbebZwDEpzpwmMRNa49Cx4ZdQmzFxet24CiYQb31SVr2xrnWkxaB8IAY
 yBT/pkwnfgZSUZ/Anr8uHVHhhw8WT9xxJgQiiZedRC+fT/hE7CZSPZWrvWpdLup53+ZVzo/81F/
 NoDLDZhbPgj3WYO+LN/igt1LRMF4wWg/7WBWnbEju3Kj14fN5vsBnOBHsAjaNHNOhBkPZNCDoy6
 3K5SXoYdavFk9elkW3nuKX4ig9VTblPgHv9h+CTlg+/nzP+ExQ4Ouuz9ZttI04XpYU27QsHG6qg
 jD/c6gLZEnUK716d6asiLVYC+rhgrJbCSQ2gjdsvHJ40NNQm+9OZvPSnKiaKWfbTItgDYUfNaiE
 bLHIbK0MyIPN7XN+OnMf0/Y4TtG+sXaQ==
X-Received: by 2002:a05:6820:7614:b0:6e2:2dcf:2cd4 with SMTP id
 006d021491bc7-71bf20703d9mr1759652eaf.16.1796400697144; 
 Fri, 04 Dec 2026 08:11:37 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8313e75sm2444079a34.18.2026.12.04.08.11.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:11:36 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
In-Reply-To: <568628b3-f75a-4c89-9899-4b491d5c65a3@arm.com>
References: <568628b3-f75a-4c89-9899-4b491d5c65a3@arm.com>
Subject: Re: Please pull net-20261204
Message-Id: <179640069647.2132058.485436199422025507.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 10:11:36 -0600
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 13:15:15 +0100, Jerome Forissier wrote:

> The following changes since commit ee1b3477e3af6af1ae9b8f98bc84d2cc6f32a3a6:
> 
>   Prepare v2027.01-rc3 (2026-11-23 16:10:46 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-20261204
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


