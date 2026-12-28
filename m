Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8569606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 20:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Uf7odvGc;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=DB3MhtR2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3803380B0C;
	Mon, 28 Dec 2026 20:45:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lb6a7hVJ2nun; Mon, 28 Dec 2026 20:45:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6C14D80AC4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798490705;
	b=YdzIa+/f4amHyJIGqLf364sXrAGqGiSUMZqcVS9J4gkwyZOqLKPI7PE8XUBNe9qnOQ9m
	 OszGIRhECa4TXz4okklT8PZ/UE9dXBStGfE8aGk+6rgpuLpLjc0g+YT32QyeKCFflLTAF
	 L+x070om/kOg2RKEVlUaRKzaIarAcMpG1rV44nnw2uIjJ27s9AW+wzb6ruUSik33mx+o0
	 MmapaLL64pJifqQzZEjW53AVQdmqfZqLymY4PJkTdrOPXCXOnZUXxwsDEoh11edKCzhqA
	 kPRxssBgvlNn8Vy79xHDDB+nfXcbOenR0qhUksv2HLxj1hWEdWXj+0pp1n5s9B+4SDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798490705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jYFFbmdS2OmkTfE3+8GSaH49xBtYXwTlujuYBWH6Y6A=;
	b=F4w4+sPWV1b5LOPBQ+oH6r1b7TkQCMo0l6GstzWymjlQpTMZfVIe1cDfxMp0DzZlJWOu
	 fecLXA8+RkHKdGTOprZ+mm/4tcerC/dFKbBU0y1H25acyOtB+AVDTFseeE86jlgdF4dvY
	 A1SrR/Pteju7/MAv3x57mqx8o8rnEKmSXMlGcMvC4c6kcIKAelqOrzhwPjWKbjXWAIMK0
	 xJM1gydgt90HQY/1sLT01Dd06TQ/K/c4/bvSurmt5VJUwh58TQhnXZNk/zdvbXVx1EXqz
	 KrmOhDUc87DVPx4K2YSSUZGFBlkkrARZkZTMeWABm5hCTQnb/xComHv54ewVZlO7Kwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798490705;
	bh=jYFFbmdS2OmkTfE3+8GSaH49xBtYXwTlujuYBWH6Y6A=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uf7odvGcItRxsaELZ+KOb5UwpDk3eLgWQ4iTvd6Oh0GEz0tfyqVd9wvrsb7pA5I5e
	 Y8olaiKuetIc19Hrt64C+0c6Xzuz3zgjTb1K15vbB/uSFmL1GMWnNTc0/YX6kzWX+Y
	 v/kAcR1AI6B3N4wlnhKqiFunAwYnD00jA3WhWAKrKabFHe+dq8HCTBUZaEEGD0UQ0O
	 q041Vws/gglV97SZsiOsGI05qJrbRqV3vzaQ2/rK5nlbrjvevgX/wPZqGvX59WsoxX
	 mAkJ1Orq0XT/bxEhSOOqlooEYp5jjJpnAfmh7lp6tkKj5bHHeNqizgOlhzl0xvAq4Q
	 PoHwQ1yqmw47Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C14D80AC4;
	Mon, 28 Dec 2026 20:45:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 285A7237
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:45:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 243BF6062C
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:45:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yuGgbXPwewyp for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 20:45:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3374D60603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=212.227.15.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=DB3MhtR2
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3374D60603
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:45:00 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798490698; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:W6FIEhVgAdpvRzlULNM52L4IY8k0
 Ubj0QbEzWKTdw7BTy9/9DBgFenncBmL011HYT5eM6rH31oA8WT0zT4vKL4/iandTVNoL3qx7K6q
 hYf7/kLKDiHsw9xH3h2kfv7sykcgYpTuh/9U/lakvfxMJHw0hNiOQxUAPnfXVQdUnK12qDGyBXY
 qHJS1rku6O/GfVkKozvvQJW2Q5UXiZIjPV41Xdt0GmXkQ0V/5YEF3EdLHPSWdDneY0uabI/2m0a
 CKgO+Qy1bFXZjod+I5TePLo8NwYT4DXC+bdx7Taw3kw2w44luKInk90yNOwNQbrXak90BDY8QQg
 sBSLDsj2xzrncQ==;
Message-Instance: m=1; h=sha256: OhxEu6B6fb/4+bQSWoku1eeF8yj9hIHv0I6PKxTDtnY=:
 jYFFbmdS2OmkTfE3+8GSaH49xBtYXwTlujuYBWH6Y6A=, sha512:
 dgY3rQ2b0NxMVBLEfizM/AzsI7XoZbiSVm8AsOBroM0skiaEBjYFYfwxWm9olBdgZrfGteAgC6O12ujArixTdA==:
 B7hrINz6xsVI86aZx0bRzsJ43zs6MkPs50pMWkcbleiCwPwCUAIJze2hQB/oWcHZuK6TWLbw6yFyUI/hZqgDjA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798490674; x=1799095474; i=xypron.glpk@gmx.de;
 bh=jYFFbmdS2OmkTfE3+8GSaH49xBtYXwTlujuYBWH6Y6A=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=DB3MhtR2M5X7V81pAfW2odJZzzSMajrNm6ZO1L9RkrVk1vTB1+rBSbE5MbXXUr4C
 ZVSXL9dHQujNbItKMx+FQ7QYQwwHjS+DhBc+39ZapTbJMD13IuHnL83si5EQAukdH
 wWXTAW+lA4yzcyvbdXzeEsKGPLi/vnvSCHcRfQINsxHivboGZL2Y8Kfg4mnoCCq+9
 H9FefOjAf+f22HE7p3BoWmBBN5TSYwf7m/2FuiYuSAoGSqWwswtNVQbXU+5bIDL6X
 s/UeNT99nbnqXWYjOCC5VgJ0UJ6/RpwzlcHDrFpIOlWHOV4V2aSj2qjTPMuUuDHAy
 CmBL1c9DgM0eaD6ViQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MRTN9-1xwoK71Q85-00PzM9; Mon, 28
 Dec 2026 21:44:34 +0100
