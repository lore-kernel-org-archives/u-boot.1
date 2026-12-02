Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A46606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 00:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BT/T9DyB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFywFQDQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C4E8F81F1D;
	Wed,  2 Dec 2026 00:12:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7TC5rtVCjmkm; Wed,  2 Dec 2026 00:12:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F010981F25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796170376;
	b=k8K9BBgZpQNskf0vpBjXE1wdKa66gkqA91MuV51MQYQ0qKuMPcJEfXVDXINExvH1pMTp
	 yjK1qsvQ8N49sz+EoHQIyJJbUsbj3QKMUTs+2X7OD0aad9TlB5kbA2IJfe/37lsJtZ5mw
	 jgrYOh3V1fAchOZnZk1IN+5V2JAXEd9De2DKw31kVG7+ood0ekn90xdn/xKP4rk39KGpF
	 8bOvEazdWWWaJmL9GpVPAX7SD8URdamU/hH9NdfE5zcSnJY3nJIFB+vD388gUIxeVBObB
	 lbIV5MF2vXBPxxLZe7gXN2wOld52P6UJZGCUYbIVovP094S9x9GipT4ZXPJTbEjY7bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796170376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bAubI7qEqxKPqxptVrumACmsicLDn8kfm5u1Ed6oOxg=;
	b=FukwDlHSwX+i2Tyh2mASRIlDCfAf2ThXYQEH6SZsLGTtZ+zbZ14rH/4KcG78xerbotfM
	 iKtA7u8o8g9wmIlYYzKpU/bNnLmLv5geq1Hjf5CUXBqL+UkVcPwt2r0/amN/44tXFnmTK
	 91wxb0YRK1pHTQ4IHmGD/HxL9SW7XciSvPoEINOdkSbkqxjXvxmbKLmEsdY2KA5NXayiY
	 ccM5pQAf9n+yMg3V9oGkMB45jhzDl+osO2nj3zybsGVxn6UDg67RuxKOEQQnw3mXnq2pi
	 mep7slnIC6BkRyIAci0ZV3Sz2Q1y5LqSnqt3uwX5y7p3/WAI9bW5XSdF4ZIeCyMx9/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796170376;
	bh=bAubI7qEqxKPqxptVrumACmsicLDn8kfm5u1Ed6oOxg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BT/T9DyBhfzf+8t8r7oy9j72grrvOCHjU6c705G/AIB6qoJEG3BzqOKgS0X/CgSn2
	 b9U3EdNYDW4rYXa/YbwdCg4fVXH/Pn3DD4aA4vqU3DC/mbIi5Pxq4Qn5amVN4LqGtz
	 ogNUPzMFtWlUhhas8Fjmt8nIi2fBJJqKRVEU7qJnz61hJ56tSmu4nTgwd4ePkVQa3E
	 8qI+pdMcwPTxdHa/sAG5OP24AUcAYxVg1dPLwSfOGyb/hYkARCQrjwSuEBbBtT/XUp
	 QCqKfNCRLzqi6Cw7EWpflfqLQ9Z/8Q/ieHohmHtn4Dvknx4P28+hTl3Yvl4gyNkMUV
	 +uoX1+/OB06YQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F010981F25;
	Wed,  2 Dec 2026 00:12:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 91A8A325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 00:12:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7783D408B5
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 00:12:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0b1hElXz7lOL for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 00:12:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 37ACC40640
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::234; helo=mail-lj1-x234.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=pFywFQDQ
Received: from mail-lj1-x234.google.com (mail-lj1-x234.google.com
 [IPv6:2a00:1450:4864:20::234])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 37ACC40640
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 00:12:52 +0000 (UTC)
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-3adf87fc0c6so107287121fa.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 16:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796170370; x=1796775170;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bAubI7qEqxKPqxptVrumACmsicLDn8kfm5u1Ed6oOxg=;
 b=pFywFQDQVewnMx5VSm2kb57OGJ7EoX0fBvShv0laX+F2ITtxsMLhT2t7v5AprtjMsm
 kFr27kdTPSp46kIN2ztZns5fptcZ1+pW5ao9qlP7lizegpUwqdxJE+M2Yqt+b42kuiVd
 QI6Y4Ntkq0o9wlGiXenkDiSGkPiTopZMgKkE/w9YgmDT3Qw82K+TZWRdJm2fKQSJfxNx
 WJrmXvdvC0Usp1UQ/NxMJK6Fy2PRrzDnF8fJmjJl5rTUqvuY8klBlC6Rzz+8VZ2bz8Z7
 I7HiUjQE743RAP3HAWSVTeuFgogfj5CvvT34Y8Rb9XdDVVo5+0FlFRpB5k78TlGOypBd
 sujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796170370; x=1796775170;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bAubI7qEqxKPqxptVrumACmsicLDn8kfm5u1Ed6oOxg=;
 b=s3F1XAzcJypSVshLmSugnhIqwmI6CV6zslx5PytNpstzi78vEobH3k80lHaIzC979K
 28pynyKaF/82dUuAhlBXY7wl6XSDo3kXih2kvl+bTNMKajNGVGKt0FbrtToDrLOkeBLK
 TRu6A0LkgaBxUsLcThsKvL6q9DcMjaJFfEusBbnuRXrzIwuqW0n10Nn/ZzlmUsyowh9f
 7Atw7wCXPBJ+rHnx3k8Wk1sRDYI0IuGfglUrGohMrZkj/zCuxs9Rz+1h/skgLdBbZIK1
 SCQxBdHAZPFzM2H7NhjnIizRO/abBpOWvFpnk5SzR8ALyKExFMwBqKJIMT6iKMDB8sa/
 zZzw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJmCq6KCBWuS5fbKrsSa5PmfxWu8L9YWd4RGIT0BE9edYVlDRFoYP2BVEpR1Ep7XzyVwX1m/k=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/VKUZgIGF9c+oTTXCqNhD+e7b4uZ+ubpPgMBdRr1F88a4nElYq
 3ZMlwJf3SnwhyD6pREyanwHQ7pcBMYNYUghufyI6LCfPNlQapOqhX4Hpib+bmKRoZPfA4nq303b
 0l4cZ8KEAt0Aw27v6vqgmbAf+BtyCevBVrw==
