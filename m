Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38469606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 14:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U3RXHXpn;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=SmyQJ8Fo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D23B80CED;
	Fri, 25 Dec 2026 14:30:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 92YpByHDr7Nb; Fri, 25 Dec 2026 14:30:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F3E4180E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209048;
	b=CYQGuErphPXbYFrxkn93QJv/OqjRAYPoUkgEF2ySYd4sHX/aUI1hp+/xLURSmeIiLhkq
	 /pQmLf0uEdYrfo9NdyCBb8AkOuD7t+UdUhgcl5Aq6kY8gOx7aBnzR2jMSeogNswg76NSB
	 9enXXZpjee8laQVtLMmoFeC5KiY8vePRDUu09J8KAn8EMF3IoGH81mS3NNAxWJZODlCbo
	 hosQoZIsb4ERUVWDVsSLoLZ8E58gzS4iSv/uoPQR3cCwFs4pOSZYzqcPjdMSYGZGND6ap
	 /2oEVl9wt/tSVsWOcJGbS5cgRNtsTM0PzWlLpmB+w446S33Zs261VMwUugE9zs9FHYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209048;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DopmSjYYbM4PgxO00MkzoXiiZK2kUJ9e0PWYfjKPwkY=;
	b=a0GS4ZfyB8cpj1v6qj5z/aYHVQqHp3uh7Bn4zrLGymSeP3Glu1BYcwT0B9cBjR6tWsjk
	 X++M5v6IjahIFYmE6MszVAceFz+jNhQ7F0P5ZiMe5vmyOlraJl5hhPWrQyGrAIRBWIZCQ
	 mz2+flwiAqcRyTgsWI9sTyVDMSiaoA79miAbeeVTCYtw4ALVt5BolTKs+eNTO7S6GVHvr
	 1HJh4KIp23FnpvwLhkvoWly5XAl7abQ9FZZcnKODz3wmRhF3rkgWE5QHz3jqkOyu4SsLI
	 0J2HVzB6LXnCXVJ70/313MjZrlN0XbPDyF5BQMjuCkO0Ev/xpat0eZhQbEZmxHtOu/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798209048;
	bh=DopmSjYYbM4PgxO00MkzoXiiZK2kUJ9e0PWYfjKPwkY=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U3RXHXpnYoWSgK/c1RRzx0IEyIYeofd2sUvQ0HGeEQB5ZRd0luJVb4tHD0j6O8E19
	 nmIz4z3gFpGamjtKkoosR2m7l3GKUl2iKOuqkkCHZc+Mks3BS/0UUHIlvS4x4HUErG
	 4+O74F9vDjyycDbKBN1tZA2DtUXCwWQrXtdzklqXpgd6E5t4V+8Nb7z9aL9X7ZWStG
	 ZRxKl+gCM6JH4KWX3pz3Jmv+r6b7qTCKyyg++/z/5mm17MNwhHJXEpn1bAjcjjH1VL
	 bkUKohW+I7HKe+CNZmV1kgGSdRWc2+iEZXsrjZXkrez5ihQNCgqxmDm3UvqexTdBQc
	 Y78MaG5p7Dk1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F3E4180E1C;
	Fri, 25 Dec 2026 14:30:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DF4EE1A6
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 08:30:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CD9946064C
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 08:30:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MdPdPNxfbPNx for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 08:30:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A3901605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.9.210.45
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.9.210.45;
 helo=mail-06.mail-europe.com; envelope-from=petr.hodina@protonmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=protonmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=protonmail.com header.i=@protonmail.com
 header.a=rsa-sha256 header.s=protonmail3 header.b=SmyQJ8Fo
Received: from mail-06.mail-europe.com (mail-06.mail-europe.com [85.9.210.45])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A3901605F8
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 08:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1798187432; x=1798446632;
 bh=DopmSjYYbM4PgxO00MkzoXiiZK2kUJ9e0PWYfjKPwkY=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=SmyQJ8Fo7SyBTtvMlaV69zdA4peBKSBGKe3X1/zpD+B1wgRIptoRUmC/4EXGYDUTx
 Vbs21jPhWJqfsu8MG7fL0ZRDxIdnWOcaXz5W7zhRjl8lWlhS4zzuWPG3BkqvfXz+ut
 v1Y/hgsmL2EUKBdXjXRyrYEITLmFF4AtMEmzd/3eZoGP8/BYDpIL6hzI/JRCQhiQlI
 UvJc3RF1vaUtqmfaUBvR4rAZJdclID8lhoFZKhFtoDHpHt6llz8K2WOHn9eWez+uUY
 HOaOXUUrsZ4If/U1PX6LE5zqr+7Gh7YZycYKAGgH+R26+qaXoVe0sJl3sHjBYL+137
 qNc2hvRXkiK+w==
