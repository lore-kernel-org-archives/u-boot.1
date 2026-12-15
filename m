Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FEB606A33B
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iOrAW8z7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/+SYNXh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 222BF40652;
	Tue, 15 Dec 2026 00:46:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h4OTpZIKRF9m; Tue, 15 Dec 2026 00:46:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3FE9940623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295563;
	b=i4vSusOlYelX5rUAOeo/nkArcs9+gUyakfzLbxFGxwQcMl9aWJXq4x/AyjYUFVPigv3q
	 E162U52mcDHKmPaVeaIcbnuAzhUYuuAuehxDUebjHf97cGDUjN4HVMpFex9jCMihet0vV
	 cK1GHFbB6uJWc7EZKg0yCKy0LP89u5sRJKIPinTDP0PJuXnZgIEbBLJ+xjVFqsDTYnQrP
	 HcR1vQG564doKvfRM+QL1dsR9X3DRimFVlnA0sSXyH6SXoapVQbQR+RuSdwJG8Xez03c0
	 K1xC2JMhZusUS0QnjcKd8ztiU3fGmrH+U78egQ5CyAKzgyQ6J9lObLIW5iBihntlCcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=j9/HfEjyvsCU56tIrdQj2kA65TLIdgJ9Kec4JDbvpIo=;
	b=CRqukdBRMkZ191fThfNih0tVkc9M+S/xmsZJl+5YHrg2dmhoF/545vxahdSQODBcuEs0
	 RTzYECFfDUSgmPma0VYVtMMoYR/I0feXluDC6Xrreu+4j+uDGAdNrjq8AKT98IuVNwPgT
	 MrxTIrDx7AupdEfpYi1ma//E+LpvzXfiWIaPzRPScFzXfcZW3/Ji4vaVtGkwBkF0+Mamz
	 PMnDt8FrFfSIRBACUGWJSyAfDPBySs2CsTEpDgmbFUXbSyZqE+U7KZ5xZpWSSwq20ng3S
	 PhCc+hY2TJQfExi3ue1CuIuK9BxBYxl7HLDa/LIMyc3bfc+jCh5I3E8yiEZUVrPrShg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295563;
	bh=j9/HfEjyvsCU56tIrdQj2kA65TLIdgJ9Kec4JDbvpIo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iOrAW8z7o6T6jK0vaa0Jdq8do7pjTal6jC8vH4Q7n1zMmnSTZ8mEen+ZoKYWaOuGJ
	 5rOw9HFYUgoaERjYJKhb34XT0SM5dbEJAWLdGDkXjQA5KduxIEQO1J6i3dO0zOlPAR
	 i6joa4lpS6HNykSZnmf34FPXET5pbZYQugPhz91qEqGQiMYu2XEktDwBF82X0wyW4/
	 agqUw3UAOQ9YQzizfjWw4Q4XCxBW2NGZexzLqsyQjOsqrZXhuKidLbpyqikw7k514s
	 08XT3U8wg9utEIqDllsBnzv1f/P4BBT4sedhdcAFz0PvDWz7Gyug1h4WV66d55eH5N
	 X0qxs8fXe/Wmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3FE9940623;
	Tue, 15 Dec 2026 00:46:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE0D11A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:46:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C4360608DA
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:46:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vv0jAxrn-g7k for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:46:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B275C6089A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=o/+SYNXh
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B275C6089A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:46:00 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-71bb0f27587so185274eaf.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797295559; x=1797900359;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=j9/HfEjyvsCU56tIrdQj2kA65TLIdgJ9Kec4JDbvpIo=;
 b=o/+SYNXhPJWEDzaduKECEoq6+mvzXNyc7h45rmJC77YLeDU2Hvf9/Ixj75kY5a+31e
 eMUUcyPxAOMdCMIIkEDL5VTVLNnxBkBnN70QVVYdpegr3JbfVMjN1F5IFcqWXoKv7Yes
 vqyl7rS2Np7WnWxIlMX5ef6+6DanxBbAv82cRZZ23hR3vTRCHiYSeei27TXkePdjcGwO
 DYN2KTpqMjdoqeWDszj5vu97AdG3o6nUmmQrp3LHtMsV1atVrevKbjjBOZIba9dvwT4u
 kzdQTWsCvV2tlsWSJBDON0W7sSOa8hOIjUxKN9aWKr5+18LVeQzVMXX2sMBoGNbCfoxN
 gu5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797295559; x=1797900359;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j9/HfEjyvsCU56tIrdQj2kA65TLIdgJ9Kec4JDbvpIo=;
 b=mjAUAkkw7880uC+jczfyVDRnwyXso24Rybfd1Ruj8OWfbSF2G98/LkYPeToftpAH9c
 +ES45DXA8Zc+OyIjA27Hve6aopQ4CEKMhikhAx9XUnn6hur5i6PyUryBiasoikfCxvRB
 eKKq5NY8vpZ23iHvNhSjtM+tdAY8e6KQMsGFB9S5l0NMS3G0vA72cnrK8ILB81r70w7e
 1u6pViZu5vOE0n9ITsV5OVEkBtj4QWADhBbl/8lsuNrMPLoxjt0jTt2NMT6R8AOMxumS
 YYTJ5yNfzTl/S0C5pd01REFMXxLVd+kztMbrKY601kw+8MFHdKQOooZyFu28YldZ0Jdp
 DfgA==
