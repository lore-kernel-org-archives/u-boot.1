Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEF1606A33B
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 19:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ye6JGB4c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfN4H/5J
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10C6780DC8;
	Sun, 13 Dec 2026 19:18:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DRkYDskvT0km; Sun, 13 Dec 2026 19:18:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A963880D32
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797189497;
	b=myBrqMkr5SIujRdFBY+kSgwuwf/2UyNgfq/Bxikr1lL5YQHyk5yczNjnvS3sLK7f8Hx5
	 4zfext+iYlM/acsVJLRxHvVUGyo02U1LsZ9EN0iYn2x+ATYoEcASWGsaqDR9EwrDedvlx
	 4gJUEA8gbAkP0yiyNPUzWgnB9pG996n+Tyx7W7ouTVQC0BZFMiYdTNTpu+41LHlqsh8DC
	 UO4jEXle9UZzNFbAkMJ5kJIOhfV2GMDdylWJGGjt0FkQSN40UL8yUJvz6k0cmT4VNQFZ5
	 nTboz3y3WljE8UY9lah28p8pYqh0p4vxPOJpNN1VWL9AQ0WRhrU+wRkklhEJ0AKeM0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797189497;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vJxeCoimHy2S8s4t6EdmWEbfs2tm+pskpp5l+SpscQo=;
	b=rDST9RLW9kERWgk2XFkAEON3+hPwIcMFlSKebKGGRb3UwD8Jh93adYEkviYj2Ro9KTin
	 hJ838Uy252bflyyhu4Qs2oGK3Tf+omzJFo0He94miZpGLCibnUy1RaV2+/daNFX++d4We
	 hSr1+kJ8w6bUyFh9lsRfYqUUiInClcl4Rg003dK2vWoo0oISdKqvtPANogb8ZhrBWckuV
	 7tg6UP8lfTvW4sRGmKqoX7kpbM0a7z34Qk1wQAUIevZUz2kStwgmy27iVa4HFXVuNjjIR
	 IQnVg37ZMPOvmTJpq+dnLCGTFcoajmNAug5dPU+gygwIiPapTvRrpyxp+g2wavEQLBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797189497;
	bh=vJxeCoimHy2S8s4t6EdmWEbfs2tm+pskpp5l+SpscQo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ye6JGB4cEzjE6kWNkQbWgQrJhROVBwb8eNngTNYkkHsDn1/ffynZHsDxgTXjha3yp
	 7E88C/qSeYc7h9XE0IEYW0x8oZriEuHdgYr2X9sQKqrYFdSfIFVE2tBzGgn5/fZkqs
	 cK2NCoUYnDQnt6Md8mWqvUuYoWnt7OXUqq/udbKfhx0M6Ao6k7gtZW5hZYfruKdbn4
	 a3WwVamFoUsssdLDKmZ3h8QTCY4/nUP+x/3E97K8Mtxyk4e2kFteSm7f5vSQi1zpn9
	 juh980hjGxNicqNlLlMxSPyITeT3rdsJtZaYlOyYiE5E76ueHsuJkq1hMAjbUjcGTV
	 IS2g4wsk4SWUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A963880D32;
	Sun, 13 Dec 2026 19:18:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 24807F3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 19:18:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0A5DF40514
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 19:18:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RUXVUpfobvTE for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 19:18:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 508A1404FF
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WfN4H/5J
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 508A1404FF
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 19:18:13 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so1645726a12.2
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 11:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797189492; x=1797794292;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vJxeCoimHy2S8s4t6EdmWEbfs2tm+pskpp5l+SpscQo=;
 b=WfN4H/5J63KpmJGelpopB2E+h5WLOWpb4RW7NZqVZo0KjIZyb54OUhxgKqJDDsfgsv
 elLn7pieK6K0RG0JdITxGmYcCEpPbRC3JSSvhxDNASDR2xznHm0dmdHUr/IqQzCrmE/8
 LfcQBCAlgbahTN0OujgCbVZFdAC5dBo8xVHoTMJJlRe89EAwk7t7bNtWfc+5zT93JHgW
 /2Ett+eBgnrfuyUfm+O6hiK7F8F/JgLZr+M/SYejCrZkTLLrZXmC/qFTdCQB0khgaSk/
 zT5zJld7da064/tWKCRud5a1dnFg+8jO11rc85hyaJOSLIQJgEsEqJoZ71lrLmXtzwKB
 wzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797189492; x=1797794292;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vJxeCoimHy2S8s4t6EdmWEbfs2tm+pskpp5l+SpscQo=;
 b=iNM7/czMq3afBV1J35QHrBiOxyVVByMkwQnVhwbqQD5DWyHVH3wX1zQxagaWokJiJT
 8zQPjQA1LNoFdJL5ZrA7eGPnY0VQyK8P8RVFEIQdA0EYq04no9wn+uHUgZy9ZXNrZFdj
 gnrGLpTmbbVgjwer1BKquK7FxaS2dfuoXwbtOJxhgwXfap7fWQWrv6IOuHXGQ79pwLt7
 CEDs9b+yH8cF1Y9C5Fg3nVEkEyhVDxRArLKCtRp5jqKDaoSrf8wnquVPA3wRbQFhXkcC
 Z9+DxChRatz2KM4q/R9sUhhoViCNl3VKRzRJ/A6uiuipHbOjUQtAj93pQgIb3tHSPbvL
 ZGpQ==
X-Gm-Message-State: AB4q+uFPsvopE3KyxS34fJwKn9A1hCvV7FhWp7I1/S0d726u7CIqFbGR
 ZNsvChdAr1eMZHmqkJKiLDIlK63RSDPwjbwVPqULWDtet2BP3R9YmvGzqb7wssY5i2LcRSDQn0g
 KYn2WJjEBpmv0/7g3lwD0Lwn1GrcybdqhL2RM
