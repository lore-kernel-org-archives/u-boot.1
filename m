Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43187606A329
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 20:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ebo1lCe6;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M643S7Lt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 012CA60678;
	Sun, 13 Dec 2026 20:35:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id APhSyyRy79FO; Sun, 13 Dec 2026 20:35:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5617B6063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797194108;
	b=YcWNA0kDUrCjk+OkxZcnFJjl7GJDkVB+op6uiF/I5Acns2avvQqc4cNblTPZCbl+jqRg
	 OtTxSFIecElJr8b5IBJd+TyGvt4SbYw/IlrWmkEO9EMIpo0gOn4N24vsaTZp3sHgeu+4A
	 CpyE0YSuAz45adnvT3sSaaWrj/3eIDY36DTWQsa/LfBPDBtETmvZ4c7/hCaYp4VEyMDwX
	 bgVOSLg/QfNsO1FcJRgOrftvInQqWzu303mqyQy0eQasNY1zBlGkIUO3fVkl7matzqIfl
	 hcMH3O/4qLxRavtziH3crc4AGzmaUWsWkqMPQsnFmGBVJdLsmQFK/azJSSWbVyy/aHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194108;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EB2clwMIcnk2v4ht1a/obR7Q+sRcicsWO7TwhtIXgKA=;
	b=fI26B4bK4r1l2POKPCECnAIxhZ6XOXs7nHiwawxhjoAOWohcqX7N3b+MYCauSE/4Ic/8
	 1KSu3QZDseZrRDrPCU0AJIFNIA/5f61EbQ79yXvMCtOzpAnHOnhl2i1yCLdgoFJEC2jYT
	 JniKnzuabgydqd2Nh3ioGEV2lRtX5+5NO/hKAEfzbKty5djAli457TOCdZp2xHmctXpJn
	 hLzurE+K2YNm1YREK8GFvPVwIoJEEgRXAYK4DCnkW7J9Y8qkKvYRSH40jQmN3MIOvKLuZ
	 BNkIQ41litHC2psk3dF9y/J0/ulG0Dia9BP5Zv1K9Qcc8AYriYfOFLc3uY9j06l//2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M643S7Lt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797194108;
	bh=EB2clwMIcnk2v4ht1a/obR7Q+sRcicsWO7TwhtIXgKA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ebo1lCe6PMMKQ2QoAb/3L3h5VTinfD11ZsIBEJat9wRLkDwnZmcpNEVbAMqRS5IYs
	 rQqTnuYKWYkh7SO6KZWA2J1fO6tTeGrqAKjtX0xkezAScO4GbDLsw1Gw9J2iM2S0B6
	 DwNQzJCUJtFa3dKjyvJ8OKjMzyny9yUNCdaoHEw6HiHSxfSAvi6FB15FlNT+H8pEH5
	 ZRLGIdFukt/IqvxNpwquLB1M9VnTv1kGne8kSb0xKlAa5lEIxiaKihmjIaoYF8yBGJ
	 PFZ0vycT5mLFoa12Q68M81ocfdyf6Og/cIXTfhcjec733UUXwiztq/k0bduhTgxd0r
	 cX9HrBR6fFQkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5617B6063F;
	Sun, 13 Dec 2026 20:35:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62DD3372
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 20:10:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5423C6060C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 20:10:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NCDFlW6v3ASJ for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 20:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A2AAB60607
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1033"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=M643S7Lt
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com
 [IPv6:2607:f8b0:4864:20::1033])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A2AAB60607
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 20:10:20 +0000 (UTC)
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so1782774a91.1
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797192619; x=1797797419;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EB2clwMIcnk2v4ht1a/obR7Q+sRcicsWO7TwhtIXgKA=;
 b=M643S7Lt+VqHD3NbCVSgtW5sPcnE6VxArMjLKVuoArkF+SegHxIWPahhHlh7say8/A
 ANDDGeiU/70meEk9jZX1CfvqxlJ9XwcdoH3aWKD6m3t+8KSj2phIh/WvKa+evjnHnNCU
 dSwIhdNuplL6sf0ZFVIazjc1Y2l8oQntxRjZZwXGHKPLf8kIxy7nCyN5H5g4sHuFHxpc
 nmLiLALz969jpjI1cCdntlrnmav2lZMcHwbO7PtQdGU8H+I7sVW8/wkvrldkeGUhjyw1
 b5yf+5vuPirXDAd4IFZ3REiqA7eNy9CDuuHKEIN3h5mwS2AfiKrSLMNAW00zPtTy8tDh
 Uy5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797192619; x=1797797419;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=EB2clwMIcnk2v4ht1a/obR7Q+sRcicsWO7TwhtIXgKA=;
 b=VFZVE2XGglH7SFvXNFwEsd8ZZBgRuJr9vCWy2y/FnxcBTMjeO3qPvS8jrKdolwBqU+
 V7qk0LayXZL7EdhkGAsHyUOR9QSNkNBDHbpyfPj5Mad1zliYRRdw6ZFTaXFd8KIMXRci
 xMiNGTqIbh1bNXgQ9ArPMyj/ffST8hDxt4kNEtO4YSSKqGfjNIsqn5wjwu+6uekT8JDU
 AtB5cBDh00aLkNORTmHlOmPX/chUvntBkFrPythX91MtMewysKo2rPI9rUUYPzSjvi0y
 BwmFhSLxhRSG112v20jrJ1f1CBJpu275qDa56G1Y2T1ALSnCAYPw9z0iIwiOFO5kBzbn
 i5Ew==