Date: Fri, 25 Dec 2026 08:30:25 +0000
To: Rudraksha Gupta <guptarud@gmail.com>
From: phodina <petr.hodina@protonmail.com>
Cc: u-boot@lists.u-boot-project.org, Peter Robinson <pbrobinson@gmail.com>,
 David Heidelberg <david@ixit.cz>, Ondrej Jirman <megi@xff.cz>,
 Tom Rini <trini@konsulko.com>, Philipp Tomsich <philipp.tomsich@vrull.eu>,
 Kever Yang <kever.yang@rock-chips.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@denx.de>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [PATCH v2 0/9] pinephone-pro-rk3399: enable display and USB gadget
Message-ID: <P4yIQ7ai4uhJm4x6aFhfs8wC69VssPTl_8fPDU8HEin-cPwi2HQqn_KjZVJgomE7io6lU1NC-LnGzrq3DbdzrQM11Iku35fFTu99HfhfMMg=@protonmail.com>
In-Reply-To: <0c47e0eb-528c-4874-a4c1-79bb6c6f11dd@gmail.com>
References: <20261011-b4-pinephone-pro-defconfig-v2-0-6b7be35fbee7@protonmail.com>
 <0c47e0eb-528c-4874-a4c1-79bb6c6f11dd@gmail.com>
Feedback-ID: 23468634:user:proton
X-Pm-Message-ID: ac7ffdf4e29b4ef2c23cdbf1ba72efba6dde8128
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 25 Dec 2026 14:30:44 +0000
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





On Friday, December 25th, 2026 at 7:09 AM, Rudraksha Gupta <guptarud@gmail.=
com> wrote:

> On 10/11/26 12:35, Petr Hodina wrote:
> > Enable the MIPI-DSI panel and the USB gadget stack on the Pinephone
> > Pro. Additionaly enable the buttons, DFU, mass storage and watchdog
> > bits needed to drive it without a serial console. The volume keys depen=
d on the
> > separate "button: adc: implement get_code()" patch series. See:
> >
> > https://lore.kernel.org/all/20261010-b4-button-adc-get-code-v1-1-843d04=
f5dfd5@protonmail.com/T/#t
> >
> > The DSI/VOP display and the USB peripheral DTS are based on Ondrej
> > Jirman's tree. Tested on a Pinephone Pro.
> >
> > See https://download.ixit.cz/ppro.jpeg
> >
> > For convenience the DFU targets the spinor so the initial sequence to
> > flash the firmware needs to be done just once.
> >
> > '''
> > rkdeveloptool db rk3399_loader_spinor_v1.15.114.bin
> > rkdeveloptool wl 0 u-boot-rockchip-spi.bin
> > rkdeveloptool rd
> > '''
>=20
> Hi Petr,
>=20
>=20
> Sorry, I only just saw your series after I sent mine [1].  Will you
> continue this series?
>=20
> [1] https://lore.kernel.org/u-boot/20261211-ppp-v1-0-5752d3cc0ed1@gmail.c=
om/
>=20
>=20
> Thanks,
>=20
> Rudraksha
>=20

Hi Rudraksha,

Yes, I'm continuing the series. v2 [1] got review from Quentin and I'm
reworking it into v3 now.

The DSI/clk patches and the defconfig split are done and I plan to send v3
by the end of the year.

The USB peripheral DTS has to go through the Linux kernel first so that goe=
s
out separately also by the end of the year.

Our DSI/clk/VOP patches overlap so it'd be best to have one set of them.
Could you look at v3 when it's out and rebase on top or tell me what
differs?

I had also planned to add the button debounce, because navigation is flaky
without it, and the MaskROM image, because I'd like to call it from the
phonemenu later (once the expo series gets merged [2]). Since you already
have both could you send them as a separate series?

I can test it on the phone and ack it.

Petr

[1] https://lore.kernel.org/u-boot/20261011-b4-pinephone-pro-defconfig-v2-0=
-6b7be35fbee7@protonmail.com/
[2] https://lore.kernel.org/u-boot/20261219-b4-expo-colours-v3-0-c48543035f=
45@protonmail.com/

