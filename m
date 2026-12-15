Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCBE606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QCbo1ehT;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=FeGCAjOL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86D0060C26;
	Tue, 15 Dec 2026 16:29:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tjLUmL2Vudnc; Tue, 15 Dec 2026 16:29:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2218960C14
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352185;
	b=Ubj3ID9Co1VDAFUFs+PR1zJyQqd+qD9gK971ATgwLCJBNvMW+SbK+O4UfKaod2VeXIhx
	 wbuvGNC4ARlT6p1sNetuDU45oFvO5rNVMOuh4xywL3iPhw2tNi42GkgLnspLOGbUYna41
	 9S8e9g1yXqLoVTuLxQsDPmSEzrkOdTgGutvhO6aYc0BPaM3yzbHqDidXVM/Go7s2t0c/V
	 utNA6MygWh/VvuEYIx3Eb8c+GQ8esB5yeUoHfjebuNZchZ2lA98X8qo4TeYFcb9n1bdR8
	 BpuCMh1b9DcYFLoMJopAmSpc/T5ZhVKem+t7DmMfBz89bBAbSZaSOWdv7bCDQekO5JA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=UwwHiZJMabHjSvPUYdgopFPK94uNB3rfdOGluqjFrFM=;
	b=QNnkwSjvAw/pWDXHa5e8gqf3nsNw2Sj6t6tD5izBx9nulKMtYCvbOOKz0uGtzql4vUYA
	 zCTAAAKMEim1Sgj24GuZ7/0R/TZ96xQgvtIQ5PPEATuuYghbSqn/hnwoEEEbVflYI04DZ
	 2/koWdCnUISkGLv6gvqDwfD4I8c2wB/1ozpa+eZ26cdEy8+UE2pvTKgJ7UNKdVd43EtNI
	 2AX88KSU0uFLPw/hi9XJ54xnfDlBGnyLWpznasRXmE8lFkwN1QwiJoySOpi7zYQ//P7GZ
	 PZr36RDUNC6dCOYkcwuW2YDIuxVGEmTGXdsX0XSk6Zn2Nxl9gn8ODr9CGCYe1blCT4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352185;
	bh=UwwHiZJMabHjSvPUYdgopFPK94uNB3rfdOGluqjFrFM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QCbo1ehTiGAa9r2elV4mEfulfl1BoTnphTN1zM362aXMko3eNJPXgWKlHctwAP2+W
	 bpZGfzCP1qW2w/mSuQd4VIGvQRbZslt7EV7mq24M+xtif+xqITnt6RtUvePH3XZBQV
	 qWOFMDhNVSS8nbT/VtpJEV7xZzipA1m/dBuq5oazBdVoDb70hpLFJ9CiAVQ/qNqa0E
	 OlALnNUELYy1KcDx2gUyMn7qEIptp6VGDzYDM4Z+/dmUrX+qIypnz53Y4uZqE38QWX
	 UmABzmcjnUjMVRjgNc6l7JCPXnco5Enc/P4eq//pJzf3wFrnOh8eZDDjtNre8zIoDE
	 Iah9oOqe2/8Zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2218960C14;
	Tue, 15 Dec 2026 16:29:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A4B0364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 680874005B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QJFVV6379SO6 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8354240128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::6;
 helo=mail-oo2-x06.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=FeGCAjOL
