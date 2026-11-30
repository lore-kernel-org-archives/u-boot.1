Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190E0606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 23:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jZWPaHfY;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=CLjooAKI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0A0A40649;
	Mon, 30 Nov 2026 23:14:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rsVxG5RAItkf; Mon, 30 Nov 2026 23:14:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B8894066A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796080491;
	b=Ba79IfY3CmPgMwGaehKlo7JTFOcSsYUJ0c0wJtnjNT2WXrs+spgdCEMDQY25g1aA15iL
	 5nnlKkqqT1Y42KImLMyypti4H7NxM5fJDu3Mecz6Q3yFHaqjOY+1zDtAeInJyS5pPlDpi
	 TaYbJ1wYYW0S/j3/H0JVDAm5bYkCHy0R7DqdhnIBIoURw7GoFXDIuM7ZlC4zoI9T1Fx9R
	 KD+LU1kF8uFlbhmcELRhidTQZni4g8oYZfPvyLCkpEeRNIRRpBKZl+Tqv0r1n8ZkTtvjB
	 cb2doMtwFZ7LKwwunkeKiDaw3zaYlaHwcNTsUDIzbPnXM2YA3aKSE82xJFMI1CMirWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796080491;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=j0vo81amEHwLMvvrJWzuxJYXiFdXPhvHsCH4CeWXx1o=;
	b=GJvl6zQKyCPC4L/hed2zkJYNOvTbfk5YqAUCwMZDHjof9QAmqTk/T4GbM7P44YyZGmGe
	 pE1E9MqwzRO93WtlgSMbBT0pnNeatRaiKD3fRGm2v1mteMUpTubkhbrzMXZLUkIL2U7c4
	 OjvANLGbBjjFmUsT4fX7LkKc4pPx/EyOaE98C9T7hMXC0B8RDTZeWlxbIcXmOeM+nG71r
	 GEdBtD4UxHdrfR+Hh3/LCZHPnZpCJDMgXg2bhzGiTUaR/GY63gg9t1itmE+aZIAVj7jgI
	 NzoIFjItI7e30lcaNRrDiI3/oyqoVVpyooRIxvsDLOnd/UABR0cHkIWVg0dMmSpy/WQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796080491;
	bh=j0vo81amEHwLMvvrJWzuxJYXiFdXPhvHsCH4CeWXx1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jZWPaHfYlB/TJ3fG6jszvuI3wEc3XPBBjJgL3Mfb5gXKP8Iagl+Bpa1AMoyqiTZDh
	 NCTBi6XTttVY9fJKS7+pbMY5PtUX7SC7n1vqysz0vCt5Ax3V2YRR3myAyjk4nwgS3o
	 Bm7QHhsBmscFcxkyaqponQN393cHQfMbtfY4ktKIH9O6R/I6LyG3EptptkKV8qpBwX
	 wOPVBHzvK5q2odkD4uGkeDglRf913zLFVUjgbPDyI+vmChT2TLlrgdwd3nGREMhuRg
	 BX2SbiVAPhXJEayPzSkvD3YQAr+EJ8hEnPtiLe6EEkHdfeV3UDDdvmSYPBewACcObf
	 D9Aq7x/WsC4EA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B8894066A;
	Mon, 30 Nov 2026 23:14:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E78949E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:14:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8517C4020D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:14:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vqyH0C35UNfx for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 23:14:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AC7D540079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::232; helo=mail-oi1-x232.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=CLjooAKI
Received: from mail-oi1-x232.google.com (mail-oi1-x232.google.com
 [IPv6:2607:f8b0:4864:20::232])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AC7D540079
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:14:48 +0000 (UTC)
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-53dbe9b8d6eso7847714b6e.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796080487; x=1796685287;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=j0vo81amEHwLMvvrJWzuxJYXiFdXPhvHsCH4CeWXx1o=;
 b=CLjooAKIMH/I4qbSuXpscU9ccqSqQ5fY7VVS69EcbZ3nXslk72v7nj7ORXHtz/mfhK
 wnkESqqSx2AWi2FdCk26iplw/E0NBWlwtbeZyz+SOt0KPm1ubetKjEqSIvR7g3SAp7Lh
 47JlYBX872Agh3kJ12FiOoTh16IeYVQ1U97xE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796080487; x=1796685287;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j0vo81amEHwLMvvrJWzuxJYXiFdXPhvHsCH4CeWXx1o=;
 b=x2ledfFvODZ1H/DRI9JuasxXbbz+Lie53ejw5OoFp4N1jsWFLVnoCvhHKPdwQR6gV5
 RxJTV7q8kj0NQRwh9ICVCeYPNIScTGECgH9ssAwC1w8BzVQv2AxQmAgfrAuOHte+MmKB
 6+87vSeVUJhOEStIiegcdWWy6l8cyzJnn0OEjqLRT4WqH5rXGYtgpzUY8/jmwajfmfjR
 tigZ661glPWzneWqE2rtvvkgy19u3IWj8PTcR5gsRimBK148Uxh44BEhmlJu4Ahc3S8s
 Rt6f821URFwo1F62dHoOSwMmkO8kowSAODiJ2gfk0MopeIOmcYxVqkHzF92/hST1rmkC
 i6lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHFmxbBNOHh2T90t9eEzr8ODj1Iuz4Xs2plF0t4o/wgtVn0DyDh3QXyJoYTVACaYO2XPpdGB0s=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+iKa/+8wJ/MsSNpTAxLKwbAiAHHc7j3uoseySGxVCakLI3ficF
 sRJfav+pASECkK3UqS17PpuA60ST5onk6N5KVs8rX4T2IXjVS43aXxXq7Qi3VJOvcg0=
