Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CDA606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 23:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dAIRYcVX;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Y1R1txQ9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E02D860EC5;
	Wed, 16 Dec 2026 23:22:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fEBf_E40bx_2; Wed, 16 Dec 2026 23:22:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 427F860B6C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797463364;
	b=ELfTIlABTP3YyyT34G9cYBxl81WioVaiE33OJjdG5XBmQRxs+upslsDdKv64oi+kHfq5
	 3pouISCBLFAJFR9ETBPbfpUMc1Aur5droAmX8gL7yUM4EAKrkTSFKJ2PTM+JpEzqlq+rE
	 gmHhJNOadmIXl28IW4rng2CJ6JEuU340q1eaTR7Ydg1BOuey4jBtWKLMK+oeKSroBdo7P
	 47gy573SPpwvmQCAvVTEOu0mtn1mhErcxNvYn6vE8YpvD7vJ6jb2wo6VAGFjsl8pqZTia
	 qiCfzENpvRKztEY6fnpYU2VcHGXIeGFb5IhTYPMoKAHiMJGYvRd/tV7+Vj1maQnmIfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797463364;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MQyK6j1b7lroiMRicYzM/hWGxBse5bIvCvpZEh5j7rc=;
	b=cyabFiFUKnm/CzpD7q5Y6IojnsjLgghWmlFN1Gu5d6AsJX+X6RfhbG+yGvm9yrVbLZ3h
	 Lh1UTL4HmDrOTLMKml5PcnKD3US7XJDv6W8KlR2qC0n893u5fdm5ZyR8mOgT+lNq/UoNm
	 oZ5Fw1siiDmXoRCxIhr+PBjsKROJJNz+ctpSwNviqkwwNfRnAKKVNiPhyIvS6MLLVh3Xc
	 bQruxmVksfiu6Xdml11N1pQJMnILMuZJVrxHNHdg6EjHFxKtoE2fdhjEM5PZt6yui6nck
	 J1XjyArvPedyndHKLAjvM0LTeIZGH4VWjUv8v5GBvQgBahYIJPJzgdbweWd6KMNwh0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797463364;
	bh=MQyK6j1b7lroiMRicYzM/hWGxBse5bIvCvpZEh5j7rc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dAIRYcVXX6hsy3g4hf8VBhbrV+EjEq4Szqiwr9Xgv+5bap+sFUlI/j34v6/8b2PTa
	 /2SbGx1TvRQu37W26yLKuXA5limaQexZsullQwlIfunA6YfOQG1dgpwCdrJLxlL5/S
	 CfQ15EQ23JVInKRD4NM/PqempSth+MunpcA22Ah4F+c0lLbMn1jZjysEZNIuh20kA1
	 pVL6FVi2aN7tan2DXROJMDt6S1pGdyYnBFtTYsEm7DrECJVfoUDo8GqER0pbmXTwQr
	 efL3CftKwAh3NkUYqzqP47V503b50xLr3c+A6N5MqTb50LX4yfHHbdHY743M/Oz27p
	 twa8eDwrJ8+0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 427F860B6C;
	Wed, 16 Dec 2026 23:22:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F64AF3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4033081149
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cUDFhGwoprjM for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:22:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 922C78129D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::7"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::7;
 helo=mail-oo2-x07.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=Y1R1txQ9
