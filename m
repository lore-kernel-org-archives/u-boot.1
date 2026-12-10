Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5778C606A32E
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b7JkvqBy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hb6emgz2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 35D9D60684;
	Thu, 10 Dec 2026 16:44:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bOOJag5fn0ee; Thu, 10 Dec 2026 16:44:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A94660B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921092;
	b=dR0nDmm5Yj81CEYLWm14TTzIszXDRJqt57XDvU8pJOMTmo+1GBm8wTOTu6NVHiz/iPrV
	 phwjZKCvUP4vkJEr2Pxugbqapn8ZzgSDl7MTwSjAbvH8X9oM7s8WN5JJMiPIjPvdfIeuN
	 KiQg5TxLTRSvibHqrXq3IpCKamkmH1gsCX8mCyRhott6AYjwtldUUFSDPCumJcBHoq5KQ
	 DfksT/EPOb6UQFCCiLmkHEZQQd36FX0WV1jFs0TkNohyzJfvvxEjidhbzH8HpNI5svTKX
	 OMPAXLEzbTa+4xbzw2OKaa3RNYqszKTLSYhMa44Vt/oTJT9qFksAYTHZF2uKeOHkPGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=r1HAOCJX2eHpU0DqxR3XgOmKjPPDVVt/KNfvn+vgetc=;
	b=IDdw4pQLWGjiI1J09XOMuLVF308Z45NZs8ESQI/SsqhYGkGj6VE0c3ivuCbTVuPjntO7
	 xpHQQU7YjAKttuyF4UcLHklGLDXzigJ1AyqF/RQxTdRWJWXd+8aKNTQLxQSht25kZwb/F
	 1wYIw5Ng5D5Rp6MQ8WvXt/wiT1SEjbzlHG9VNJYMQQ48gUZW9Gee0T3TUOq0gtsNjbKl/
	 y4Kj8ZJQ/0BSl7BegcDhHxIS5tFCwJWTJk3NYx9iUWoiqBsG/x7cbKmVeF3MS2gAAlBHW
	 S9y2W5dUnA8nJQVNPF4VK6WLE4qh9q8MCXymc4tsD2BW7y3sZbYwD2f2GgtqVlt7oeQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921092;
	bh=r1HAOCJX2eHpU0DqxR3XgOmKjPPDVVt/KNfvn+vgetc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b7JkvqByARI/AdS9lAiOUtTfPCNbLl/kpeGUZ3P2QtyF3EbUmwvEri9Ssh8ncoi6L
	 Tkq0SnCoXG1se24EL3daAckyKSA62Eh1t9vgYx0oILYHd9Hjjrrz2pahnBEb8xpy39
	 alNsTwaaOUHQ0CaP2aBb/pGO7NokpyuE4buCvq3g747HWaRCvohZhLByysJkaPkQbN
	 Gu7Inb22BKHCvsOwzgiKksRY3cBOoV0T4Zt0Cz0Rr3C0jVAqZXPYCA+QAB5mPBRxci
	 tKaTGJwnCQH3xfQ+8BZ6gAlEPKPcUnFFLHOt69HtfstfKUmU/N5cwm7DxHJgfqPICE
	 NSU8HBDldQLnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A94660B13;
	Thu, 10 Dec 2026 16:44:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E1EE2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:44:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1285C400A7
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:44:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ksJ1hTBI2x30 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:44:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 02331400A8
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::936"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::936; helo=mail-ua1-x936.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hb6emgz2
Received: from mail-ua1-x936.google.com (mail-ua1-x936.google.com
 [IPv6:2607:f8b0:4864:20::936])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 02331400A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:44:49 +0000 (UTC)
