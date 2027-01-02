Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360F7606A693
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 19:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fsjj8c6g;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Tua6w935
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 50CAE8082A;
	Sat,  2 Jan 2027 19:54:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J-s-QpsrFnIm; Sat,  2 Jan 2027 19:54:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1F26080807
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798919676;
	b=BWFbY895S2hLYyX5Epu9yPjEcCPBsmEU5aOtvwvoySKe5MTAmbj8rjZXf0hkkIu2Q0Fv
	 fKgfvF82I4l0ELaHd8n9X9ttvYL6oQGjfBLXFMd7DuSpM7d8W4GfTvUSGMbYkgefyNtJD
	 R5JrzbxgsDfdnz4J64z38XokQfij+We4uUztW9HTQjDxCgY1Sog8CcxiO/70vT40LIzxG
	 bfNUvlzUKsjVf1V9OYV09QOGpu2ajla8L61fhADOxfys4Fow3N9AF4CNZZoHVJMR2r2xJ
	 Aodkz9RBbtax9phkmBHj+y3e8gUV9Gh8TIn6XPXA/mJzUAhOfq7Lw5IYFImLZxsj5GA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798919676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=UREP32jlVs3vqxnOvBeSbH6T3eBkHosGVwUsBpesloY=;
	b=jOSMMPfHs5oq03MP/7AtnB5DexzfTaM990LaWoPcZja2KAR9jkNEAPZzNGAhluzwPcRP
	 HjL5RRGg8mujheqRzSNujMLI771MjC48xS1AHylONqGnzJcds5xOG3/07WFAyHEr+eqGV
	 KgPIgYDCG1CUzwM0fq500r6gIJ4EPLLGIIS6CHJxUVEdJh/zPpKxOZD9X81KD7Tj9C7Nw
	 Vz0i+C19pDtKkSuR/S/EJQbxMQx25ZEjDMNcr0pmz6eAiwpDCaRGDEcu3GtE983sLkUaW
	 2T9Ekly3vG8IM+uH30d0tqabifWzZ9tg/h6iEZkCLrEfQn/NTSfJSjhUTAbMIudwzHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798919676;
	bh=UREP32jlVs3vqxnOvBeSbH6T3eBkHosGVwUsBpesloY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fsjj8c6gSWUfKI6I1cIb8y9/WVYngzQiLDoesdQiHTJzlZVjCrvfmaF8/vOOFx9o2
	 2SPP+3qOHOSPlIxG8+HgNbj7c25iEPX0rB+qxqyaO7ggCaiXatPa92d/h5V5ND449H
	 UvU+blbr62mT2jXOGtF33M+lFmWxEOJE29mOrLCV5c2xex8tC4S2I64Wns0hm1P5PU
	 ci02SwKK1g3UJZeTg6A6BzlfCDgjSOlgqrglXvq4C7BguJfrXErYB9io8cTo3O2oKs
	 szGZi92y2vcVhMxkGNAuDzSiK84M+L+Zj4n/VmhVs/8Yjx7JojPvsitvB+FtQ68Oky
	 7IPdY0if6zJFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F26080807;
	Sat,  2 Jan 2027 19:54:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 589EC1A6
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 19:54:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3BB12405D8
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 19:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L5thsslbyXL0 for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 19:54:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8FF9F40572
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Tua6w935
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8FF9F40572
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 19:54:32 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-722d0f567c5so4862357eaf.3
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 11:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798919671; x=1799524471;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UREP32jlVs3vqxnOvBeSbH6T3eBkHosGVwUsBpesloY=;
 b=Tua6w9355mg8NJndxz2ELTgWTktPQeNqBKs5hDEO4iy5akk0m79rL6RFcFB9G1qM9u
 L+qEiZgJ5Mdjx0wHj8uUV0vRnGhA4tw6MJY3yGRo/QuWvFSYlIZqj/K9ng52Ka0dMh0K
 QdHpduvpJxOejZxrCa6eeP/cXMsT52z+DbnkY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798919671; x=1799524471;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UREP32jlVs3vqxnOvBeSbH6T3eBkHosGVwUsBpesloY=;
 b=Xelr6apVey2+6EazSfXI6sg/LQ20uVtKpz7zlod1wu+fTfh/vzARbM8tQxVSU2Uc9c
 avZxfDyPgezMuVyUbgoDZsswMvwhECTnGEqUrzG4DGTg0x9DPiazDCg4bJlIX2+yXn7e
 WuwJHBsTUPhjxufixj2N8slszKW6V3BTojV5oeoYXy2ztM8+t1iAExAmVqlyQBQEef5K
 qjm/7+TXjbwIODUNO/rTYtGa1CtCnNUR+F7+2lV5jOmfhn8ZZkMqIdGoIg4lMXJxnAo5
 GgUDn1gfseSXix4wASTkbRLCB7Hnirr6tWd3TJc24NRkh+9focvvuD98mlzIDsrywS7z
 oG6Q==