X-Forwarded-Encrypted: i=1;
 AL+hErFUuEEm07UdfHzlVW52TxXN7MWBu4P51L9uxRh8cyLknZCQLE12m5tb9XDPpzysZ5gWt7F5RnA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGOJCdLlObea70Jvf/4SgmoJJtKLe1p2iMxVaPa7slh4v5PlUXE
 Pndne3FUiabeeft+RlD0UoOpa4TdkVeV3HoDABBNtpLOlSwMp16IGo5XqbE8/vE17McJkxk9vao
 +wMYYtGpGz+JjLBssamvVCoT5DFgwlrA=
X-Gm-Gg: AZFdTZeqECJX+sDM8kFBkCaxB/4gfklsSb3lNWE4WcRDZYHse1d8ivuNDl2/koe7YkU
 veHxYGWjg833VpR0Iv5Xgy8jjclMVIqYhvNBBc//bqfJSZvKxJi2MfnIg3zfTEvahCx1HKuNrLj
 AlA2f8aZG5v3qq6Lz9BPDabvuJ31MY8O4YRB0pQ7sqHgJ0FHtEVeklXKMBhe993JihD/Nf4gojy
 41VHat9wJGB0UQqMwgkEop8OoG/BVos9ec9SUzKQNh5MiCB/PQh/WuPF4nm8x4BUu/L393FqRlo
 19R0mu7mumMM7EGJV52a6G1oXzU/MqWF+N7YVgh+3kz0gh5NJZr0EHGnz51wyi7snQdDq7JpZzN
 o1tTQ2zOr30ZVZOe+qAjgsRC5bTvu8o5J3ojA41FtfNdPy8Ba3mjrlYOk66wJ8dpL5G4G+7dJzH
 AxaK1U16pRwcLZ
X-Received: by 2002:a17:90b:3f90:b0:3b4:d22:8600 with SMTP id
 98e67ed59e1d1-3b8e9fdcc0fmr3615320a91.18.1797192619547; Sun, 13 Dec 2026
 12:10:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210021408.325844-1-pmazzini@gmail.com>
 <CAC928HZUpNU_jj8V3-XOiaNrHNQdUSDrGSGHqHhyL4_dgrB15A@mail.gmail.com>
In-Reply-To: <CAC928HZUpNU_jj8V3-XOiaNrHNQdUSDrGSGHqHhyL4_dgrB15A@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 13 Dec 2026 20:10:13 +0000
X-Gm-Features: Aa3M54oAZGFWEkdnSuJgemLJlNKohBIAmKgMLNHqCcEG1q1_OX6PBDxT_Yr4W20
Message-ID: <CAAxh=jvpT6+LJ=t3pw0usk7vsJdfCD=THmay4OOnkZPumDg9Fw@mail.gmail.com>
Subject: Re: [PATCH] mmc: dw_mmc: Use the FIFO without an internal DMA
 controller
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Cc: Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sun, 13 Dec 2026 20:35:06 +0000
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

On Sun, Dec 13, 2026 Massimo Pegorer wrote:
> I would rephrase the commit comment to state that this is a limitation of the
> driver: because this driver supports DMA transfers only when the internal DMA
> interface is synthesized into the controller, any other DMA interface
> configuration (HCON[17:16] != 0) must be handled in FIFO mode.

Agreed, I will reword it in v2.

> Moreover, just below these lines, the DWMCI_HCON register is read again to
> check 32/64-bit addressing. Therefore, what do you think of something like:

Sounds good, v2 will add the defines and read HCON once.

Thanks,
Pablo
