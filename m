Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91084606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 16:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y5LYF3uz;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YhTawm7X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64AE66064C;
	Wed, 30 Dec 2026 16:18:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vcDtXlJ_eKKC; Wed, 30 Dec 2026 16:18:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B6DDD606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798647537;
	b=Wf+RtvxfVVyD4Io9HaD2qcW1NKlQckWJCkJzpS/u3fb9R/yTJgE/Wn1hCNKZq8ww8S0B
	 yYQ6cB0fTznHaWWNfR5phwHaiNztG+O4x/QDVpdJMc2/20lDxijVTJEjDvAUwArKQGkL8
	 oqwV2OY6BdcorjQj33oK4L7N7HiXfzQ3h4ovp8IlCL9y1tPh5F+hUsww+Hq8GyQ4tXqJv
	 45CjCPBZZWYFPk+bGS5HzcTeM4zpFi2+shnkItJj2it6A6LSF4c470VZeoO36p7IekPRF
	 tS+A8B8mNE3qjwBTze0aqirZkHHQZjUSgM/aSg+U9A1VEyf06bUSdCOmLuixAX9rq9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798647537;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=17UsUerBtLx1zuge2glFv5MeAY56uHQczn3pupXPW9k=;
	b=IxfIvfxTLmj64pyUwarY0ccwmKArTqLGMMOyuReSrX7/7cCpHROMPUHGgjw9dzOsY9BE
	 H21zBCg+wLhDXoXmAa5HjNuyBFc1h3vCKeUySP5WIuE8lfnD9ADrJsFq/GsAhJKRjy/Mk
	 DAkcJHIdYEeMdw/nL7A8FQQSMjeqOsdV/U7oyj45bp4SyzEZ1DzX2GCfJxG+3otYSvfSo
	 eyuwnIFr2ankAzgOFgqqKM59+WvFaPGqX/5TYXf9RrzRNhbgC0NHAMtYXpn5wGr1dTJ9T
	 BmYLh3ZBfTo/BTyN8IqCZKnamuHG6kWcLe0ui/aQZuRnwYiiDD3bJ9P9KQKrm9qlrpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798647537;
	bh=17UsUerBtLx1zuge2glFv5MeAY56uHQczn3pupXPW9k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y5LYF3uz23FHxNOdlj5n6VCmsKOtfn70unehrN+p5AohUFskl+kM+d4MZ7hPzSI8W
	 guJtp08+nbhGrNOljkvFZGKd3NVfZc9iF9IEVfFn2lztYyTJZrsGdwviwv/pvO5WKp
	 vF7Rjn/QfyzkeU76fTnAe4r/4Kxb5TT+H0GDF5UfY41oSVADgoogvP+O8Zf8Kw9X1O
	 Lk2c3zkhTBNjTZJDBUXDuSB/TQ6Lujr4fNQABgzRZfePNFNdnc2b6HbBSjGMOLF6/A
	 fbhTIwR2DP0YetInRg5sYL/R9cpb9oGg/tKD2mmKaY7V7WQYILEgjVrZZisb+4Q6og
	 ddswlBX715wmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6DDD606BD;
	Wed, 30 Dec 2026 16:18:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E1631A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 16:18:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8FB6C80843
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 16:18:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i6nFzijeP-qx for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 16:18:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E9B6F80827
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=YhTawm7X
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E9B6F80827
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 16:18:55 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-5876ee16bb9so3785717b6e.3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 08:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798647535; x=1799252335;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=17UsUerBtLx1zuge2glFv5MeAY56uHQczn3pupXPW9k=;
 b=YhTawm7XO9li3Z9/MoDvxLUBfERtLQi7Ax7J8Nl2b25qjtP1t3SRX1JonHNjiXpsuC
 FlMaQ6GJAkIXyYSUSZfIORnL4Zuk/WhRdCKRyKW5tS36hbSPK8i11lxTyO2Fapw7OpT8
 NJMKYuK90JfCtrs4eVkv41Sv1LRciWTeKsVtU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798647535; x=1799252335;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=17UsUerBtLx1zuge2glFv5MeAY56uHQczn3pupXPW9k=;
 b=I2L8ou8/gr9W/MfSpaQpLlYnqMdzjwOLWg7gJk0xhpX4l83Rp8Fim5pR7KID7fmIf3
 gds3/bQsBPs929QpR3LAQBwsBj5pRkt4Smo1thZn7jM2AwmCi1U6UeUTnoNPABNOniUn
 /MwbgeRl68BvxbA8FRn58I3YVC5BZacEtIftbARy88Z3VNzitUbx31m4RWIV2fR2WoHS
 MPyS5a0utdgKyrs6DauVgzJ89EcB1qPRg+ejycbpaJwb9qoo4cyGP45OVo9ISoJFjzxn
 vIwPyMwvv4WDCAtOcd6UNC2TCqR/mlKc1/AMLvA3Cxl/hjQgYurpZUpmKSur1EhCZFMR
 JL/A==
