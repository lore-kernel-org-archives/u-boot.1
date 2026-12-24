Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A493606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 18:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sgFYlWo1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVzTr0We
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC55960627;
	Thu, 24 Dec 2026 18:05:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZVevdMutPziT; Thu, 24 Dec 2026 18:05:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A0453606CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135511;
	b=KWXv7/jZh6e/JHrFfUyZ/CVCsd99o92BZ0WcRafG5GLP/zrX8WpgjPpVEHkHZjINsLR7
	 IlMq01998kx07e+72hzF0Jab7igGYmfoaMJdTmp7u3YAMpfKxufqSPgsDjrItb5ePDB/x
	 EMrTKSrTSurYU+cn2rjt1aVLpeO4znLVXQtycPDuhlmi7CkUUbqWSUNjoAMvzcH+Cc26e
	 BzR4bcgtlCRbIQSpoYjKGkRDP3hhJE23APBbM9HVQUMZci/F9KXYcWXHrd9NXK6UWSfmV
	 01U+E34ecWtpK9vGaPBj8cNEd5B7E63fhhbz2XgBSsq/1PVfMCpQVV1Muig+imltDRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135511;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jgzyTca1OJn5mAavJuSH99lSpNRsLmpVzfdGO2Qr5cc=;
	b=rAytlO1NbUvHWkFsxVn/USYEj6eFkYL2SGXuYedIuk9/WVJyyof+0iA/YI9xAWgxoBz/
	 zMM/H98wH6+8rE6OHN7bb0d3q53VGb7io/ukuk6uIFBnHcH4JIhGanj79sqPoSIah93c7
	 K5N4JKPb/BJV56AysiNSv99ZPXE2ltFgAahLzBdjdq8ch7gehHolCTeg+yMe71mAaBo2C
	 S8AWZTDV3JEg38CxlAc0cPiJQ/SLAZM29+6MrDngyrwJidkEwPItsHGu6YM/cbIKi0HR6
	 IuTdzrAthJTyDn92su4KoSBEXpYJtodDTjLQdeTJt1H3wSSQ+Cxv4mQHWoepn3DZLeQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798135511;
	bh=jgzyTca1OJn5mAavJuSH99lSpNRsLmpVzfdGO2Qr5cc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sgFYlWo1BdXVmfvTtBz0PsbeUpjpxYSY9SX1rhSJm3Cpnvkm6GzkhXKOYklpb6HHj
	 cKdPJrJb0C73kXwBpUxaR1dcgbEuuR0shZNysV/0nT2G1oK6K0qhfIxir+dSillFJe
	 Xsb5meUkuFm6ahDJH1SqwaqM2SxOIWcsbJ+EkaMv1GmVGvalWKf5CUdxhT+HY1uC6h
	 sVs/PD8TEoV7JsL8fMKRXwAaU5A6gtP51olFlRUssmUl8dcRQCUvJDQ1mioDgTtVQR
	 cCCyUDg4H9/t157ZKUluh6SDESrOQJwcs3V4RHne7o0R1R5+qYi/6QdHUIUn8f9kZJ
	 v+FVV7Tq7iPJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0453606CE;
	Thu, 24 Dec 2026 18:05:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1875E2F5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 18:05:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F0519408A5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 18:05:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id di1lnUsn3CGc for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 18:05:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D22AF4074A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a34; helo=mail-vk1-xa34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MVzTr0We
