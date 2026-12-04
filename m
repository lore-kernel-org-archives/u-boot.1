Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A075606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MDmoQeuF;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=dAhBzG+N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9252B608C5;
	Fri,  4 Dec 2026 22:19:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R8blmx-0kH94; Fri,  4 Dec 2026 22:19:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E9C8C60640
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422757;
	b=MPRF2Vyjw7gD+RXWeleFaraAign1GQzEEJM2CNnLvaT3/YZ/WkRRpqJaRpgh83L2LsaB
	 It+NeLFnC72aVrqDIPpV2YeTLV77JK5bYkzvUDBjU4lQw4UDF3D5+dF3y+dnO7r0bKDDA
	 /ZKuR/ZQnr7RUe1EhXDQvwXAdxu/jd8oKQuqzq4Vc0O7ueyvK04wikT6XHYs4Nx52RyWx
	 KpPRGnG78MI9xssRvsAUy3i+RWZ7h2Efs32FQh/X7fRNazrFQuzsS/NWQp/efTqhAUNve
	 CdLP0g9YmOxIS1UUnWCcWsKp4rF/+6ERHRt14ng6kBAc9IbiZG6ZOZNq5oPO0qBTXhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=WvVOKSP6LQ/kOZKhMEQuylNNm63Loz05CkBBDG2Kp5Q=;
	b=qvJx8lOAoz9G/NgJUAFzrLLK7zGt/ST11mQQBeAQtO2Tsjn0uKi5ZtyXvKlFC7GZ/8Mg
	 rYi52+tBIzcoy2HAxtxLQZxHXq/Goo8HWdC/ZMt9F9bCuc2NvjLxlXk1+OOdMho/dkBJy
	 6NGSGo0w61xZSOqNB7kremB48VZzEi2rx8a53CKb1VQNlmrQKUgyt9TVw/Lrzte+/Llwr
	 xzPP+tb+pjTtTjmAgtpI7XnqYxu4kQMLC9OVpOijQJJGXfCksrWTdpIEdaKTb8oWpgxP3
	 mMkUOHFeIIjGJMPOpnhP0DoDchGKyrxJsxPaK3gBUtWdM1JF/AWwfdnFvIxBGAtwPNQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=dAhBzG+N;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422757;
	bh=WvVOKSP6LQ/kOZKhMEQuylNNm63Loz05CkBBDG2Kp5Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MDmoQeuFz8J4Ox1d9WGxL/Nfqjoz0dn5t5Uk+B3Y423so+iLtIYr8i088oNp2XqSh
	 KrUbd5uzsLoZ77m72xl2KpsajEYtJxQOOSB7OqtxLfWojoB+HxRfp3cgzM3v/F2JDJ
	 51LvblM43LxviW/0ufnVWsOR2WL/WWsf3g4soglHcMALqw1MLO/58I4O9vHmlo5DFY
	 1JE4m3UrxVJhsoDroE8Xckc/DPjFh2voI3fnGgPgKU+rcNCw6ssQKo0dz0LH+0kNp/
	 uu773tNs83Esbm2UmkILsuf3hBdiBXyfnE6Deg+8FKBdYryBZutfOa0O3Nxg0IRpz9
	 1e19veFlAXfJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E9C8C60640;
	Fri,  4 Dec 2026 22:19:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8944BE0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7AF5160808
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gEwJ-oyHRM9b for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB51460640
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=dAhBzG+N
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CB51460640
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:12 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-53ec2cc397aso920324b6e.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422751; x=1797027551;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WvVOKSP6LQ/kOZKhMEQuylNNm63Loz05CkBBDG2Kp5Q=;
 b=dAhBzG+NM0pGOFyEz+6bflr2oDDR96iLwgtHN8RXarKKe3c32QIs16ctSiLwJ0MGe2
 aX42O6Lnad/TAya7m8dIviay9n2zn6oxMGy5sKFi2/d3/vzjK7eTFuzkzCZPYGUTyqLK
 w7QBF1hCsqFVeFHEI7BZHEnipm5YVNDPLK1jQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422751; x=1797027551;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WvVOKSP6LQ/kOZKhMEQuylNNm63Loz05CkBBDG2Kp5Q=;
 b=JmpkJ4Fb6BtzlpLRocWMX7/ne0LHcX5leEgK2M0WJq1NGndcUVSKvEhbKggtKfm9mk
 LDdIyDwahL64CYd8ZSXmZhTU5VJqzwoHAX9Nfw+imtntRExtM94yPkHoI8+nx9WhKHd6
 p277pFdmMcURJzQpR+YLZ0xXPSY6syBdsI/IGeRj0spkjuCFhPWpn6cd+0030jokfnd5
 z7JphCI5TtdzymwuErM8h2khrV9wzJfF7ay3CU7DsTblDNeyUSo0TjBk+YS6b5hRkRby
 mDd4eNEV4Bd/X2l/U67wB8VjuFe1+EXGW9cXWwwH9V172NJyShprolB/oXiqWYkImlct
 6bog==
