Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A71606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 16:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YbwR0I8q;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mPS/h/Nb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8611280FFE;
	Wed,  2 Dec 2026 16:40:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sI5tTxxqN4hS; Wed,  2 Dec 2026 16:40:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCBB481011
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796229619;
	b=UcXQz9M0hJBbSBDlybP8LlR1VTLDL/OsgOoTuwQrZL81mroazvv8Eba8nPkfVmVuABbH
	 HDWRSKlIEFY5pat1EeSfOmiw8vLixhUUZ+XpovZX7VU8PRCyxFRbIRNEegBR3vmOwozTY
	 gKJYkV/mHDwAIkOFHcrifP8DzYLjEDZ/lfZxtxRfwiuKGRt7WSTT4TsCECd2TApcNkifR
	 H3jRSyQnaO+fovtrw5fFgNEw7YUQhyznK2Sq1Y1SP2SluYkWlOhYG6uf1K/I9cC2qy0tZ
	 vUJ8cfxVHtCXzPDALOcE384pKbzQE8FH4cDhdJIhWX+4M4rIUMK2L1MOABL3yLAyfvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796229619;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=hgpCvhkvK/qMomSFGP0toQNcgutXC0xd6VGsW+LxD24=;
	b=igZNaxkthdT/HVUDVEH252ORt8MSDGrqkqqDRpLx6udjx2ua1zypAWoA6grI3A99kebz
	 kGE88Swru47zDxoyuibXYSM3NMJ8gs1uswxoKD1M75Pg8mQlaaA0YueTMCAlMaVcUHC6a
	 urfS4+0G3H7O1UlQbS1Ul06aBAj823E5bgK5ZYxa0TDDfuJE1ggWica4r9qm7Y+ykFvwA
	 xe7rvbufcnZjyU6BWAKm+tRMjTVZI7DMMkSJQUk42kfbBuGJnya9bnOHhC3yQ8slhz7vM
	 gHBTt7l363w8EuapaRCFeqhPMxUNH6JO+6Wwc7DCvtfBOqrtZOWHJPV/8KjUxYBTD5g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796229618;
	bh=hgpCvhkvK/qMomSFGP0toQNcgutXC0xd6VGsW+LxD24=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YbwR0I8qiJsmwTHVNyPHlqFUanCPA/Y44/fI3v7u9go1qLkRGcXiLaAP5Mkipng8M
	 JN7CZ1znxsyp5CjJIf+gmAWPHnaFxvbdeW1RExE7uX6VWDGtWqDmft41Ym+rtlk/S9
	 4wP6fTvHGHmexDqN9ap2qRHlh9NsZosULNIkEOdtPI8RnDbCNwe45rTGe+jklh0lZ0
	 s2ywao/o7WGMV97Ujlrwo4XlqOKBQyTMVNZRrzOCqG7YBEdUAUPsWyEzry3iYifjJS
	 v6tVoJa2fA6lwVxCbbmcIK9+1HRkrpJJE1SiDUNIuabBAEy/4aM5jt9j0/+X77AH21
	 YooLYji5PHMjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCBB481011;
	Wed,  2 Dec 2026 16:40:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B4D9C2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:40:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9AD69607D4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:40:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XwYgyMe_sItG for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 16:40:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D40F6605CF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=mPS/h/Nb
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D40F6605CF
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:40:15 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-8629ef48703so7129395a34.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 08:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796229615; x=1796834415;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hgpCvhkvK/qMomSFGP0toQNcgutXC0xd6VGsW+LxD24=;
 b=mPS/h/NbBIZsDOA82sWFdtEuADQQNTQBYOf0MkqMlE9IxktWuTXTJm2FvrIVKHonkm
 e/naFcfgtASbDi35TjpdqnDROFXxqdG4yyKOIYgrMA66Pk2jXFl102hdKVbVf20WghAf
 nCmDAuefvNQop3MlPgHO5Jo8UX9GCLdkEkQBqx1tH1e6vcEBQZoQNXSwrrkxMI2uqVz2
 kgB6kwLCaCc5a54Rvghkq8yFUKJimKtltpOXx+NeKZroFK0P3EGbbnSBhRkVyNAQMSOU
 VLAnEiUOFd09zPod0I2dm28ILDfv1TuvVlZS+C8t963MjhHPeKiz7l224Irt59O/+ZvD
 gpTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796229615; x=1796834415;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hgpCvhkvK/qMomSFGP0toQNcgutXC0xd6VGsW+LxD24=;
 b=rizxYbJR6ISLZUGTFbk3JBwEppCRaddhQrvSdRoKgvw3UNxHbGk/t+73puWGvDwl5U
 dj3GLV9SQiBt/Eh6JcFS+en/fD4xbUeTlHaY+EyJUJwRZYe+qAb3NJiJowt+b8HZyMAD
 GuLQXLFQCm3PEIeBeq8jYSkw7qW7WqbWBwn7n8fcgv9OgKDxED5JC+UFr/Cs2Jw6CNk/
 Cucb/GQtaKvHkfWbyDzL/2RDYZgLf0Ax3GFzTfRbkDFT63yNXEz3vHW4JAluSZp3hFid
 /Al1yGiYWxOGNgdPk3osPSWNkA8wKxdHbAgIiiMPm9AXM+RjDc0cLBOaSAc3fOSJaQxx
 YSbg==
X-Forwarded-Encrypted: i=1;
 AL+hErGXny1kznM7A1WkgZ1y7GuuMRMpW0uVWapHUP88Z9OtDsWeLc4SZ+Vs1+zlcBp1BAwLhqoViaQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+V81lCV6VG9OhUexeG8IujNn90Zhj4M8sOHJzrw8EWqVq1utgC
 8R0pyb0lK+87By8zSlL3BQ6s4jzl2wo13fyUkC/5ZMy933nkz4b6ND0SjqVN2t4b1Lc=