Received: from mail-vk1-xa34.google.com (mail-vk1-xa34.google.com
 [IPv6:2607:f8b0:4864:20::a34])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D22AF4074A
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 18:05:08 +0000 (UTC)
Received: by mail-vk1-xa34.google.com with SMTP id
 71dfb90a1353d-5ecd9a400cbso1839256e0c.0
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798135507; x=1798740307;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jgzyTca1OJn5mAavJuSH99lSpNRsLmpVzfdGO2Qr5cc=;
 b=MVzTr0WeUYKw3+nvHCwhIYHZqjuwBs8IoMdST3gD1Ve8ZWvrjmzaaVVd00puzVkOOY
 GHyblnrw7YmgkC5+q/zyazVHvZCtr/2ueGAPupWHY9WRDOguW12pcg4LYdqarZpQfeYY
 mIo+gmzxRvB7TpWbv2R+64ecPof9iGDQ3h7c/2mDdWn3HPyK3onxzUwmPI7gAXsTIACV
 gIrgY0eItHFMQxp8GsTiJIdCPavl4c2cz9sV98tc1FrQneXAGeRNopUz7aagh0h3aRQ1
 cXtvcY+IJ1HpumKmrNICiRLYQ02Jgo5CWTVRfqgsdQP/hY3kAodn41CEa/1lYmynGmMB
 x2yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798135507; x=1798740307;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jgzyTca1OJn5mAavJuSH99lSpNRsLmpVzfdGO2Qr5cc=;
 b=lxQIAn9cjupkO3zOrUdYktlK2VYvL0+FdXw0IiXclY+H6/Jf4zqzvBqBS+1md2FGwh
 +/0QHvk98HX9d9v/skh5LES7JNfdq1C/qnp1pav/Rkaci4ksxv6LnF74Zv15/OC/01Px
 etYQiuOuYpKWss9Ivuiz47P8aHSofJS0eHi70+6dUbMrplcW1YyhWwBDcq0Ryr5bQtLa
 YrCDmg9WyhUl+7/8t3Vluu4VxYQHiRbpJ9oc8pq8T7665WpnUbvK+VQSxALcL5njGBEt
 A2rw3XZNm8RYGVnmTgmieKKp7IG+Uc8cPc5gOiw/NMLRnfQ7I1cZMEYl3xmUbwsDjeY5
 ARxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGd/UJgcnL1YD4jTY/9WMwQdWISrOaQcJDWxbmMf6hlQiAJ8cah5/SrNZmb0EtANGBmXZLirL4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEtzATaCbpt/X/gpN0aKZ5U66Nn3oO3Ap1XCWYCf4GdUBrdpaGS
 P2k6m8TEUJNYKwlVyMSYlj5CO1ti2WrClntPtbw+Zz3cSL672ADu4ha03+yrF9KXHw4XzDdr8X8
 ocY4hA8hLOV6VW2mLNkq7sqeIEbysi+Xa8b2q
X-Gm-Gg: AZFdTZfuMTqJgu/RU1gayBTSQYI+2WmmoFoz/77HEGjZqrfMGV+MLHgLfBnP9bPv+xF
 dDGSPsf5a5AAIQmelBfYmt0+qBmhap1YyK6InBLiKYGwou/yQiBmnJZV7tamFOFFpmfuBOCDGAv
 KbriIeMOyTLhdj7/3M0FMchHCkbGMQSLXhXt43o+CooETfYspssO5H/UZpFeTdYNZhgiaSdW0/v
 kEdshaIXWDXEQGJYXZGG+IRjZy/xp9WMOmhBAQWF1GiAn0lhzNjEUEONQ3TeG402ElJNUCKKbnI
 Dxh+RcbMqf5su7q9Ti9DpiF9DKQpaNXhn1hsgUxlvEJ05Gf+JGUyHDaXHJSwKMj6EUwJ96TlHPg
 5KzMiU+ubzgvOt9H1TSxRk/vSJzm4K+cps8Tr7UoMhG447hR4xVdhH4xQohl6takgRCZ5cgLbIi
 fPSs+C6hYXcXNhRqq9jhTS8Ap5f41ac4u/Yy/cGSSqOfGGxZt8Ug1D6xpwwyKjeQcUbdX9yPt76
 xd/+dkbn4vbEBKtSTmHxvFp3jFouD2kU4SOWaNDjt80WZLJfDwNN2kv3FxRAYIBqXs+Iqr7FQ==
X-Received: by 2002:a05:6122:3401:b0:5f1:4268:1639 with SMTP id
 71dfb90a1353d-5f1f4ba9592mr3334697e0c.9.1798135507298; Thu, 24 Dec 2026
 10:05:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-submit-lwip-ftgmac100-v1-v1-0-6b34bebaa2de@gmail.com>
 <20261123-submit-lwip-ftgmac100-v1-v1-2-6b34bebaa2de@gmail.com>
 <SEYPR06MB5134FC272A9AA0D9252525429D442@SEYPR06MB5134.apcprd06.prod.outlook.com>