Received: from mail-oo2-x07.google.com (mail-oo2-x07.google.com
 [IPv6:2607:f8b0:4864:31::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 922C78129D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:35 +0000 (UTC)
Received: by mail-oo2-x07.google.com with SMTP id
 46e09a7af769-86441dd4dd2so5282a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797463354; x=1798068154;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MQyK6j1b7lroiMRicYzM/hWGxBse5bIvCvpZEh5j7rc=;
 b=Y1R1txQ9zOxFYQV9+NMRBuRAkxMp3SIkZ/IRAFx5lia6O0wo7AX7DgYPorSC9PJ60h
 qMiZG76j3Ye6PjvF5ZleRpNmdnopnUwKsZ1wWFMkGtyIPTXro78f734+TPrK6Ly0Y/mO
 gSN6ggSJZLJgdXxcLqEgc05Imj2ayWgFNClGw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463354; x=1798068154;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MQyK6j1b7lroiMRicYzM/hWGxBse5bIvCvpZEh5j7rc=;
 b=h2hN8FYTtfIbepoiaUYbC+aI6O9xUDTtMEVSVAvN/T03Lf+dyCig/0pElJafcRbEBv
 SLgB+hpq8WYOZ/gfpzKPHZa8kelU0vN+CR5glyqUAHES7ssLSvjA/Krw4OAzjbNv+AjO
 2bAb1Jj1lTXhsa+pSHMCR4ypUmleHXxFFo5dvs2SOWvFg1cpJAAhZEMLScsYjlEj0x2q
 Ar0nVpLMKkHYWARj544vNjb26gKVXPfZy+SDEOHzqhT3Gia1Qr8VDmNfjUGUjNBCmw5w
 6qy/85t/siwNbjfdqmefcTbyqAXkqXA37QaoYXh7NS5bHgeWKt4lMEk6prCluVRmgzfy
 BbKg==
X-Gm-Message-State: AB4q+uEv7Bzc9HlXccI8qymFJ/dB/2a977XvRHEbPk7m39V8mrThsTWV
 7HlTRITv8QVLa+yZb4btOyi4z7szRCtX1WcZuK5cBSwysq161Y1goJhVZmYZeaVtUgspAa/aLir
 l/7Gc1iJ3pgSxTNs=
X-Gm-Gg: AZFdTZflNY4zAvrQYDM/9MbSCYPe7JXn0WhzEwEqCdt0EN4wg++q50bi1lggZqhsP0g
 fVBfqUPUOq3ARCi15gpNcfX0HnBbtZHDnKNcUqfvqAT3NQ1RmeWUbsz15MPkUvh5mQCfMfeJjGn
 +4d73iEY56SFQtaQLqV/MsNT6opUEE244zv/Z+xnSVcy61EG1hSXFfXROmYrl4LuMZU6mc7h3D5
 UJVz6ztuUe6KRn/puROtBhvGVBRsLWIYp3f9TFoexiojL7DO1SZZio/pOk4ZGTFUbT0s3dbJUdn
 XDcKSPyDpHoiF9yxXh78RPcD+RdfPRqlH11F0Pd5X0aBzJu66pwifRhY2X99Tq/yE/874d3dkQp
 X271VSmgS+TjebSKEBKwnHOEz/ab9bzH6+uVygH/sgWEIZHAHtDXJVLEK2Ot8vn+9rZDs7viGE/
 hlg3HryBPrWqS/Iykh2LB/DtxnNZYDSWmGAxF6+5BeLPQph4MH0JiqFzSnCWyqUym55iFOgV+EX
 kjFvhNG/9ToLvQTxBtdaV7NNLkZtaju6htifYQuq40gaidVDosx2r/hJ/qPHmJndv7bBM/a1sKo
 KV8CGEkj8f/ylMPL6nRholUUJPNSN/FTpO//8k/f4WLpMagj8fpr2sitBZL2sY9xQQVsRx5N9wi
 bPgJLVav7XPpEH+t5iHGG1OdHQ60x1vQkEfEK6ruondmA25X9Uj0czW/k+KSf1AYA30BJPwYVOb
 QvuqgVNAaCXcSUGkxhmunyyIJKJlBAdOicNfPNonaVuybE0X8VyQeCSXDni9kmgT3Ht2/e62zP1
 elG
X-Received: by 2002:a05:6830:6814:b0:862:b15e:243a with SMTP id
 46e09a7af769-8663041ca56mr130126a34.17.1797463354239; 
 Wed, 16 Dec 2026 15:22:34 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961a2b50sm7267938a34.14.2026.12.16.15.22.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:22:33 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org,
 Patrice CHOTARD <patrice.chotard@foss.st.com>
Cc: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 Antonio Borneo <antonio.borneo@foss.st.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabien Dessenne <fabien.dessenne@foss.st.com>,
 Gabriel FERNANDEZ <gabriel.fernandez@foss.st.com>,
 =?UTF-8?q?Maxime=20M=C3=A9r=C3=A9?= <maxime.mere@foss.st.com>,
 Michel JAOUEN <michel.jaouen@st.com>,
 Nicolas Le Bayon <nicolas.le.bayon@st.com>,
 Thomas Bourgoin <thomas.bourgoin@foss.st.com>,
 Valentin Caron <valentin.caron@foss.st.com>
Subject: Re: [PULL] Pull request for u-boot next / v2027.04 =
 u-boot-stm32-20261215
Date: Wed, 16 Dec 2026 17:22:27 -0600
Message-ID: <179746146956.938081.2639394650570027574.b4-ty@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <8e1a9f41-533d-4bf6-8988-c6ddfb69389d@foss.st.com>
References: <8e1a9f41-533d-4bf6-8988-c6ddfb69389d@foss.st.com>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 08:42:43 +0100, Patrice CHOTARD wrote:

> Please pull the STM32 related fixes for u-boot/main, v2027.04: u-boot-20261215
> 
> CI status: https://ghttps://git.u-boot-project.org/u-boot/custodians/u-boot-stm/-/pipelines/2463
> 
> Thanks
> 
> 
> The following changes since commit 673981ba9307e7b48ff1ee7882535c1cc86cf49a:
> 
> [...]

I've gone and removed the duplicate Signed-off-by lines that checkpatch saw and
complained about. In the future please keep an eye out for this. That said,
merged into u-boot/next, thanks!

-- 
Tom

