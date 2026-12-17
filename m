Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A77606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kft366da;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=NyGnR239
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE0DE6072A;
	Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2bqgTczMx4UH; Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9FA9860F95
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538075;
	b=X2rt3AuRF8vobEmXDwuCW+VGDsuw/YgnYMnM8JdsRILe+tlsSXzFWWOAy/lCVNvY1gMW
	 u80b2qPFyJHCx6+lzksFBKTiZHpu+eLfxaXl+B7O7vTsFVwCfUJCVexAYUK93+c2e0l2K
	 b3CGLtR67qKgqdtI8VOtm4Fh9cmBep5m7BBRVAHr5xpqqMr54/jQaLywcrqX3o0hPLOrH
	 2/FK0JQBw5qQGw+o55/MEtiHbJ+X3k8gAygSDuyqQgceH8nZ+El46PQsmrp3mQPrd6YHf
	 33sGjx2z05UmgQEAopr2rkzMZO7XzAawubyWsJxhDbuPVKmfnDecrFKugmLjengM4XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=nq+0H6VMbGUuVMAtdYDVuFzHqPsGJ4yg3RHe9ww4IpM=;
	b=GfrDacIU7QzG+Upz8WnoYDzvibnL4bRJufvSmBmkqRsfO7JWXBr12unyqDDP8SvJXphI
	 nlu07BXvTvFZERBWw/EEEjGJqhYD2T8anEkAztBp3y9UnDqZ+jtLJCsvD+lwKybeDxuLv
	 rJuA43Kx/wdx1RbqfoR26nbyY4VbltSAeYQpaC/tfrk6sXImEnhz2CxZ0nkDNRDuM0L/6
	 i+IxFflZXbBEVwiydpgEe/YyIfsZT9AvEoeGoyzDX0XSzpCvngdgzzRh74tC7H9XG3zXF
	 4CY2M0uRQF776e9F3eruwgiD1b1meT3+Pmrg1St4vBW7KKx2W/PJ51zlZNM46uIzt4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538075;
	bh=nq+0H6VMbGUuVMAtdYDVuFzHqPsGJ4yg3RHe9ww4IpM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kft366da3oTkMUYvoJ+qxB++0d4PeSZpF/pzLJEkKRRJbHgsfQi6+A/7EAdOOQ4eY
	 +zV9qHG+njh2txOYJwcmjmX+xzTXhltNa80f1wkZvlbS3srf2e7SqATYqq2ubhnnnO
	 YKU1whqaw3wxrSMC+0pMYlDejxE11RF6VY/M9sV5EVgUmLNeFHQlBYFv6Xh1ZeN4r3
	 4FFlBgbG0aZCiQwzQgvdCLk2QnpD6QYxiy00mj2UPtZPcPd/OMPT8LsEb1hyVztjKX
	 isES+oEYW9WmDqMHFBrCtSB4I3ih1dZE8w3YG+/NUyW7R4es5VFfWNcL+g7mdH/o+o
	 lXdXZndt2yV2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FA9860F95;
	Thu, 17 Dec 2026 20:07:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2629AC6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0C64940D54
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UqhqcFv9Mjvt for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 415E240D55
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=NyGnR239
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 415E240D55
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:49 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-70b875f6f1fso1036409eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538069; x=1798142869;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nq+0H6VMbGUuVMAtdYDVuFzHqPsGJ4yg3RHe9ww4IpM=;
 b=NyGnR2392zUELw4jpqcRqX+G2fjwVZV4OerOb5ddr0L3G+sZkQTCWnIk68GE5HxnPw
 dusv22KubcvOmByauKewK43SrJftYypvNF2GTG0JqgaOoqMkq6SG/xMNsiSYbP9PTy3W
 KOS2CzE7rQLL27RJAmzJca1YLnLEkFi5MgyPY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538069; x=1798142869;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nq+0H6VMbGUuVMAtdYDVuFzHqPsGJ4yg3RHe9ww4IpM=;
 b=EKJ2Qqwj7dSKleLiR8XsrtVTfr54yGK+/x6NDkT3o7hgHktkW2lnUZynbQw/Z9+mq2
 3GFMes4rGEmZinIbNbI9Ep7hdVKh4EbN+FmKvv0aoCHpDy/mHucLzy6Z9cff/fImiZjx
 1ZCNLS16LP6an5NWIlizVpRi91nEbCaEo7geS+YCcdiEIMKNOpTevZGMIw9ghleSxD6B
 fFKD2THCV2Oh8QDEuxUbncpEDvmYPR5at1eDIHLsPbzltDL3vTnKyWu0MtQn/h1L0jRX
 8jC71UFdrpYZyv6SxSMfGb3V3rr2akPeIFOaboorry9V0+mC/ru5QJ+IHRr/z1wEctwV
 eeXQ==