Received: by mail-ua1-x936.google.com with SMTP id
 a1e0cc1a2514c-98fea7e52b7so386923241.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796921088; x=1797525888;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=r1HAOCJX2eHpU0DqxR3XgOmKjPPDVVt/KNfvn+vgetc=;
 b=hb6emgz2dMTzG0/TNs5m7UH7Xg7hcEAZ9M4j/Auwm5ot0KsQzIDphbnkOwN5tI3B9O
 7YOoF4csB0mFXjEmlxIm3LcliIWh30pySoQNyZcWQZcB7L2DVxb2lW59vo45zVxZON4a
 6e0DoAEl+V4jFKQdXj76XkIBYyM1SKz4niTGUirkEhxsw8DbUmN0unTZCH+yhtRvlp9Z
 NPFqONjNt24kdwyXd7OY2daRzr/0PEEOAM3NRIl9MlR/BjmeXdiIr4P/nFuux1KdBPwr
 VqDzUziUDB5lNL8zXzdG7AfK964JlImSX/vxD8C+Kfmyq7/fSS6h21D9QpKH25lzl9cH
 qOwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921088; x=1797525888;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r1HAOCJX2eHpU0DqxR3XgOmKjPPDVVt/KNfvn+vgetc=;
 b=FWt2401Z2Hgyfewqpqm9NIwVlteq0wNgvhLcw04fZ9Ct5e6+ng4nsm5CW3b06CvVUn
 lUMwzjM+aWp4UCeYcTKz3Ir0X4Zyk+VebidBzaPhql2RVftvGgxn1ShLRa6Aub8N7EhW
 1E12u44kZ4BZGhK0RXc5DpqIYXokYJhGxd3i7FbX9BPG8rpxmXvjjYAkSPYy3sI6f+Ch
 xfgrRVATcq0D0r5fe0OCZq13+91zMoB75GS4Lq39qlyuHlmvvi4A/rh45LhbWoMA6x8C
 qfRFyZYUM1X5kjEXCZ804rYynaoN+O0mqFZeqLxTW8P6l1ABECtGQxnHQLBPPXlWfdg8
 8tsg==
X-Gm-Message-State: AB4q+uFDzqB0QJrZoBD50vVpGuBeRjyWhcuGm9iMi5gbS18dilZ/YEc0
 iujvLkTQG5CXwhAMZnHc4cLYUfu68iEtnW38/MvkP7BxqNjyaK8ogpk6Y4Cf9aWR5eRBnw2/cBG
 KviTHT3hxyF8NNQZsFpdCYpRtPofPxy0=
X-Gm-Gg: AZFdTZf72eA9ptE4l6Vhp+z4EMCKqv4TDMs5IztBV0MjDRP+CVTFsT1pIaVGTxjs02/
 TVZmnmfqQwiHkBSyMt7FwjmOeXbxSEirM6Gr2LRm0UwD1KKUQ+NKhakW8+HZBTi5882H5mFQrdz
 xPO+htufrh/qdI1Z98LQ7NSHeTjqUWJPulvByg8Fs6Unqws5J/PugRj2hDsywhkRQhBAzQn2NAS
 oXtBF6yV0Q3lxbtFpLEeqiNzbIaDIp3f4iOP1+iq0FQcx1fOBJk7yOePzTrif3b7BhxHLfb/81E
 AWotU6OnpuFbau35hWwsH5U2XPPG98BM4hRxIj7vx6ufLISGzOoinzhwXXbrcNrkIuyVZURV8hy
 VEYEdkjGsgSfNNt4A1tS6pWEpESMjT+1x6ijAohQAMaamwc7JcK8qVGx2ZjYxNh+ihmu8udXaKv
 GwW2mZOCG3uc3UhAZq4CV753gDdzmVZtA3sEak8ZMl9PcQfPhT1hC0KaRU7h7j0g4vnEYhSHAOk
 MV0WCFgPm00PSUqWzHPJ47SdRjploV7AJSpfoonk6BiNJdPY6TS
X-Received: by 2002:a05:6122:1811:b0:5f0:4f22:b3f3 with SMTP id
 71dfb90a1353d-5f05335e4a4mr4139948e0c.16.1796921088220; Thu, 10 Dec 2026
 08:44:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208035249.264075-1-dolphine1209@gmail.com>
 <CADvTj4q1OsO2qvXOqEzA+-REewMYh1EstAr878NumVhcxqQi2Q@mail.gmail.com>
 <CADvTj4obpVoWXeeFR4SZDdvZKVD-Z2Np7FBDn-kTqg-aiZesSA@mail.gmail.com>
 <CAJDWMwSiwpuhOBZn-wGwR6i2FTvSUdRZ4mrdrFACa70t+zfQjQ@mail.gmail.com>