X-Gm-Gg: AZFdTZfAGgSn/mDRzjkmrieOxoX8NgjqYkO+V2tXGXbsYR4fLKiK35Y8Z5j9sud4pJC
 KeeKchKowNlbagc2i23b9zEL0PVcKRFkKWx3LSFPBhGUpQ5s13XcCR5/EcSEM+oHbI/fBeQfACu
 4RTi7UImaAJ3OnDnTSu9Z2qoQXjz3yimBrVWtgw37qCCGffurhRkxDMVxzGxuajMkWUw8sh9U2m
 D8UKaFGfoAgFtFzF0yivEwQM/7ShbIBavT7JtZ1nigdyKQGd6o6Kfi9S7vlt8c3l3ZBz8wAITfv
 CCoLx6pl1UJiA2pW4/pUucZ3uMUKiQBs4smxoCjBVqgy40AFN3FK3qL6OIR1dN3j6ad9xRBHgLr
 9Z1Mh5USHXHk5OaoMDt4YV1iFS+KKpapO2XbLiA==
X-Received: by 2002:a17:907:7b8b:b0:c55:8a17:785 with SMTP id
 a640c23a62f3a-c55edde5067mr261157766b.32.1797189491715; Sun, 13 Dec 2026
 11:18:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261025-ddr-multi-v2-0-b82ff9c860ba@gmail.com>
 <20261025-ddr-multi-v2-2-b82ff9c860ba@gmail.com>
 <a10d5dd9-ecdd-44e2-acce-8cb33501adec@0leil.net>
 <bcfaf696-2aad-4528-9fff-e909c0254b0c@rock-chips.com>
In-Reply-To: <bcfaf696-2aad-4528-9fff-e909c0254b0c@rock-chips.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 13 Dec 2026 20:18:00 +0100
X-Gm-Features: Aa3M54qjSqX969-3NrgT5KhU6zt2ADN4HHUDF1Xm36fl9tI8xHOgjF0KypRw8ak
Message-ID: <CAC928HZcWx-RNAp7A+PxMmEs0HgAkT4jhck08RDzz6JeZRuxQw@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] ram: rockchip: px30: allow multiple SDRAM types
 selection
To: Quentin Schulz <u-boot@0leil.net>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

Hi Quentin,

Il giorno mer 18 nov 2026 alle ore 08:06 Joseph Chen ha scritto:
> Hi Quentin,
>
> =E5=9C=A8 2026-11-11 23:41, Quentin Schulz =E5=86=99=E9=81=93:
> > Hi Massimo, Joseph,
> >
> > On 10/25/26 8:30 PM, Massimo Pegorer wrote:
> >> Allow the inclusion of more than one SDRAM parameters set in the PX30
> >> sdram driver. The driver applies included sets in alphabetical order
> >> (DDR3, DDR4, LPDDR2, LPDDR3), stopping at the first one that makes
> >> SDRAM initialization function to complete with success. This order is
> >> debatable and not based on any specific reason.
> >>
> >> Due to limited PX30 TPL maximum size, including support for more than
> >> one SDRAM type can require disabling some configuration options such
> >> as CONFIG_RAM_ROCKCHIP_DEBUG.
> >>
> >
> > @Joseph, can you help us out here?
> >
> > We are trying to do the same thing that px30_ddr_333MHz_v*.bin from
> > Rockchip's rkbin is doing: do DDR initialization without knowing which
> > kind of DDR is soldered on the PX30-based device. Is there something
> > special we need to do or know? For now, we are trying to initialize
> > with DDR3 first, then DDR4 if it fails, then LPDDR2 if that fails too,
> > then LPDDR3 if all fails. The first DDR init that doesn't fail is
> > deemed successful. I do not know if this is correct, can you please
> > provide some guidance?
>
> Sorry, I can't offer much guidance on this topic.

It seems to be the "secret sauce" you suspected in [1], indeed. I do not
understand how this can really be considered a secret with the tools availa=
ble
these days. Anyway, this is not the point. The point is that we do not have
Rockchip support for this topic.

Did you have a chance to test the patch on Ringneck or other PX30 boards?

Do you know if anybody else might be interested in and able to provide supp=
ort
or just testing?

How would you like to proceed?

Thanks. Best regards,
Massimo

[1] https://lore.kernel.org/all/9d7e9ed8-7e09-4ef0-b4ec-3b85fce00cdc@0leil.=
net/

>

[...]

>
> --
> Best regards,
>
> =E9=99=88=E5=81=A5=E6=B4=AA (Joseph Chen)
> chenjh@rock-chips.com
> =E7=A6=8F=E5=B7=9E=E7=91=9E=E8=8A=AF=E5=BE=AE=E7=94=B5=E5=AD=90=E8=82=A1=
=E4=BB=BD=E6=9C=89=E9=99=90=E5=85=AC=E5=8F=B8
> Fuzhou Rockchip Electronics Co.Ltd
> =E7=A6=8F=E5=BB=BA=E7=9C=81=E7=A6=8F=E5=B7=9E=E5=B8=82=E9=93=9C=E7=9B=98=
=E8=B7=AF=E8=BD=AF=E4=BB=B6=E5=A4=A7=E9=81=9389=E5=8F=B7=E8=BD=AF=E4=BB=B6=
=E5=9B=ADA=E5=8C=BA17=E5=8F=B7=E6=A5=BC (350003)
> No. 17 Building, A District, No.89,software Boulevard Fuzhou,Fujian,PRC
> TEL=EF=BC=9A0591-83991906/07-8573
>
>