X-Gm-Message-State: AB4q+uFhDLDLruvFqhUKxfKnGu24RAM/fGMt+LTaadT9zZKCm5qW9CNE
 DH4OBlgv4pAzjtKTcOTek8tUFq8COkk1tsNDkqUPqmab218hxtrAVyWDwmiDQ57SFNU=
X-Gm-Gg: AZFdTZdkz38lBZdwmemGzS/dCln37dML9QWmSXRsRt3N+fUNJF84IXXeKiaHTUdOJf8
 pxFCiDBXkubrHKcCLJq5eG3szCv3b5xKaT8YjtRWYLEXdZlnxL5EdaJoh3WWLpTSWgBoyloutsY
 7if3mOpUOrBdQ0ex5Hlk8r4Gwx9c8+XYnLjT6MFRBEHfC5XlSnWIc2h2YBO7jZqHDf2BUrOd4CV
 CQh2dEjRwF3yOEvK4CKLtWGHVcoyiDiZmsYBCQxKFg9TbmU1JTtAM5zNmmvheuJbpjCmLbzlU6F
 M1LYTQHm9bq+jdy9iDLQt2FUYMjjaIgwxKS/ve3mH7cmV15ueehny7BmDWl/N08pPjJj3gq8Awu
 AJFxr6U8QUJ/vQ70VoGFAIriD7qnx3+bKUvBK3t2pAd1i+Fj092BbixeST5vsh5B0GrxlWcplH4
 DyFpuAgWxmGc2UpBddmywnSyTawvekqpg2e3uxSZtbpb5D9PceGBa3m/obwWc/Q7aEryLWevSY3
 Tkwenr268IN14/sQSyDVUH4iEW0FnsM6RI4XhjubkbwPM+3hQUaPHHvv68XweFk40Ot5sjFNNJK
 /Hr6bBlEmiUPDG6IOtdg4Tnlrwg2cdjehrt0mUYAC5m56OT/+Kl9Iy0JEVNRob4T60/j8ISh6ya
 JWSnm0ONY1C6v+YZaSG/6W8wiM6JIJ8xuIuzPM/fG7ENvtjCIE1K10jYfYplZdzGwFrscnuY41u
 oMHSWpFb4J1Soh0W3N7EsifOEq1XoxDNdltQJ7VzWXtmTgmYyuZi6WrLFS+sLwv3SjbFHnJKxu
X-Received: by 2002:a05:6820:2916:b0:71a:fec1:da41 with SMTP id
 006d021491bc7-725d73d23admr2335204eaf.37.1797538068969; 
 Thu, 17 Dec 2026 12:07:48 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:48 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Dilip Mallavarapu <dilipchowdary21@gmail.com>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261116210209.15246-1-dilipchowdary21@gmail.com>
References: <20261116210209.15246-1-dilipchowdary21@gmail.com>
Subject: Re: [PATCH] fs/cramfs: bound decompression output to the
 destination size
Message-Id: <179753806845.1207756.17657096102721660885.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:48 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 15:02:09 -0600, Dilip Mallavarapu wrote:

> cramfs_uncompress_block() set stream.avail_out to a fixed 8192 bytes,
> unrelated to the destination buffer. cramfs_uncompress_link() sizes its
> buffer as malloc(size + 1) from the inode's declared size, so a crafted
> block that inflates beyond that size overflows the heap buffer with
> attacker-controlled content (CWE-787). The length check runs only after
> the data has been written.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] fs/cramfs: bound decompression output to the destination size
      commit: 48727466c098afc87ccf74dd0fbb7fcac4f1578d
-- 
Tom