Date: Mon, 28 Dec 2026 21:41:35 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Golle <daniel@makrotopia.org>
CC: Tom Rini <trini@konsulko.com>, Sam Shih <sam.shih@mediatek.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>, David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>, u-boot@lists.u-boot-project.org, 
 openwrt-devel@lists.openwrt.org
Subject: Re: [PATCH v2 0/7] bootstd: Add a bootmeth for OpenWrt FIT images
User-Agent: Thunderbird for Android
In-Reply-To: <azK_txDQCreYKdig@makrotopia.org>
References: <cover.1798086514.git.daniel@makrotopia.org>
 <B6437066-48F4-4A14-BA42-91294753D653@gmx.de>
 <azK_txDQCreYKdig@makrotopia.org>
Message-ID: <50D58E8B-B18B-466D-804D-2F0FCD1C1A0D@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:o9D9Oukp7FmPCUB0ok4sqe9c0IBD8OrZmP/zHYngB4PtMXsaimh
 eHHF7bATOetsUbK4jJpFqBcjZdxPIybykfWE+ZYQ76DkXp81TQl7nEISx9hsF2nz4t9E9OX
 cbsWdxebTSWSfmJNY+/jOIvtfpZHUuvNBSAraF0lJJn9ljSSe06W2aGUrsrehKzAZc16DlD
 I7I6O+8v2LMvg5v9QVPnQ==
UI-OutboundReport: notjunk:1;M01:P0:aFXKk9+62VI=;ZbqY3AFbPmKeoJJMgBukaIY1ijp
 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
 AmU=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 28=2E Dezember 2026 20:59:51 MEZ schrieb Daniel Golle <daniel@makrotopia=
=2Eorg>:
>Hi Heinrich,
>
>On Mon, Dec 28, 2026 at 08:48:44PM +0100, Heinrich Schuchardt wrote:
>> Am 28=2E Dezember 2026 19:53:52 MEZ schrieb Daniel Golle <daniel@makrot=
opia=2Eorg>:
>> >OpenWrt firmware images are FITs written straight to a partition=2E Th=
e
>> >FIT holds the kernel, the devicetree and, for a regular image, the roo=
t
>> >filesystem as a loadable of type filesystem, which Linux maps from
>> >storage as /dev/fit0=2E So far OpenWrt boots them with board-specific
>> >scripts in the environment=2E
>> >
>> >This series adds a bootmeth formalizing and enhancing the OpenWrt boot
>> >convention=2E It is also the first user of imagemap, which was designe=
d
>> >with this bootmeth in mind=2E It aims to add the framework and a minim=
al
>> >viable path to boot=2E
>> >
>> >It looks at the partitions of block devices, accepts those holding a
>> >FIT and boots one through bootm with an imagemap, so that only the FIT
>> >metadata and the images U-Boot needs are read=2E The only thing it
>> >changes on the kernel command line is the root device: root=3D/dev/fit=
0
>> >for a plain filesystem image, root=3D/dev/dm-0 for one using dm-verity=
,
>> >both with rootwait, and nothing for an image without a filesystem=2E
>>=20
>> Hello Daniel,
>>=20
>> OpenWRT is a major user of U-Boot and aligning it with upstream U-Boot =
is welcome=2E But I see a lack of information in this series=2E
>>=20
>> The cover-letter should not only mention what is done but also why=2E
>>=20
>> Could you, please, explain why OpenWRT cannot be booted with an existin=
g boot method and what the benefit of the new boot method will be=2E
>
>I think much of it has been explained in the RFC series:
>
>https://lore=2Ekernel=2Eorg/u-boot/cover=2E1771275704=2Egit=2Edaniel@makr=
otopia=2Eorg/
>
>especially the section "Background: Why OpenWrt needs its own boot method=
"
>was written to answer exactly this question=2E
>
>Do you mean that this should become part of the in-tree documentation, or
>did you just lack context which the cover-letter should have explained?

Hello Daniel,

For the cover-letter a sentence pointing to the URL would be adequate=2E

It would be great if you could add the essence of that mail to the boot me=
thod documentation=2E

Thank you for the great work that the OpenWRT developers are delivering=2E=
 A number of my devices are running it=2E It is impressive how flawless upd=
ates work=2E

Best regards

Heinrich