X-Gm-Gg: AZFdTZdnavqh4gjJstWp2KWo59KG6CP2dE047qOiCvbEPJVequ6IcgfiGbI5l2W8/6K
 1CKkk6uk8rHt3k5S/izVaW5DsD3fu6DYFjrQqrvDgAru/McA6tJwtnuu7D5H+OiSt5kfAFF6yz4
 eE334H/a2h7XZ/1SuwRd+dHKv51saSdUZru8sLno7d5UOmoT1AyY5Z4i5MHJO4z8Ick5P88W6vv
 f8kMc/5WY5nEjATZPxs26gaGIxCfr0utSo/UGnQELPmjWOytxJNuCDh0t7XoFIA5oh5pwhVP+oK
 fGmftfeSPhqmqFWE6NVJfoZPRKyXjFAu2KMJB27oAvWpMNxGcKIbI2L9HbsUXvza+tuFwgh1a4a
 h3XhF4z+uqsnf/HRX+ybqpcXHPIQdDJdrSfpKJAFsyM9FyE9UeoshLJ7nSqaBQT77LHoeuRZuCc
 T5R41/Ij4/geKoj/l0FGVPmRI34A==
X-Received: by 2002:a05:651c:211e:b0:3a7:6090:e0b3 with SMTP id
 38308e7fff4ca-3ae7fa20f70mr140645791fa.20.1796170370051; Tue, 01 Dec 2026
 16:12:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117093953.3812080-1-sergio.prado@e-labworks.com>
 <179616822189.3054856.3006899613153673868.b4-review@b4>
In-Reply-To: <179616822189.3054856.3006899613153673868.b4-review@b4>
From: Fabio Estevam <festevam@gmail.com>
Date: Tue, 1 Dec 2026 21:12:37 -0300
X-Gm-Features: Aa3M54oBwOI11r6v9zw1CcqjOihKOAPmP10O9pptazesZQFzzfXH-t44hz-3Cvk
Message-ID: <CAOMZO5A5x=r+fFSZwHvRFkAVFke66q-K5WwhjF8QaA0=EQTNaA@mail.gmail.com>
Subject: Re: [PATCH] binman: nxp_imxcst: support PKCS#11 URIs with
 percent-encoding
To: David Lechner <dlechner@baylibre.com>
Cc: Sergio Prado <sergio.prado@e-labworks.com>, u-boot@lists.u-boot-project.org,
 sjg@chromium.org, alpernebiyasak@gmail.com, sbabic@nabladev.com, 
 uboot-imx@nxp.com, marex@nabladev.com, jeremie.dautheribes@bootlin.com, 
 trini@konsulko.com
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Tue, Dec 1, 2026 at 8:37=E2=80=AFPM David Lechner <dlechner@baylibre.com=
> wrote:

> Hi Fabio,
>
> I recently volunteered to look after binman [1], so happy to pick this pa=
tch
> up, otherwise you can take it through NXP.
>
> [1]: https://lore.kernel.org/u-boot/20261130-binman-maintainer-v1-1-dfc7d=
f20971c@baylibre.com/
>
> Reviewed-by: David Lechner <dlechner@baylibre.com>

Thanks for volunteering to be a binman maintainer.

Please take this through your tree.

Cheers
