Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC35606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 07:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DXJ+3od9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHpocouw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F275D40C2E;
	Thu, 24 Dec 2026 07:33:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zi2bu0npqlKz; Thu, 24 Dec 2026 07:33:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3AEDE40BFB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798097583;
	b=C6WoPOPTJefX3TvwPTXvMEGwafKuiTtWuxbWcmkN0zU3QQb/DgiZrLKggDZJiIzqCoZs
	 wYMKwC/zfHQvowkjW78ts4w1uvFpIRkI675GScAdGdgGrZsm2YyXqawazG7Cwfoz6m+GH
	 FM7vJtJ3AhdQrXRKVr0B0enTmp+eFN72OvFsoGwIwKKFTcX365uMwpNM6gtq/RmAyVWGJ
	 LPRP2DCRlAoiW2GCDKvC9MCzRKSGIFSuvYLdaGEAXWnEvN3keWTAp41X7r6HlY0Bxh2nk
	 nkDd6tZpEc87JIz1ZKHcE4yhjHufxjb7FJM20cjEJt2RtkgKOBRAqnGZoPQhuhmBbHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798097583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OTBjNPiuQcLCSL3ZAVuLnx3aLG7l45F4vv0ng2LrArk=;
	b=hZSukbm/RduFESfUVUGWtWenWfjr9Q/aaInqHXhdHDUTLSzbj9iOdSjgkD32LHB52dtd
	 GT5aKL9XtcIYfT/wuz1vXLTS7B1oGYPUWQUOs+osU8i7uWvzfYhcaPm9ScUxB05fUOblr
	 gUGhOuQsUE1FYi85dk2EXHlJWRDxRSFUMdKrhnH6+vubDYEf8uWU/F7Ig+VleRubJtZ4H
	 eisHybgfLyWbXP1L2XoGPejTcDe4QTMFIlc+cnoWoX4/e73tn01f5J3xB0/Ir8SBlAQR0
	 bkxQA9c3Ug+Vwul3sOEjACuQ7rcPugu1tJRm4dTBZLyG5y3w+uJPbYUPIVmU6X8RQkw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798097583;
	bh=OTBjNPiuQcLCSL3ZAVuLnx3aLG7l45F4vv0ng2LrArk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DXJ+3od9WsXfh0Hvz1fsx2R/OXmJsYtfRuq+a82Zedza4ZLJ+KspZjspOZIhDTkXY
	 KE+Bn7gMTxJbthawhTkOkpJgpklv8OIORE60/TuVR8fgsi8Jd1ECzVPJljQkp8JZ5x
	 FV7j81pE+WUhKINnRc/lyXiEKqh9TWWw6HpCip6uqekFxl8czMpVdkEprkUO3a2386
	 Mt/FzMbUyHovnMYPJ9Xo9exZHM4ky7Z0rqSI86FChJ9pTYCRfAnuDezOZhFAJhVay9
	 FdmOr7fz1ZQ9UrFRHcswIOB0NE8Xp5ibgHoM/t7kTOphywOnE0I1unv44aHMw75PPy
	 1+H+0iDDZZlqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3AEDE40BFB;
	Thu, 24 Dec 2026 07:33:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8408B3A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:33:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 75D2E60B92
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:33:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PFxAyygYPuWC for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:33:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D130660B8D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com;
 envelope-from=gigadevice2025@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fHpocouw
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [IPv6:2607:f8b0:4864:20::631])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D130660B8D
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:33:01 +0000 (UTC)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so14149555ad.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798097580; x=1798702380;
 darn=lists.u-boot-project.org; 
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OTBjNPiuQcLCSL3ZAVuLnx3aLG7l45F4vv0ng2LrArk=;
 b=fHpocouwKrHcMrnwRyopOGIjn0Vxhdon0vTtRCiTpVttAbvs4GdjyXIJahuabcr9w2
 fMBOYNyxDuQAI0iNfJQD+Ml2iFLpe4+xtcsAPjrBttq5vZED80xTfB55V/vedDcAaLeN
 +0bhfLC8bGqtKGZWIYBG3nWqVUwlKoTV4yo29TcFq+lkMLTwJz2ydQuOCmpeO/+yKrPc
 hzD+M/NoIwSa2nLYxz+GDnMhh5hCRBtb8eWCH8vngDNFh4NFRuwQ50eZ4D9hzlG9eAfM
 p3fwb/JMfqZ+Eaui0d2CsKH67eJshj9Fk9Pj3leGl1bcHTSoLblbfNb70ctMnFOrMUza
 vg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798097580; x=1798702380;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OTBjNPiuQcLCSL3ZAVuLnx3aLG7l45F4vv0ng2LrArk=;
 b=TI7ZoJG6MZ5Rl/1l80w7kBK8LZFgmQAIPryDr8RZcR5uOd2RZp+hvtfEXKtRGi74X+
 UKCjAnIapU0u0+lcI47hX1Bcr8goZU9Zv31ZfaugFZ894OKSFYPE9EXMvkda7WBOePM9
 QiBaBGMoxUrExwZnCUBZkDShQeEylTD83ZKW1oZ9Nbe+DOn9o7Efea7L6uF5OSboJqtB
 f8PDuM9Qmd5cXjlMyKD6n2V6CwtYx4AVRBok5owTcnzzGL0f38u1NP/TFrL7NI/DnG56
 EFj8aO6PVJLgIorsqxjyw7VrXV/6Mp8AJ3WkIXoKEgPEN2MoJa/qR4Lf/xbqJ1YyF8uM
 up2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF07rtyd8UsR7KTMeN8a5hawnbs3NJ9wnKsIhAy2HoYlNQsJuUleSmGt0yJDBO+Nsy7+vq5kaY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF3s+Q3ya/F7gIgsqYoCVl6NdDyxmHhcvrQYIie8/6hXQeFdmlm
 hMZGA1JT5RJGKyssLMaXzy/r0hwDwkVQSPpBHOyhukezb2/QGhN2qMPK