In-Reply-To: <SEYPR06MB5134FC272A9AA0D9252525429D442@SEYPR06MB5134.apcprd06.prod.outlook.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 24 Dec 2026 11:04:56 -0700
X-Gm-Features: Aa3M54o_4ZeRHe_ith3W2gk7VwQLWAuBGFxOrhdQeRrklrzD1aFyj_WP9LKA-PQ
Message-ID: <CADvTj4o61eoPeE2sZGQ4vCMkiRWQid3DCxkc9nCReU4Lv95Wjw@mail.gmail.com>
Subject: Re: [PATCH 2/2] net: ftgmac100: allow conventional PHYs with lwIP
To: Jacky Chou <jacky_chou@aspeedtech.com>
Cc: BMC-SW <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 Macpaul Lin <macpaul@andestech.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>,
 ChiaWei Wang <chiawei_wang@aspeedtech.com>, 
 David Lechner <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>, 
 Johan Jonker <jbx6244@gmail.com>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 1:01=E2=80=AFAM Jacky Chou <jacky_chou@aspeedtech.c=
om> wrote:
>
> Hi James,
>
> > Selecting lwIP disables the FTGMAC100 Ethernet driver even on boards us=
ing
> > an MDIO PHY. Its packet buffers and Ethernet operations are available w=
ith
> > either stack. Remove the legacy-stack dependency.
> >
> > Keep the NC-SI interface identifier available even when the protocol dr=
iver is
> > disabled. Select the mode in platform data: a use-ncsi node need not sp=
ecify
> > phy-mode, and overriding only the private mode at probe leaves the netw=
ork
> > stack unaware that it must configure NC-SI. Reject such interfaces earl=
y if
> > NC-SI support is disabled.
> >
>
> Thanks for this series, we applied it to our AST2700-based downstream
> tree and it builds cleanly for both CONFIG_NET_LEGACY and
> CONFIG_NET_LWIP.
>
> One thing we'd like to confirm: with CONFIG_NET_LWIP=3Dy, the new check
> in ftgmac100_of_to_plat()
>
>         if (!IS_ENABLED(CONFIG_PHY_NCSI) &&
>             pdata->phy_interface =3D=3D PHY_INTERFACE_MODE_NCSI) {
>                 dev_err(dev, "NC-SI support is disabled\n");
>                 return -EOPNOTSUPP;
>         }
>
> prevents the driver from probing (or misbehaving) on a board using
> "use-ncsi", but it doesn't actually provide a working NC-SI path under
> lwIP. As far as we can tell, CONFIG_PHY_NCSI itself still has
>
>         depends on NET_LEGACY
>
> in drivers/net/phy/Kconfig, so it can never be enabled together with
> NET_LWIP, and phy_connect()'s NC-SI phy_device_create() path in
> drivers/net/phy/phy.c is correspondingly unreachable.
>
> So our understanding is: this series only avoids a hard failure/build
> break for NC-SI boards under lwIP, it does not add any way to
> configure or use the NC-SI PHY with the lwIP stack. Is that correct?

Correct. This series was intended to enable FTGMAC100 with lwIP
independently of the NC-SI support.

Moving the NC-SI mode selection into ftgmac100_of_to_plat() was also
needed so that the network stack can determine from the platform data
whether it needs to configure NC-SI.

> If so, is there already a separate patch (or series) addressing
> lifting the NET_LEGACY dependency from CONFIG_PHY_NCSI and porting the
> NC-SI phy handling to work with lwIP as well? We have AST2700 boards
> that rely on NC-SI for sideband management traffic, so we'd like to
> know if this is already being worked on elsewhere before we look into
> it ourselves.

Yes, I submitted that separately and it has since been merged into
U-Boot's next branch as part of my network boot series [0].

That change removes the NET_LEGACY dependency from PHY_NCSI and
configures the NC-SI channel before starting lwIP network clients,
using the existing NC-SI state machine.

These two FTGMAC100 patches still apply cleanly on top of the current
next branch. Would you be able to test them there with CONFIG_NET_LWIP
and CONFIG_PHY_NCSI enabled on one of your AST2700 boards?

It would be particularly useful to confirm that NC-SI channel discovery
and network traffic both work on real hardware.

[0] https://github.com/u-boot/u-boot/commit/2531adc12c3d549bed5ebbec17cc51b=
b0412aa73

>
> Thanks,
> Jacky