X-Gm-Message-State: AB4q+uFNM/tVYDcK1iTNclu0Ca0i9J3zfWf0jzzrz7keQntgWPhQWOz9
 Po/jIieqAUMR+9y6aOcg0mzNXejTKMiGrkLYLAB9kFGZGcbLkq5v2cjIJvNW3OslM7I8RrbV32n
 SDaqB/nY/WA==
X-Gm-Gg: AZFdTZc6RvfhaiGJbwjbqId7ALizx5/pr+63pQl57eBc6h0Mj3oJ6EUW2kDtSfsP6Q7
 BKaD4Jl5BdDDUdVw5xLBXKu7JxHQItGo9Us8wWVPQ3LlWa2jqATutCMM+S/vJptkMJIw79K7c4V
 mZazzpDSldCXEdcPtY/ihDvmN5m1EsS9k9eRMXF4YSaVIa5ik08ACCpoOtkEoxB9KFVXHADh4Hz
 ZeWNeG11oyQ75+zuojEVpl3VA2HulhoHhKvVz938r4QIPWmNqF/shtu1spP33RCuPKw8A2EAFMj
 aKKO3HN8jlwSoI6SlBKojVTy22+wD4OvjdRo1BWSeKyELawcxFCzRxwwcewJRJt6tRt4PYMJkVA
 fzOOGrUrxN3i+gSOgrOG/bJrEPPrqzZhSw1umhEmqm8RHMqNseTP9zJ8QMKMff1yaNBwlgylyfe
 Ia6l3JdPN4+e7hnv8yEkpVwdl+4Sy/UWUBBQvaWm8PYyGJ6rWYo/gZOYvTX3B47OqQxFgjx4LGi
 i82Rh+trGGn6DoZwMa1BZP8sppTJ7Zg1o6jiW6aEUwWWgp56A828XdflKV2wXBlDBxpL3Z/Mf5f
 lVwW2eXoMkGbSpeQh3ChZAEgGevLNeKfckMhPFW8Ou/4HERXyzUJEQdjSZpSI60V/1ekAeK0L6I
 TRM4dkTR+uBFcOqS0gdY5d/dTH2cUyd7F8iFdm09P+eFRaR9KazYEOac5lit+W2ogFhJr3lpywv
 BQWpLWsqB9s9yNYDXR4bN+BgeUvKhDjQ6mO+3ZOz6Z4YcZKdK345M=
X-Received: by 2002:a05:6820:1626:b0:76c:294a:c803 with SMTP id
 006d021491bc7-76c294ac8ccmr963409eaf.42.1798919671529; 
 Sat, 02 Jan 2027 11:54:31 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e683e6f57sm32489504eaf.6.2027.01.02.11.54.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 11:54:31 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: u-boot@lists.u-boot-project.org, 
 Zixian Zeng <sycamoremoon376@gmail.com>, Pablo Mazzini <pmazzini@gmail.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
In-Reply-To: <azjW45_uA2KPswGy@nxa18884-linux-1.ap.freescale.net>
References: <azjW45_uA2KPswGy@nxa18884-linux-1.ap.freescale.net>
Subject: Re: [GIT PULL] Please pull mmc-next-2027-01-02
Message-Id: <179891967046.1039177.11181976629963634114.b4-ty@konsulko.com>
Date: Sat, 02 Jan 2027 13:54:30 -0600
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2 Jan 2027 18:52:19 +0800, Peng Fan wrote:

> Please pull mmc-next-2027-01-02 for next
> 
> ------------------------------------------------
> Add PMIC for MediaTek's SPMI PMIF
> Use FIFO mode in dw_mmc when no DWMCI_DMAIF_IDMA
> Disable UHS for forced non-UHS speed modes
> ------------------------------------------------
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