X-Gm-Gg: AZFdTZe1uUOydSb1zXrdqoaW4HvH+c0yPtTJtOwDMI0toFBtK6B7Es7ooaJEY2THuYA
 yIXkncCOXLZSRZ5oCRKX9ZLZ9xFmYnphOusxgICyNRSrThULMfwD7kxo3rK+73i1npW2L2Vnqlr
 39x901a1V29meHe06Ps4Nl802E9wVgr6IIjxJztjnAjQjvAd9wXa5Yxs/SJSwCLOEOXMy+zZ6nu
 10mrqS4Sn4F2GKl5TOmyw2Mjivf1HeTJNJ/svQiiiq7mFe0EaNoRFWNGQaceA/5ZokfPX7XAvGV
 m7w2jwblTUFT/ADscDQUeyPldeWUOaljBROJ56fsYv65Vw2bhe/gkGFbkd27BiPm6XpEQWnkK48
 MAmh+YFpjqiEZaNzoiboqHXMpdx/NFZPeKpnC2MsfM5izULFW+zC9T1SfWpMVcO6rjaIMvPosZo
 iTGgIh9pWgZZ8FOaXRQhtZBW4eTAG1EzAzdm/EE9vIxga+zfOh+g/vOy6tPlRMO89itvs40tXAx
 eLvE9rqZ/4r3jIVcmZ35xMnD6nfkyJOB0dsiUH/lNy+63/kiAzTMOPMpS0hegjdVZfsYTSyRFWX
 eE77ODQOtKrXyL7b7htArDT/HPvzqHmsg4zmaicT5r6CWCosalGmHVXN
X-Received: by 2002:a17:902:e80a:b0:2f5:a229:9b2e with SMTP id
 d9443c01a7336-2f77237b451mr65362505ad.25.1798097580462; 
 Wed, 23 Dec 2026 23:33:00 -0800 (PST)
Received: from [127.0.1.1] ([218.17.198.186]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f792a6050dsm33989125ad.5.2026.12.23.23.32.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 23:32:59 -0800 (PST)
From: Teng Wu <gigadevice2025@gmail.com>
To: Takahiro Kuwano <Takahiro.Kuwano@infineon.com>
Cc: Tom Rini <trini@konsulko.com>, Vignesh R <vigneshr@ti.com>,
 u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
Subject: Re: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55
 series flashes
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <179809757695.756292.10240658252164750726@gmail.com>
In-Reply-To: =?utf-8?q?=3CMA9PR03MB6724382E1D9638F4B49176078D9326A=40MA9PR03?=
 =?utf-8?q?MB672438=2Eeurprd03=2Eprod=2Eoutlook=2Ecom=3E?=
References: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
 <179763099233.1640626.3587769104057394019.b4-ty@konsulko.com> =?utf-8?q?=3C?=
 =?utf-8?q?MA9PR03MB6724382E1D9638F4B49176078D9326A=40MA9PR03MB672438=2Eeurp?=
 =?utf-8?q?rd03=2Eprod=2Eoutlook=2Ecom=3E?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 06:49:18AM +0000, Takahiro Kuwano wrote:
> Sorry for the delayed review, but we shouldn't add SPI_NOR_HAS_LOCK
> flag. In my understanding, the locking scheme in those chips is not
> supported in u-boot.

Hi Takahiro,

Good catch, thank you for pointing this out.

I missed this because I copied SPI_NOR_HAS_LOCK from the neighboring
GD25/GD55 entries in drivers/mtd/spi/gigadevice.c and was used to
Linux's spi-nor SWP support. These 8 parts use 4-bit BP (S2-S5) with
TB at bit 6 (BP4) and CMP -- which Linux supports via SPI_NOR_4BIT_BP
and SPI_NOR_TB_SR_BIT6, whereas U-Boot's spi-nor-core currently only
supports 3-bit BP (BP0-BP2) and bit-5 TB.

Since the patch has already been applied to u-boot/next (commit
aced9bfcd330), I will send a follow-up patch shortly to drop
SPI_NOR_HAS_LOCK from these 8 entries (including reverting it on
gd55lb02gf).

Best regards,
Teng Wu