X-Gm-Message-State: APuU4Z+PVC1GG9lj0Xio0VlzC79DKSjaSKTalGFhBmT8ZN78TIWiW6QU
 fs1SsRDEyRUmHkyHjwIpxKlfC/D3yPmg9c8/dTGZZ7+tKj4/9DWMJcyu5c5GP43T9AegNCKlzdq
 7pvfAcTejbHUS1Eanq5zqTAPqQ3Gh2c8=
X-Gm-Gg: AZFdTZdPSW5lTRAWBuOAUxDewb1BaB2QCdMq023B42xTc+VtGtIf4IuspB/PMHXgvQ3
 wF7HikC8p6ymm7D01B2m9DRNh/JWFx36WDaqasNH1liCharbBWGzBlADG6CtOnsudYD4h6LQ6o6
 xFOW/ZmXgcdUGb7YmJ0p8SyFSl+QTYMEz2XE5VQN7rwfj0I2/wQ9CRERhAeU+lEi6xzSImDusOa
 B3MKWhhI8TLSUuF1YQhhFq1KVaEr1iA4hsCSPKCrGVGqmGbQxxipoI3aM5BBQH1E7T31faX2cTb
 LBeMl4esR+xc52wekHw6iFPqhNpRNrJlRpfdA3E3U0WX1uj4WyX6uY0QqiUo1hu2jTQkXAUkhcm
 yDKVUxjcfmVx2kUkYt1v40qDpB12FrtvONAxM9A==
X-Received: by 2002:a05:6820:4d02:b0:71a:f035:8238 with SMTP id
 006d021491bc7-71c62386346mr6675731eaf.39.1797295559286; Mon, 14 Dec 2026
 16:45:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206091627.3296-1-briansune@gmail.com>
 <52cfdb5a-dbd3-45bf-9710-a601dd980646@cherry.de>
 <CAN7C2SAe_yQD1J0L7788GzheZ=7jCPr-oy-RDkEjgssXHFhN9Q@mail.gmail.com>
 <6d7a1e79-57bb-4652-a7c1-1989bbb71be5@cherry.de>
In-Reply-To: <6d7a1e79-57bb-4652-a7c1-1989bbb71be5@cherry.de>
From: Sune Brian <briansune@gmail.com>
Date: Tue, 15 Dec 2026 08:45:49 +0800
X-Gm-Features: Aa3M54r4BMGDQZDTelen76SiznQ-FdD2XUetnishFSg5u4ZuLTyC75WuyUx_PjQ
Message-ID: <CAN7C2SBqQqUBqmgqKmajU_3vuin3K-M6coZ_js-kMVYifj7=Pw@mail.gmail.com>
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: u-boot@lists.u-boot-project.org, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Tom Rini <trini@konsulko.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Alexey Charkov <alchark@flipper.net>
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 2:52=E2=80=AFAM Quentin Schulz <quentin.schulz@cher=
ry.de> wrote:
>
>
>
> On 12/14/26 6:46 PM, Sune Brian wrote:
> > On Mon, Dec 14, 2026 at 11:58=E2=80=AFPM Quentin Schulz
> > <quentin.schulz@cherry.de> wrote:
> >>
> >> Hi Brian,
> >>
> >> On 12/6/26 10:16 AM, Brian Sune wrote:
> >>> Add onboard hub supplies, reset for CH334 variants.
> >>>
> >>> Suppies naming follow datasheet WCH CH334 [1].
> >>>
> >>> PID_L in datasheet only defines as "follow mode" and default is 0x91.
> >>>
> >>> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> >>>
> >>> Signed-off-by: Brian Sune <briansune@gmail.com>
> >>
> >> For reference, Linux kernel commit fa3bb5011f33 ("usb: misc:
> >> onboard_dev: Add WCH CH334 USB2.0 Hub (1a86:8091)").
> >
> > Hi Quentin,
> >
> > Does this mean any new device requires Linux to patch first and YAML
> > must be followed?
>
> Custodians are free to decide what they require, so I cannot talk for
> Marek. In general, when anything is related to Device Tree, we've tried
> to limit (and reduce) the modifications that only exist or are only
> supported in U-Boot, as a Device Tree is supposed to be the description
> of the Hardware and thus shouldn't be software- or
> implementation-specific. Typically, devices supported in U-Boot are also
> supported in the Linux kernel, so they should be supported by the same
> Device Tree (on a theoretical level at least), so it makes sense to make
> sure the Linux kernel (which is usually pickier than us) agrees on the
> Device Tree binding before we accept a way to handle a specific problem
> or device. It also benefits the whole ecosystem if we contribute changes
> to both projects around the same time.

Well understood =3D]

Thank you,
Brian

>
> Cheers,
> Quentin