Received: from mail-oo2-x06.google.com (mail-oo2-x06.google.com
 [IPv6:2607:f8b0:4864:31::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8354240128
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:37 +0000 (UTC)
Received: by mail-oo2-x06.google.com with SMTP id
 46e09a7af769-86520115f81so315322a34.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797352177; x=1797956977;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UwwHiZJMabHjSvPUYdgopFPK94uNB3rfdOGluqjFrFM=;
 b=FeGCAjOLseRN94bshz4ECKqAORckrOpPmSLRIfYw+PlPYojKyxChKOZF52mtYCbQbV
 6wBNf1tKug6R5xbD5wStR9yHpg4HP76LzkB+GT9fXDs59qkzcEpx0apsXdljlCfzDhG3
 L/efEPxR3rbWAsDyQgvcw8bTCc/JFYlrcvtBg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352177; x=1797956977;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UwwHiZJMabHjSvPUYdgopFPK94uNB3rfdOGluqjFrFM=;
 b=IMkPksMLLrAlfE8+8w6Hj2S+R5W8wUIupWU8jChBqf3gzINTif+S9I1EMjwMCIT6Bs
 3lASSw7wSjPv09XZWwYJ2LWPrexHr22cj/bq4mLuofy4fu2sVrLKLqtGqvmhL2Y98qRZ
 nk/jGRGJsmXdNmYxNcpvSgW1vqftGKxfo2gB6vNEX0h4PlSY0tw+Aqj59wli7xjEx394
 +SrQlCwGIEq8r9PaTnW+XDOKUghG+2Lfkex/rlu1wW+IKfOf0Me5KqDdatc2YRFhbNTO
 Pegz5XHifV4VYJbEq+Hi0eof6VbSvsfD0zWLaehyTy87i4sA9WQu2kmU2/Dk1HTWeYlg
 RVUg==
X-Gm-Message-State: AB4q+uG+vxa76LDOs4KshfmrLaKuPFwronxxHNPLPQf/3e+kOzPZSW90
 eATLruQENpQT1rc8ClI1JjvFBDc4XJUDWaXyHnRvDQE3utNUoXuT5mipvW0aMze9UEo=
X-Gm-Gg: AZFdTZcQraDFYZaqZJC5OsMjYj9LS6QPkzYC8eNC1GU7RTZ505Bfb5nPhwFyA2hgD8j
 JZJHgmgyUhj3gTP7m69FY2AK0FKD0GfAXEfIrHBZ4S53W0cDzvu9hkKX46Px636UqzOEz5utC/O
 aRSXv2RDrJdpk9LgHM3kQe1Q8xnrB1RiBeJV46rMtlApJy4NhmViQLWRuuJGXQhmIN5zgbFjfZi
 aDQky5S5OoLlg4jTDg//YIp124+QyZD88Y2v3wWYT+vnWlE2nsfYF0Mn90ypHm0ztmnsR8bggCf
 h/ua2qFOwbKnAHjlykZazH4jcIPXRr+d3+QQanLeQawnwBfkD9/C4WeePGAAQA2SvWG/qdUPDVL
 uDcdhRJf7q8MX4yac/fdUQOeYkWvupxtB++Km0mWzRjBDMTRCGgZjTrmwVIKdyzYl2nd4mt7lC4
 E8tydJaPzab/lz122Bu3DtYDMFTDaIkr+pYnJ5zMrJooK8ObigcKKPs2MMYExJdEj2KYm7iFwxc
 XKiyHVkBDK5Xen160p2aBHU/4F8J02NssTXOVqc/AYtA910mD9DK6t6ePSQGRi8VbpTKsZd2tPK
 PuBp/db9g2UY/KlMZ9vePV40FqvvdLMaldj9ul8QK25zaczNbHPSAT9BlX2xj8WLnu5MhXxL0BN
 rgzpoMg3pHfGm51xupNpSxfHrbRFKvUNTXNPwPAKJAMB3gEb2WO55Tt2CSabGlbZHnJhkn4GsVd
 UqyE5mBgUCyzksCvW+k1baBSbY2ltYZA==
X-Received: by 2002:a05:6820:708c:20b0:71b:3f10:c4ce with SMTP id
 006d021491bc7-71dfa176d5fmr1498664eaf.41.1797352177002; 
 Tue, 15 Dec 2026 08:29:37 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa2d7cd1sm2081130eaf.11.2026.12.15.08.29.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:29:36 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Yixun Lan <dlan@kernel.org>
Cc: u-boot@lists.u-boot-project.org, E Shattow <e@freeshell.de>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Anand Moon <linux.amoon@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>
In-Reply-To: <20261215074555-KUB5034604@kernel.org>
References: <20261215074555-KUB5034604@kernel.org>
Subject: Re: [GIT PULL] Please pull spacemit-next-20261215
Message-Id: <179735217628.282827.16278241511552351868.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 10:29:36 -0600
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 07:48:48 +0000, Yixun Lan wrote:

>   Please pull from u-boot-spacemit into 'next', thanks.
> 
>   CI for this pull request is available here:
>     https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit/-/pipelines/2442
> 
> Yixun Lan
> 
> The following changes since commit 673981ba9307e7b48ff1ee7882535c1cc86cf49a:
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