X-Gm-Message-State: AB4q+uHVC006/iQH6nrDkF66JHKuDw3RzWmVyFwp79xkYUoe/80mkvqT
 ye7cyKdIEIgLwBC+kVWspEwYRb/QKYWU0wQ7WOkv8oV0rSpsyo90p4phqWIV6G/X2H/o8RnSZTn
 +/FCzpKS0zA==
X-Gm-Gg: AZFdTZcoWaf5FwyGzJcQa0IYUGbTjW0WODJP8izcee55fPCwAxbZvrli/fWRRNXwaUs
 Igm77ne+5W6rvBgqApyrzfk5q2COih/mJfDtWEGVjl/5Sk9j9fG8FcrE+K3/jzwD72JDuTCFxZA
 E3+B4D1NXGMG0lqrBAxcbhaz11PqyGkoQ6Rwwsi8Ft157PhLI0o596UGYodnb8lTEaOViL9LION
 jCZhSAT/lSHsAV6c/5Vlcf0BgVAoofnn5aOXeq3X/XrZCtl9qhmy1shjqJqd2uOm8s77PaUkylC
 PKm2fODxGjkRfbF7PW6F8H8zy/dN/ZynDBq+TOwXG/U5f/ex9yCu+n5ic4KZecJUnuX363nHZnn
 UPKxnJAszZf/t40YHKe3j1cnMiVuaZKumg/taDXMGf08xpOKSY/1zkSf7LMONlfLUDSKnIzn13d
 awHAnRYo/nKm7Aiv8wRmlvARluyRD1GugQC/chRQta9sHSNbzscR2xeR1k0Q7ff683HPb9l5++c
 ljZ2S3JOx/bhZVn/gRZZ8FZfVqkf6A/qEOo6bb9cgNcrmFPaL7fCZY7ohNXCudDXeYSLZpw72yI
 EuuF+q+caDk6b/WBtxMEJk4OTWq3yNk4bFD/gbUe+c9PlehBxmxpdIFMAtd1Y7+orbU2uRvqWw9
 geBd42SXRJ+m01KQofK8crkhqTiN6pvH2n8jAsTr0geoQlRxUgFYBHx2UuqeNjIjkR5bd7wnzK9
 caN3n661o5JEFZFShwyNMivRuEue5HNFazHGY6o+tED4G550DpXjk=
X-Received: by 2002:a05:6808:5087:b0:580:3358:cd7b with SMTP id
 5614622812f47-589a0595b3bmr22475235b6e.6.1798647534729; 
 Wed, 30 Dec 2026 08:18:54 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-587d1da5a05sm21809052b6e.1.2026.12.30.08.18.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 08:18:54 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Shiji Yang <yangshiji66@outlook.com>
Cc: Michael Srba <Michael.Srba@seznam.cz>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>
In-Reply-To: <OSCPR01MB150190529C3AE6CE9D3A7DE60BC5C2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
References: <OSCPR01MB150190529C3AE6CE9D3A7DE60BC5C2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
Subject: Re: [PATCH v2] Makefile: tune LZMA compression parameters for
 smaller binary
Message-Id: <179864753341.90024.8522231880031191889.b4-ty@konsulko.com>
Date: Wed, 30 Dec 2026 10:18:53 -0600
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

On Fri, 18 Dec 2026 20:47:24 +0800, Shiji Yang wrote:

> When xz-utils exists, use xz --format=lzma with lc=1,lp=2,pb=2. This
> reduces the image size by ~3 KiB for gardena-smart-gateway-mt7688
> (274128 --> 271138 bytes). OpenWrt uses these parameters to compress
> the Linux kernel, and my test shows that this combination is optimal
> for the program binaries. Legacy LZMA utils lack support for these
> options, keep the original lzma as fallback.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] Makefile: tune LZMA compression parameters for smaller binary
      commit: 795bab282cd66764d395adf157932e26f12617a1
-- 
Tom