X-Gm-Gg: AZFdTZfTHusqAkY8tkLVVv0bOe+nYLUGLxhE6/yLo7sFLPe1IzknNMytalZFIb903z/
 +sP0Sd4U0u3Jf2CBP18yjhmBjv8Ilc2CJQhlmGxN1CDlNj68Z0xgpVIEBnLFnpVwMIX3HshyjBL
 PnJQk/3RFoVToC08hDzXA1FrMAePr2KrTcxdaAaRBABJk4RLA4vM7nF4OU97jEMzGi8wi2sKTBm
 aj69iHV20E3WKajJ9kZ0/dub+BmgfW9yKXHSZcjZjKRKN+bn1u23KNJDmKTNcr3Xt2RA7NcTnhm
 7CYlrP2DB/+3QtiI75YtV8McEjvglzIaa1nHaR5KU3ytAhE8HbxJNHJ5nKf0kaF/BfVaYUB6gv6
 zhV7nVAdXE80Fgo83hNdp/UKrPpMtEWNJnD2lhJTs+aSRqU7CfU92ksDXOkQUnYgnxJErqQluMK
 qOZELCaSDDsFoo8goFUKcQpaOhpXutWjCPHUu+LacF5nlYIAPbh98AUFwx38HHyDtyiii6+aWJo
 VfCiRKIjYy1/ExamAubH8uXPMUgiMNTwnnTQdYEGRwg9q5QDrd5C87DtSBBbjZqfEATfEH+4h/F
 kP/KbmcEhFZ0G9d3ImbYnag779Mz2lCA8Cbd8xJYJOGQQDppzVoVk6Uwb6fJ/UqL0Ml0YqzGpA4
 6+ZD6hOkI09fbcLPA9CSSwpypM3281D/3N11VV/G1ggkXVE/2kX7TNRvhntw1JdafwkZArR0Qdu
 RRsiB0o90pIqR+ttp1Ijn8ohBXsWREilo=
X-Received: by 2002:a05:6808:4f08:b0:4b8:46e3:e223 with SMTP id
 5614622812f47-57a0a113076mr24300705b6e.15.1796080487280; 
 Mon, 30 Nov 2026 15:14:47 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a34250fa1sm24256321b6e.5.2026.11.30.15.14.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 15:14:46 -0800 (PST)
Date: Mon, 30 Nov 2026 17:14:44 -0600
From: Tom Rini <trini@konsulko.com>
To: Quentin Schulz <u-boot@0leil.net>, anshuld@ti.com
Cc: Wadim Egorov <w.egorov@phytec.de>, ilias.apalodimas@linaro.org,
 quentin.schulz@cherry.de, kever.yang@rock-chips.com,
 aristo.chen@canonical.com, alchark@flipper.net,
 u-boot@lists.u-boot-project.org, upstream@lists.phytec.de
Subject: Re: [PATCH v3 2/3] arm: mach-k3: Set /chosen/bootsource for the next
 boot stage
Message-ID: <20261130231444.GT3176972@bill-the-cat>
References: <20261117135124.207113-1-w.egorov@phytec.de>
 <20261117135124.207113-3-w.egorov@phytec.de>
 <855edbbc-31e9-4402-a3d3-12a7bf236ef7@0leil.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="3YHc4bSEMMUV+94k"
Content-Disposition: inline
In-Reply-To: <855edbbc-31e9-4402-a3d3-12a7bf236ef7@0leil.net>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--3YHc4bSEMMUV+94k
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 07:43:48PM +0100, Quentin Schulz wrote:

> Hi Tom,
>=20
> You seem to be the custodian for the two files changed here, can you plea=
se
> give this a review?
>=20
> I'm fine picking up patches 1 and 3 independently, and patch 2 lives its =
own
> life (possibly with more versions) or wait for your review for patch 2 and
> take everything at once, up to you.
>=20
> Thanks!
> Quentin
>=20
> On 11/17/26 2:51 PM, Wadim Egorov wrote:
> > Call fdt_fixup_bootsource() from spl_perform_arch_fixups() so the next
> > boot stage knows the device the ROM booted from.
> >=20
> > Implement bootsource_get_ofpath() for AM62x by mapping the boot device
> > from get_boot_device() to its device tree node. For OSPI boot the path
> > points to the flash chip and not the controller, since the flash node
> > is what the OS maps to an MTD device. All AM62 boards name it flash@0.
> >=20
> > Signed-off-by: Wadim Egorov <w.egorov@phytec.de>
> > ---
> >   arch/arm/mach-k3/am62x/boot.c | 26 ++++++++++++++++++++++++++
> >   arch/arm/mach-k3/common.c     |  1 +
> >   2 files changed, 27 insertions(+)
> >=20
> > diff --git a/arch/arm/mach-k3/am62x/boot.c b/arch/arm/mach-k3/am62x/boo=
t.c
> > index a3a6cda6bdb..db07a550caf 100644
> > --- a/arch/arm/mach-k3/am62x/boot.c
> > +++ b/arch/arm/mach-k3/am62x/boot.c
> > @@ -2,6 +2,7 @@
> >   #include <asm/io.h>
> >   #include <asm/arch/hardware.h>
> >   #include <asm/arch/am62_spl.h>
> > +#include <fdt_support.h>
> >   static u32 __get_backup_bootmedia(u32 devstat)
> >   {
> > @@ -102,6 +103,31 @@ u32 get_boot_device(void)
> >   	return bootmedia;
> >   }
> > +const char *bootsource_get_ofpath(void)
> > +{
> > +	switch (get_boot_device()) {
> > +	case BOOT_DEVICE_MMC1:
> > +		return "/bus@f0000/mmc@fa10000";
> > +	case BOOT_DEVICE_MMC2:
> > +		return "/bus@f0000/mmc@fa00000";
> > +	case BOOT_DEVICE_SPI:
> > +		/*
> > +		 * The flash chip is described by the board device tree. All
> > +		 * AM62 boards name it flash@0.
> > +		 */
> > +		return "/bus@f0000/bus@fc00000/spi@fc40000/flash@0";
> > +	case BOOT_DEVICE_ETHERNET:
> > +		return "/bus@f0000/ethernet@8000000/ethernet-ports/port@1";
> > +	case BOOT_DEVICE_UART:
> > +		return "/bus@f0000/serial@2800000";
> > +	case BOOT_DEVICE_USB:
> > +	case BOOT_DEVICE_DFU:
> > +		return "/bus@f0000/dwc3-usb@f900000/usb@31000000";
> > +	}
> > +
> > +	return NULL;
> > +}
> > +
> >   const char *get_reset_reason(void)
> >   {
> >   	u32 reset_reason =3D readl(CTRLMMR_MCU_RST_SRC);
> > diff --git a/arch/arm/mach-k3/common.c b/arch/arm/mach-k3/common.c
> > index 6e382efdb3b..c7fd7b4f44c 100644
> > --- a/arch/arm/mach-k3/common.c
> > +++ b/arch/arm/mach-k3/common.c
> > @@ -570,6 +570,7 @@ void spl_perform_arch_fixups(struct spl_image_info =
*spl_image)
> >   		return;
> >   	fdt_fixup_reserved(fdt);
> > +	fdt_fixup_bootsource(fdt);
> >   	if (IS_ENABLED(CONFIG_SPL_OS_BOOT))
> >   		k3_falcon_fdt_fixup(fdt);

Seems reasonable to me, Anshul? And them I'll pick this up Quentin, I
just wanted to be sure you were happy with it, given your previous
feedback.

--=20
Tom

--3YHc4bSEMMUV+94k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaw4DYAAKCRAr4qD1Cr/k
ClzlAQDTnv5kFj05wjlUap/bLMiuhpCX9KIsHYJebc6V7XtkAQEA7r3v69xygDDV
dSeoCEh24UJCUk9ME+tMy79YHovlgQ8=
=6wML
-----END PGP SIGNATURE-----

--3YHc4bSEMMUV+94k--
