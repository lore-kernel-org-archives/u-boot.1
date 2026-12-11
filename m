Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E637606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OUnvAQXq;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=M4WWp8H4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E5BE6081B;
	Fri, 11 Dec 2026 11:18:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PZseqgOZwTeb; Fri, 11 Dec 2026 11:18:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7D9B6608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796987893;
	b=OqaDSQmw1VX9MjDISaxY0k5+FxTB65C1z8h/JUioGfnEhOnG4l2IHDIHxzQXL9c8R8Wn
	 tHiVxsbcZ+aqLIychKXmqo7ld/BXF6k73l6NNEeBESwnsS6TqrEo4G5I83TGT4TY/tej0
	 8iEI67YCjEiBBFfAFJR/OyREc0iT+Yzq4teue74QyDYWr4a8Kph6sTJqk71hrF2AHC+yW
	 F6fTSxy7v9hWrxLtUdcn5jZmZld0akcux1mkLF5jtjxEGIUrGoNwjFuGHZVaxpOmdOjCM
	 vImVeWKiAeT13hNGtTys83n1Knc5ZN8ad7E3NBAHb0reFNm+qJeVoKVtZ8tQk+Og0rA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796987893;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uKyTol2+Tu6MPz3XRnAlxYWbFS2rOQfsWl/l7MLs/b0=;
	b=d8Cdy9cRsbwLiFfZdwFFH0cXozNZC70NPVEw7PNyA+ZHovImw6E0/LLwAi7WDuOw63rB
	 n6KYyhtPaoVmHTYqMj5ephNsgwXoECqXuT0MLqjcFvo0kB5UxSZl8t+ZNbJmIInO048Vn
	 YGtU7MsIsSDAftOquT6LY5+/gZ/lXzNSEvWm/Phg5ZdegSC/mgHqOVDVsEnahZWP6yL2k
	 1TqwahA8jEHD17c1yyQYLn5cljZu8Chahpj/Sdfo9P2bNhFPfQvtZYJJooHV0+C0SGcp+
	 0hCE/e5W5pjEax9r4SFIOtFuJHFkRJHL3Vo17MuJurjLjbQRM4E1Wgp9ROnHINXF3lg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=M4WWp8H4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796987893;
	bh=uKyTol2+Tu6MPz3XRnAlxYWbFS2rOQfsWl/l7MLs/b0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OUnvAQXq8yStlVePmhQbEplmNGmEwxKAHBTA3SdUBCzidetZpA5vMoypvHZBIh6Ez
	 MGbn2RWXmuMHxv8gj3SK/wUSRgzzPf0deIMjpxA34fysvJ2mlIZuuhYVUCoMrTGfP3
	 g9dU6hDT/vCpIN2RA3sT7bxPzf8UjUKc5wA6KT/rd5dXFrTUGCTsXTonO4ry8XfjfF
	 pxcz6lX7pFE799PvIZUcHh7IyssFWUpkh9rImqirYgZtWl/omBMSmQt5w4MB99lSNF
	 aAtT0iM2c+LyprUlQZi3lH9q8oMut1f/QxgRT+nbuS1CkH38NMQnjw35fGyDEgFnAa
	 eDbAYnbdw5LPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D9B6608A8;
	Fri, 11 Dec 2026 11:18:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A818225E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:18:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 99F71608A8
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:18:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qxbLjAv352c1 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:18:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6B916081B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4b7e:0:8::81"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2001:4b7e:0:8::81;
 helo=mail11.truemail.it; envelope-from=francesco@dolcini.it;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256
 header.s=default header.b=M4WWp8H4
Received: from mail11.truemail.it (mail11.truemail.it [IPv6:2001:4b7e:0:8::81])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A6B916081B
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:18:07 +0000 (UTC)
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
 by mail11.truemail.it (Postfix) with ESMTPA id B2ED91F9FE;
 Fri, 11 Dec 2026 12:18:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1796987882;
 bh=uKyTol2+Tu6MPz3XRnAlxYWbFS2rOQfsWl/l7MLs/b0=; h=From:To:Subject;
 b=M4WWp8H4Rj1n1u8Ch0E/XoBC53iQdqi9wsx4b0Ug88nvrQ5zJPtWJk/vT0Y41bEi/
 oyHHRlXIaZ2711Z1hur916BbSPPzrvHmg2ovLdz2AI6kq+OTuOlY091vIurT73znok
 YQI43TL8V9p9sfb2r7ji1MQYOgHFXiALFmMr+7WDNih9CVfRHBM9IQy6zqxJmbQxHL
 UrweQCLY4SCdUW8QB45zVjvj4JXyiabzzw4JNwBifQTfzvmYg+k8BMXDwVVm0s0Yes
 zUg4fytwfybONtn0uC2DpJlEPfva14Vv6dnzwEtPTJAV7hGSFgRzCWBrC8wx8scGx5
 wkq7Qh3mfOx+w==