In-Reply-To: <CAJDWMwSiwpuhOBZn-wGwR6i2FTvSUdRZ4mrdrFACa70t+zfQjQ@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 09:44:36 -0700
X-Gm-Features: Aa3M54o8Bg7rwiAbPGULinktFaJvwL3on4XhYBpvRwYDCej-WIFSxaWKwXIjC64
Message-ID: <CADvTj4rAeszsv96-AbXOpaXMyUoctFSvfLAhyg0C_9gWt-A0DQ@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: fix Toshiba 43 nm SLC detection on GoFlex
 Home
To: Shi Liang <dolphine1209@gmail.com>
Cc: u-boot@lists.u-boot-project.org, dario.binacchi@amarulasolutions.com, 
 michael@amarulasolutions.com, trini@konsulko.com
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 9:25=E2=80=AFAM Shi Liang <dolphine1209@gmail.com> =
wrote:
>
> On Wed, Dec 9, 2026 at 3:50=E2=80=AFPM James Hilliard <james.hilliard1@gm=
ail.com> wrote:
>>
>> On Wed, Dec 9, 2026 at 1:29=E2=80=AFPM James Hilliard <james.hilliard1@g=
mail.com> wrote:
>> >
>> > On Mon, Dec 7, 2026 at 8:52=E2=80=AFPM Shi Liang <dolphine1209@gmail.c=
om> wrote:
>> > >
>> > > The Toshiba NAND on the Seagate GoFlex Home returns the ID
>> > > 98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first
>> > > five bytes and bypasses Toshiba's extended-ID decoder, which
>> > > previously selected a 64-byte OOB and a 1-bit ECC requirement per
>> > > 512 bytes. The five-byte match instead selects a 128-byte OOB and
>> > > an 8-bit ECC requirement per 512 bytes.
>> > >
>> > > Add an eight-byte entry before the TC58NVG1S3H entry to restore
>> > > the correct geometry and ECC requirement for the GoFlex Home chip.
>> >
>> > What's the complete model for your chip? Mine is TC58NVG1S3HTA00.
>> >
>> > I guess I should also use a full eight-byte entry?
>>
>> Added the full eight-byte entry for mine here for u-boot:
>> https://lore.kernel.org/u-boot/20261209-submit-toshiba-tc58nvg1s3h-id-v1=
-v1-1-999b3cac40cc@gmail.com/
>>
>> And for Linux here:
>> https://lore.kernel.org/all/20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1=
-1-c783ab628c0d@gmail.com/
>>
>
> Hi James,
>
> Thanks for addressing the regression by extending the TC58NVG1S3H ID matc=
h to eight bytes. I agree that this is a more general solution, as it preve=
nts older Toshiba NAND devices sharing the same first five ID bytes from be=
ing incorrectly identified.
>
> I have now physically inspected the NAND chip on my Seagate GoFlex Home a=
nd confirmed its exact model number: Toshiba TC58NVG1S3ETA00.
>
> The complete eight-byte ID is:
>
> 98 da 90 15 76 14 03 00
>
> This confirms that the older TC58NVG1S3E and the newer TC58NVG1S3H share =
the first five ID bytes despite having different OOB sizes and ECC requirem=
ents.
>
> While your patch should resolve the original regression, I am considering=
 revising my patch as a separate model-specific full-ID entry for the TC58N=
VG1S3E, similar to the existing TC58NVG0S3E entry.

Yeah, that's probably a good idea. I would recommend using
TC58NVG1S3E following the existing model convention.

> This would explicitly document the device's geometry and ECC requirements=
 rather than rely on generic extended-ID decoding. I am also checking the S=
DR timing parameters against the Toshiba datasheet.
>
> Would you consider such an explicit entry worthwhile?

Probably, mine needed an explicit entry in order to pick up the proper
timing configuration, in my Linux patch I also had to add a match to
toshiba_nand_init, I'm assuming yours likely needs something similar
there as well:
https://github.com/torvalds/linux/commit/0ee27d8e4c99765215d906b4ea1fb6bf7e=
9650d7

Having the right timing config resulted in a very large performance
improvement in my benchmarks.

>
> I will test your patch independently on my GoFlex Home as well.
>
> Thanks,
> Shi