X-Gm-Gg: AZFdTZcZ2NlGteOt6mSeBW9iLWjGTCSYhck0Q8AJFZBNCRFijq1w8Xg54+bRHHpovAn
 W0sBLgyFPs8gEt3G2ZC1HL3VHKbQ8qsP8mRFo+0MO67NP/S9n/+EK0fQGH0E58dSYQg6WlKRqsn
 QRvoQG25RVYAKIQrvAwgiYVZ0hz5/pP4B2pX0P3Fh8bIZj0RdCbcw13TU9gdTbIDULV0vV4cwqa
 PbmjSJq5F0UJy6VtSezZ7ZVKkynGcWcrEyQc/h1VXgyq/w3LGbjKBlKzPFTmwou1x0oVNRDn/Am
 hCz6EYo4cTECJCGb+OvePJRy51YDub0Ye/KZn1zEX1BB3KFj1I5zD4rvRLlRnryh0iAwMnqShwN
 pR21tfcoyRct6m1/cj0vksqYz1XeJCqHVWxbCpJVJuWUJdld5bQANSNV/rcqN21tZzmyR5f8ffM
 OUOvOnrisY246J1RkB8b9/h7Fd8S0KVIo57uJuIGZHHIWxeD99WfVjq6GuKnJ1BYC8StmKG/Fe/
 FzUk2M4Bz6Cdj5v8ZwOdyTcf4YB7LrAIgQ9elkoLdmFwV1bSNnMphtuXVJEntxApMbq/ilEpZEV
 w0SLHlIF2Shryhs2M5JGiVfQqto7wjJO/1HoiTulHLiS+oNC0D5k/MQ=
X-Received: by 2002:a05:6830:920:b0:862:c4ae:7ff4 with SMTP id
 46e09a7af769-863152c5d5fmr56411205a34.3.1796229615028; 
 Wed, 02 Dec 2026 08:40:15 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168dd6d8sm28735436a34.10.2026.12.02.08.40.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 08:40:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/4] binman: pre-load: Allow signing with an OpenSSL
 engine
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: David Lechner <dlechner@baylibre.com>, 
 Lorenz Kofler <lorenz@sigma-star.at>, u-boot@lists.u-boot-project.org, 
 Simon Glass <sjg@chromium.org>, Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Tom Rini <trini@konsulko.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 upstream+uboot@sigma-star.at
In-Reply-To: <bc7cbb3f-f115-4b04-9afb-0f2d82d4a60c@cherry.de>
References: <20260917065545.1989088-1-lorenz@sigma-star.at>
 <20261012101054.2104707-1-lorenz@sigma-star.at>
 <20261012101054.2104707-3-lorenz@sigma-star.at>
 <179622587133.3054856.10577356328358379699.b4-review@b4>
 <bc7cbb3f-f115-4b04-9afb-0f2d82d4a60c@cherry.de>
Date: Wed, 02 Dec 2026 10:40:06 -0600
Message-Id: <179622960627.3587699.8277014760153138700.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1444; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=gnOW/OJhgJdufxssJR7MPklCXgbknnofg+mjztUwiBw=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEEnmusrnZOVDHM/u/UF0qInFTeWLTHR+9aWyy
 3jFbU7wwwGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxBJ5hYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AG/IH/iDM2TWT3smAafVyKmb+Hto1yuB2oCdQEF0fJCi
 vKPGGlYIB19qYcxIlHgmvGiWUoGLM69SxFz16tNKqkVELKft7udP8ZOuqTHf/VTIPnPLqXmIv6T
 ZqCn5/mVWgkKywIINvnzJehP/dClKl2AikRcoYXFwwIH6LAWfrbZ3cRV9aqcWYTJw7uSfki8Eg/
 sY4Qb+YEQeD/Eo1OSuoRmC+VrL7ahsSYuUN3vuWWi6WQRvrg6XmJ+my2dQDMM2uYjcsJKy4GCoH
 AjRfF6K1wTmYiEP3LuACpAEYuPTqp4OTifLNEAwvCRUduqqlTOJuw0uqSSJM67bSbKw/GJuXDrJ
 ADdY=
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 17:12 +0100, Quentin Schulz wrote:
> Hi David, Lorenz,
> 
> Do we really want to add support for signing with engines? OpenSSL 4.x 
> has already removed support for them. There are providers available, so 
> I'm assuming if we want to add support for signing with HSM, hopefully a 
> provider is available for it and we should support that now? I'm trying 
> to prevent the same situation we have with mkimage FIT signing with HSM 
> where we need to support engines for backward compatibility (OpenSSL 1.x 
> and 3.x) but providers (not there yet but I have patches) for OpenSSL 
> 3.x+ (and necessary on OpenSSL 4.x).

I know sometimes people are "stuck" with older OpenSSL versions, so if that is
the case, it could justify adding engine support. If not, we could just jump
straight to using providers instead so we don't have to support both.

> 
> As far as I remember, on OpenSSL with provider support, passing the 
> appropriate URI scheme in the filepath should be enough for OpenSSL to 
> use it. e.g. pkcs11: prefix is enough for OpenSSL to know it needs to 
> use a pkcs11 provider. Which one and how to use it is better stored in 
> openssl.conf outside of the build system. So maybe the answer is to 
> support that in the key_name argument?

Sounds reasonable. I don't have any strong intuition here on which way to go
about it would be best.

-- 
David Lechner <dlechner@baylibre.com>