Date: Fri, 11 Dec 2026 12:17:57 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Peng Fan <peng.fan@nxp.com>, Ye Li <ye.li@nxp.com>,
 Haibo Chen <haibo.chen@nxp.com>
Cc: Jacky Bai <ping.bai@nxp.com>, Anson Huang <Anson.Huang@nxp.com>,
 Shenwei Wang <shenwei.wang@nxp.com>, Frank Li <Frank.Li@nxp.com>,
 Teo Hall <teo.hall@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@lists.u-boot-project.org
Subject: Re: [U-Boot] [PATCH 18/41] imx8: add clock driver
Message-ID: <20261211111757.GA105088@francesco-nb>
References: <20180528122526.20597-1-peng.fan@nxp.com>
 <20180528122526.20597-19-peng.fan@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180528122526.20597-19-peng.fan@nxp.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Peng, Ye, Haibo, all
sorry for replying to such an old patch, it is the only public place
where I found this workaround explained.

On Mon, May 28, 2018 at 08:25:03PM +0800, Peng Fan wrote:
> Add clock driver for i.MX8, including get arm core clock, peripheral's
> clock, configure I2C/flexspi/enet/gpmi-nand/usb clock.

[...]

> diff --git a/arch/arm/mach-imx/imx8/clock.c b/arch/arm/mach-imx/imx8/clock.c
> new file mode 100644
> index 0000000000..a12bfea633
> --- /dev/null
> +++ b/arch/arm/mach-imx/imx8/clock.c

[...]

> +	/*
> +	 * IMX8QXP USDHC_CLK_ROOT default source from DPLL, but this DPLL
> +	 * do not stable, will cause usdhc data transfer crc error. So here
> +	 * is a workaround, let USDHC_CLK_ROOT source from AVPLL. Due to
> +	 * AVPLL is fixed to 1000MHz, so here config USDHC1_CLK_ROOT to 333MHz,
> +	 * USDHC2_CLK_ROOT to 200MHz, make eMMC HS400ES work at 166MHz, and SD
> +	 * SDR104 work at 200MHz.
> +	 */
> +#ifdef CONFIG_IMX8QXP
> +	err = sc_pm_set_clock_parent(ipc, usdhcs[index], 2, SC_PM_PARENT_PLL1);


This code did not end up in mainline U-Boot, but the NXP downstream
U-Boot still applies it to every i.MX8QXP/i.MX8DX, in init_clk_usdhc()
and as assigned-clock-parents = <&clk IMX8QXP_CONN_PLL1_CLK> on usdhc1
in fsl-imx8dx.dtsi. With it, the eMMC HS400 runs at 166 MHz. With
mainline U-Boot the SDHC clock stays on the CONN DIG_PLL0 and the eMMC
runs at 198 MHz; mainline Linux does not change the parent and requests
400 MHz for usdhc1 since commit 1ddf34137c73 ("arm64: dts: imx8: add
default clock rate for usdhc").

The NXP downstream history, as far as I could reconstruct it:

 - MLK-17188-2 (Linux) and MLK-17189 (U-Boot), 12/2017: move the SDHC
   clock to the AV PLL, "PLL0 of CONN SS is not stable sometimes, root
   cause is still under investigation in design team" and "When PLL0
   unstable issue is fixed, will change back to use PLL0".
 - MLK-18003 (Linux) and MLK-18230 (U-Boot), 4-5/2018: "8QXP B0 chip
   already fix the PLL0 unstable issue", back to the DIG PLL, with the
   AV PLL kept only for A0.
 - MLK-19323 (Linux), 8/2018: "According to IC reply, 8QXP B0 still has
   some issue on its DPLL. Though we still not find any issue when usdhc
   use PLL0(DPLL), but better to change back to PLL1(APLL) just in case
   any problem."
 - MLK-21829 and MLK-21837-2 (U-Boot), 2019: AV PLL again for every
   i.MX8QXP, without the A0 condition.

Is the B0 DPLL issue from MLK-19323 this erratum?

  ERR050061: ANALOG: DPLL loses lock under corner conditions
  At cold temperatures, the DPLL does not lock for some parts at the
  extreme edge of the supply voltage tolerance.

ERR050061 is listed in the IMX8X_1N95W (B0) mask set errata, but not in
the IMX8X_0N99Z (C0) one. If this is the same issue, is it correct that
on C0 silicon the AV PLL workaround is no longer needed and the SDHC
clock can stay on the DIG_PLL0, running HS400 at 198 MHz?

If this is a different issue, is it documented anywhere, and does it
also affect C0?

Thanks,
Francesco
