Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CB9606A32F
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TUeRF2tM;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EHGBBDLM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD3DB8214C;
	Thu,  3 Dec 2026 17:23:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9a5r6HEwg4vu; Thu,  3 Dec 2026 17:23:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E113E81271
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318594;
	b=SPJaV9dswXoUUdF13CTBlHwZsSNcSK/4R/JQL/ahOcrAjlp63B0QsBq3XJQnWjQ7Pvb9
	 EgfX6odkxCMubEghLLLCxiqSEe1ppTqqlQwBhQ6003XZoUYZPCG9MDgQcG60X8OQtVwGk
	 TOH9/b0cXoWrPNwQqAbiAzrIHn6OEtYScjMXO2nxH6QMyHgT1YMQCBbqY+4xPYETFwxhw
	 hU03EkGsoWpYUVSD4qBziBw/dMj0tLmYCaE8ozopbORNhMaLHjM5T49xzvFiT6slMCQFd
	 hIqHsciG+Luh1nPwA6gbLbCEJW77L0xvckgmWq7iSMtT9oyzHkz0+rNrgh7OX/cupHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318594;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CcvYM5hHsMDyZdcCcnCoH7AUnFJCMFe/MgF+77zE1lo=;
	b=g8NhYbUZoJZyRZ9Q47GeeBeKNsFUV1nZ1hCjhWG480qhOwgiY8P5Lkw6cYas1Lhuk+ax
	 bIHGT3VZq5Q8KEEs5T2Od791dn6Saf7RuZaViuImwdXpVHxW1gzEPyq8lKtkcDMHt2iO9
	 0tCOxaFtR7VOxpxx39/+r+V96M3143eVCVZcBsSCl7ph7w5iF8iFUn3aIk+X8js3S0BfM
	 6NYglUvoQh5cqB4yt+uShVOmOFjQt1LVg6HdbfFogT9JfFK2AL2zpdxW8NnEa7O0iEIL+
	 H+zGj7KtTbgFUda2bL2HiGrjvSHaasJwORmOaMvtuMfW9MItDemELrjYJFoPPRN9+ww==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318594;
	bh=CcvYM5hHsMDyZdcCcnCoH7AUnFJCMFe/MgF+77zE1lo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TUeRF2tMTc+BrF6CODZzoRoV644IiJYmGRkYyxkGAWoWjB4VMq+THfUyVucXeFoUo
	 lAbd8g4mJ/bGqfR5DD+L0EtreBWUSsy8CkiH7Bz7TLDHSy1M4mAYg7l/7Et2df9jFM
	 TjQ+fLCZcSCR4HIdOxoyjcwrRsM81Y0WM4ZsdpruGRs5yT4C0CJCmrRnoHuc+QZYta
	 ZnonFbdsWOhBBFT2/KroKfEUbdvEiSg3UfMkvcjE+1B/hqsQrQ9eYzSY+ktGma7Sbh
	 widiPm5PFTPioBLIw8oTdiDD6+3JOSbP4LxiFPR6j48kJLeg/MZp5Uunsbxuy6uL1N
	 n90VvFV2rK6DA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E113E81271;
	Thu,  3 Dec 2026 17:23:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 80A782C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:23:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 66DC861420
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:23:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pD25sCBxzI0u for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:23:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 79A5C61382
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12e; helo=mail-yx1-xb12e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=EHGBBDLM
Received: from mail-yx1-xb12e.google.com (mail-yx1-xb12e.google.com
 [IPv6:2607:f8b0:4864:20::b12e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 79A5C61382
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:23:11 +0000 (UTC)
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67db23d8892so15723d50.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318590; x=1796923390;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CcvYM5hHsMDyZdcCcnCoH7AUnFJCMFe/MgF+77zE1lo=;
 b=EHGBBDLMBrrJAtFo3q7hxD6IJsvjagET7/kWwV06PJzLwD/lZiSHrhiZ80iWf/uiUW
 p+ragga2ROBQVW1+sVTizRzPAFlQpvE7TnNXCT1wJrMqX+MB2AHKMECU3Lmv3bggM+wG
 1njOhs7tBMqmNAwfdtre3f5RUklcoSsiggJ+o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318590; x=1796923390;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CcvYM5hHsMDyZdcCcnCoH7AUnFJCMFe/MgF+77zE1lo=;
 b=yBJ8MCj9j+Mh07yi5jghnungFhed/5W+Bv+7w4w5ZkXOzVXEdLbZZgzV/pY0FO5S5X
 V0VmWuh7YK2yXIBUBpyYMEGXmHd24TURWkiT1wgoacadVpR5nKaSiwb5a1g0VqzwCzBC
 lthTPBB5DRmTG6DeeW1xmL4y7SZpChYYV0Y9Egdlq5sld0WD7+xP2fmfz8YKzh1Yafky
 h0APE/AKYwi3RTei8AeXYNTK6RV0Ja3A3fkzrHqRhzfuamVM+uBGOX/C+dh9Z0hUbFXl
 P5JGsT6G81UF1JBH0IeD8QdGOUDPrsycs+Opa+aasd075wN20ytqAByYP5hzWNDAo5GH
 xRSg==
X-Forwarded-Encrypted: i=1;
 AL+hErHO+dviSqCrs7g24lQWofOMemLeLO/FoJsdLspmvd2wFYDWeDXv6f//a1RmiB8lnLrRk/mr778=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8w3EGxLaUQ0BGLhT/yqiOEBMcN5i0QJ9h7fa5CNpH1R/hUaflc
 F49A3bRw49yLXeGx+iM9frZRO8851NwF0CdLhv5RDISKAyslrCcF3NbjYRscXhrwRF1pwiVqxhA
 kos27VHa9ig1JUq+gQeMeF2WBfWYGzVPLmL8i9ISEQIdiqClfdY2XUu4=
X-Gm-Gg: AZFdTZdDWgd183Xd6p7dMHZrJJSP8niRf4WDJ7cVhDDaujfQ/c06LnlXr/8mUh4J4io
 FFuk4bW2lbalJEuCLdvl7anvpGECnxz6EQyCD2VF2xMrulTt/1DjopzGscp69yAXD1rQSUyODgS
 QyGa3F//SFmHGNGUgHf0Rl/9s0nGfjm8KsPJzxtdIyr/n1+Te4yFURzf2x20cc640JChBZ8zU5O
 9WQm3dUx7PrbcaS+p7/WoAO/qHI1tMVZgnvm+5GTLGGBawBWEeNR4nKWkbzl29yLEvDcbwrgYXv
 N40EhNivnAf8N7tDuycuWWREduVsZjwy9RvgCAw6rDJLmPPFw2bRKFKBSEv04DATDYmrEYUfjS7
 BAlyeVPW4+Z3GRekf9yNbO2inKJ9j5FHPKPZiocl21toCMA0iI6RSSCrt04tJaxJoyw==
X-Received: by 2002:a05:690e:479f:10b0:676:7f47:5e19 with SMTP id
 956f58d0204a3-67df4498232mr16418132d50.93.1796318590081; Thu, 03 Dec 2026
 09:23:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128131125.2141352-1-dario.binacchi@amarulasolutions.com>
 <20261128131125.2141352-24-dario.binacchi@amarulasolutions.com>
 <ab152bcb-19b5-41c5-95f9-d2dd0980a92a@foss.st.com>
In-Reply-To: <ab152bcb-19b5-41c5-95f9-d2dd0980a92a@foss.st.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Thu, 3 Dec 2026 18:22:59 +0100
X-Gm-Features: Aa3M54pwJ80VykwE3hWlLvq58PkpmDcl-GSVi39Fl2TyVWLDL1BKROgk3r7-aSA
Message-ID: <CABGWkvrJYTL5cqODPNf2ODXecKqrfWKa6ADpbX9bXxuA1T-_og@mail.gmail.com>
Subject: Re: [PATCH v3 23/29] video: stm32: ltdc: select the pixel clock
 source on STM32MP25
To: Yannick FERTRE <yannick.fertre@foss.st.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>,
 linux-amarula@amarulasolutions.com, 
 michael@amarulasolutions.com, Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yannick,

On Wed, Dec 2, 2026 at 9:35=E2=80=AFPM Yannick FERTRE
<yannick.fertre@foss.st.com> wrote:
>
> Hi Dario,
>
> I test the patch with a DSI bridge & I fail to get the pixel clock.
>
> To solve the issue,  I  set  the parameter 'src' to DISPLAYCLKCR_DPI by d=
efault.

Thanks for testing it with the DSI bridge. I have just sent v4, where
the LTDC kernel clock is selected by default and the LVDS PHY clock
only when the LTDC feeds the LVDS bridge, as you suggested.

>
> +static int stm32_ltdc_set_pixel_clock_source(struct udevice *dev)
> +{
> + struct stm32_ltdc_plat *plat =3D dev_get_plat(dev);
> + struct ofnode_phandle_args args;
> + struct regmap *regmap;
> + int index, ret;
> + u32 src =3D DISPLAYCLKCR_DPI;
> +
> + index =3D dev_read_stringlist_search(dev, "clock-names", "ref");
> + if (index < 0)
> + return 0;
> +
> + if (device_is_compatible(plat->bridge, "st,stm32mp25-lvds"))
> + src =3D DISPLAYCLKCR_LVDS;

The only difference from your code is that I kept the check on
plat->bridge, since it is NULL when the panel is connected directly
to the LTDC:

        if (plat->bridge &&
            device_is_compatible(plat->bridge, "st,stm32mp25-lvds"))
                src =3D DISPLAYCLKCR_LVDS;

I tested v4 on the MicroGEA-STM32MP257D-RMM board with both the RGB
and the LVDS panel. I could not test the DSI bridge, so it would be
great if you could give it a try.

As the fix is yours, I added you as co-author of the patch

Thanks and regards,
Dario

> +
> + ret =3D dev_read_phandle_with_args(dev, "clocks", "#clock-cells", 0,
> + index, &args);
> + if (ret)
> + return ret;
> +
> + regmap =3D syscon_node_to_regmap(args.node);
> + if (IS_ERR(regmap))
> + return PTR_ERR(regmap);
> +
> + return regmap_update_bits(regmap, SYSCFG_DISPLAYCLKCR,
> +  DISPLAYCLKCR_DPIVSLVDS, src);
> +}
> +
>
>
>
>
>
> On 11/28/26 14:10, Dario Binacchi wrote:
>
> On STM32MP25 the LTDC pixel clock is selected by the SYSCFG DISPLAYCLKCR
> mux, referenced by the "ref" clock of the LTDC, whose reset value is the
> LVDS PHY clock. As nothing programs it, a panel connected directly to
> the LTDC gets no pixel clock.
>
> Select the LTDC kernel clock when a panel is connected directly to the
> LTDC, and the LVDS PHY clock when the LTDC feeds the LVDS bridge.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> ---
>
> Changes in v3:
> - Select the pixel clock source only on st,stm32mp255-ltdc
>
>  drivers/video/stm32/stm32_ltdc.c | 55 ++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)
>


--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