X-Gm-Message-State: APuU4Z8j/PPGIJpm3PO76w1pzRbppkdbYsEy8kAb5KJIIWP/48pSs1QP
 Ap4k21pYnMcLZvLYOfw9qBWJ/FKmZNNvWbadxsfprGBVCEl+4/bXMpGYOl2c5ybJirasNGRRAeY
 OFieHq0rKecEx
X-Gm-Gg: AZFdTZdGzw+B2zcIEyRHemqZrjm2A5uz6sdCLpCuBhx5tUrJJdCif1T6FmSxsmoRXo3
 nXmhiz0plPzhwHLMwHM9ZRRurdfuhKushBQegVh2BNHYFDlkR5R41QYq+vpG0rK63cDFYEyRZHD
 16r7qiJ3Z206UU/NVVJG7sXq6WKVV7QNl/a1/g66fi/Htk6vrU0Im7i7A3S48s2ud2AotqYWd4L
 tmNJqpy7uVwPcz5HZrnaakDjpoQogGA/5dLF19hfB14L+w4xb+96mfFX5MA0PLa0Bt9GrSd0tiC
 gItVMvqc4hMKPoCKOQL2TTySs1nSFo6sk5gtfQLCdGihsOizGGrJrgoDt2anshDXUQvB/Q8roEX
 bW/dqY4j6M5VIhR4/v/zEvff6zxkMcjFsvMncy5tEHR0g4Iaku8OuBghqVw7ib4gJBQsSoUjTnK
 v6B5xzam2ayMe+zY2HuKahZW+ngQOF1sT0466dWCKoNRasyqQ1E/q/y3ECuRSa/uIFuSmfTOVd6
 P2ryIcjDnr5jcgyE/TpA/Swh54lGHHC49SYMiBteTRmTpuRf/v5NOUYmH7PjyssLhl4tIZatiDi
 TpeN3A4E9TmQ4Y5SguvOOFpfG7MwhLPL/+2SYkxtTRk+HjjNqzzqOPgUHJCHNsv5tD9ox/ba8GS
 eprCnP6wpA69IxJ62q/gzwu/KTmX6zFScMymK+Abg2E3yT/nL87l7hkSz/o7UpXDQU2PAk1TqU8
 CplN/PT6+VGTXfBEmrs0KsMHiVWOxaNdo=
X-Received: by 2002:a05:6808:124d:b0:576:4f95:5305 with SMTP id
 5614622812f47-57f208151edmr3663417b6e.38.1796422751282; 
 Fri, 04 Dec 2026 14:19:11 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:10 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Simon Glass <sjg@chromium.org>
In-Reply-To: <20261116173659.3487973-1-marek.vasut+renesas@mailbox.org>
References: <20261116173659.3487973-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] gpio: sandbox: Constify driver ops
Message-Id: <179642275030.2436782.13325133609379774829.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:10 -0600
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

On Mon, 16 Nov 2026 18:36:54 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] gpio: sandbox: Constify driver ops
      commit: 6dec1e39c527975e028bdcd9a8f27a560a21c908
-- 
Tom


