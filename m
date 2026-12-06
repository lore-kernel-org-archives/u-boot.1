Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E120606A33F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CFL9BUBO;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=oEEY+eg/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E87584069F;
	Sun,  6 Dec 2026 12:59:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PIIcFHXUfjKb; Sun,  6 Dec 2026 12:59:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CECBD40670
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561988;
	b=hvqBQqStWiDwyKjLA5S8uxpZIMPRm47p/v2M15Y9/D2im1LBuXaDb31ulJRZIM+xekUf
	 RbbGRquEfStqF4xUQZlOJapTE8//mdk9tDskMYpEa7hQ++Ev7PE8HDVtUMX+aYA7YWLEU
	 7wo3DK8+FlruAe872EiiUvQ856ao8Lg/KhJIke4wvUmFD3gwBG6GqqyuPsss382BdBESg
	 ZinUykpEHMipRcfbklGM6PLuwLICleJXa81D7x+6rN7Cp18JQ9Oa1nrF9wkkOgT6CLTFu
	 ppJXAHUPru5S00UftjJbbDv81jrmOmXbUePaOCa1+zXig77/wKihbq/nHB4MUEwKt/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nvnWH8/4R/hlu04RgnM+BgMv10l5wyBi3Ck12AGvCts=;
	b=eBI4pUjjSeix/e7qcbQJLBXYKZubuz1MJ5XJEolEEqe0G1Dv6cDlXqOZLi24xu6RHH2O
	 jqWiPHAHnI9iGQ1GbAlyQ0i3lEDoRWptN0Dl2JSB1HDlHHfdlDQe7pgv6beZhzvl/AEZ5
	 Vh39H8MEzDyydgEgepOMCLG++X5Pl58BYbbmkazhvdwrCZO6CAf62+OEXZTA9CwOLBc0y
	 /efJREYCLhUPdZdx2LVlgzPAfvEw0+UApUqZ7J/RIUE88v7GS3bQ21heCcnJ4nvqPc6/A
	 0rsbyN6zKdEd7EmUCCrUD/n9KAk/xtNDOQcLASdbcn6NrybjKCDYlbFoc0Xj1WAwSrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561987;
	bh=nvnWH8/4R/hlu04RgnM+BgMv10l5wyBi3Ck12AGvCts=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CFL9BUBOYkGhFtGZGvL4RKKRMVrR+8jIHn07HIBCgmfR99eWsHxdJ8GtSvzXJoHlg
	 8+ZS8x+xRSnK+6i5Im1DeCahI1+SQ3Gwhi14O0y86moQ41ViqMEIJYBwHJ4LAi+rua
	 W1GsoSI0450rKMz1GwCIAz/emvCIG6xFiPj/5gsqUmMvN9ST55zNppTUbDHcvgvzj8
	 3r1dSNSx0yt2jPYuXsb5DNwmT5YzKXqzh3vOk2R2Xffyb8glE8s6WFrvVWQr87ugUZ
	 Vb0HMsj+ANgoMtcXYwd2zOyur0uV6zrHOLj9kg1hnDNELi9zYywjmnFM50s1GLJHKm
	 M3clcRGsdfQ8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CECBD40670;
	Sun,  6 Dec 2026 12:59:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FF91325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:59:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2B6B96061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:59:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jYQ6XFZ7xk9M for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:59:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D2D6460614
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=oEEY+eg/
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D2D6460614
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:59:44 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-386c336eab8so4247995eec.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796561984; x=1797166784;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nvnWH8/4R/hlu04RgnM+BgMv10l5wyBi3Ck12AGvCts=;
 b=oEEY+eg/sCg+QcaH3A6+lGRJzfI5uBVyAaffOaNYxsgsKj+ok/IuvybJz3gzqzMYmr
 fsdtW6SMV5JY+4H43oBHkWUWBr9PsZk23Gxwi9pcSlKfKtaqKSv9zJj2rlSf5BdKoLGK
 Iqh6EPc0fPgW4W5bUmmfsBihpjPrEmtMqpOak=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561984; x=1797166784;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nvnWH8/4R/hlu04RgnM+BgMv10l5wyBi3Ck12AGvCts=;
 b=c8g2R1Vk6EkJ8m4Qy+Ky08aoMl05J7a8v5W4uDCqBbDMgJRRdN8IkYlXRfF1Lds1cV
 3DXz5WQCapGKnZjwzibYX1MPdA+ntOTfbNMVwPhMQ6ZIkDBHmXDoSxrjlQq+HHZKpDmU
 +1nJ2oaqZ8W76mpyFJkeUOCTEsXe3tzAHtiEcf/E7P9FQADQ41/4sv0OZZnYeE2t/n2c
 u9JDrNzc3BEW2ljKlyAMhybGHHeoBnixvdkWjnAQk0ZfmJ4i5kxMZbwUVR4OruGpzkxG
 xEykzqqDZ9VtdNI6fJhu8ztK0BAwsaL+FtLSMyBPX97LdXEAIwNlhLHFPjrgNoT1TvPj
 h+Ng==
X-Gm-Message-State: AB4q+uEExnbpEWzdJKuyHEkChSEYcOGuVi80JM4sbrqkKobo+JckwAes
 WCnWtZ9eniHBzJUeHOjt5NeI6g2sjIl4Kgz0mF4FnhnbSuLkS+u8WvwNOGOTwE1iAck742j1P6j
 CvVJFRc/0q3UlIr8DzNS+pGjcHApTwee8RRj6qMMBXA==
X-Gm-Gg: AZFdTZeKaCZoU7FqLNzp2nVHupoZQwDIxACT04b2jMAdouehC6oCYqupkI6qkzUZRnf
 1+/IsYdInAfodmzoXvrE485Oo3HKmLhFeLPDCjGhHKs1UUMXafhciF47jpVEjpPWZIXKgKf+2sO
 QAkK/EE10duSAc0RoiwNhcvWOcR6R/M2tQKMor0zTnEkLmWzNxFto/YQkOIquz/NBVhHshSFYKr
 g96jQNJo8ba52OELeCn2KK6FGC0HYMPMxwwG8lLNucQTMyY0b3VxzwyKeU0Cqp1ox7i3Xh1A4J6
 ngxG0FSY0QgvY5hTcS512Xr7PwoBogDajjEVgPISeXLORAzS1b+ef16PHZE4z3J4ipA0oVLZ2GS
 qeCClmT6csP4R5ThyBFAjxcFCWOWgsEDoNrCZwx8BeBwdy+pVMZTRt/KfEBuONewsYw==
X-Received: by 2002:a05:693c:8310:b0:384:fef7:5876 with SMTP id
 5a478bee46e88-38742de3913mr10048859eec.24.1796561983531; Sun, 06 Dec 2026
 04:59:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
 <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-2-0b50b0d379ec@gmail.com>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-2-0b50b0d379ec@gmail.com>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Sun, 6 Dec 2026 13:59:31 +0100
X-Gm-Features: Aa3M54omfoAM1e7n-jIYcrZ7WKokY-MtZx7wilt8Niz7h3EphwAWiPB_EZNbd2g
Message-ID: <CAOf5uwktEaGvy+R5jJ0UOXq3vUbim5MepRvkeVEKwGw1fwfd8A@mail.gmail.com>
Subject: Re: [PATCH 02/29] mtd: rawnand: sunxi: describe tADL and tWHR delays
To: James Hilliard <james.hilliard1@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Sun, Dec 6, 2026 at 1:43=E2=80=AFPM James Hilliard <james.hilliard1@gmai=
l.com> wrote:
>
> A NAND delay longer than the largest field value at the selected clock
> makes timing setup fail even when a slower clock would work.
>
> Describe tADL and tWHR as lookup tables. On A10 the old shift selected
> fields 0 through 3 for up to 7, 15, 23 and 31 cycles; keep those
> thresholds. Use the maximum delay of each of the four fields to bound
> the clock before doing the lookups.
>
> Link: https://git.kernel.org/linus/147f2a5743f8864bfc265654b1856af11c8c00=
31
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  drivers/mtd/nand/raw/sunxi_nand.c | 30 +++++++++++++++++++++++-------
>  1 file changed, 23 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sun=
xi_nand.c
> index 1705441e570..baea6dd2c41 100644
> --- a/drivers/mtd/nand/raw/sunxi_nand.c
> +++ b/drivers/mtd/nand/raw/sunxi_nand.c
> @@ -1254,11 +1254,15 @@ static int sunxi_nfc_hw_syndrome_ecc_write_page(s=
truct mtd_info *mtd,
>  /* Internal NDFC clock cycles for timing field values 0 to 3. */
>  struct sunxi_nfc_timings {
>         s32 tWB[SUNXI_NFC_TIMING_STEPS];
> +       s32 tADL[SUNXI_NFC_TIMING_STEPS];
> +       s32 tWHR[SUNXI_NFC_TIMING_STEPS];
>         s32 tRHW[SUNXI_NFC_TIMING_STEPS];
>  };
>
>  static const struct sunxi_nfc_timings sun4i_a10_nfc_timings =3D {
>         .tWB =3D { 6, 12, 16, 20 },
> +       .tADL =3D { 7, 15, 23, 31 },
> +       .tWHR =3D { 7, 15, 23, 31 },
>         .tRHW =3D { 4, 8, 12, 20 },
>  };
>
> @@ -1285,6 +1289,7 @@ static int sunxi_nand_chip_set_timings(struct sunxi=
_nfc *nfc,
>                                        const struct nand_sdr_timings *tim=
ings)
>  {
>         const struct sunxi_nfc_timings *nfc_timings =3D nfc->caps->timing=
s;
> +       const unsigned int last =3D SUNXI_NFC_TIMING_STEPS - 1;
>         u32 min_clk_period =3D 0;
>         s32 tWB, tADL, tWHR, tRHW, tCAD;
>
> @@ -1348,7 +1353,16 @@ static int sunxi_nand_chip_set_timings(struct sunx=
i_nfc *nfc,
>         if (timings->tWC_min > (min_clk_period * 2))
>                 min_clk_period =3D DIV_ROUND_UP(timings->tWC_min, 2);
>
> -       /* T16 - T19 + tCAD */
> +       /* T16 - T19 must fit even at the longest programmable delay. */
> +       min_clk_period =3D max(min_clk_period, DIV_ROUND_UP(timings->tWB_=
max,
> +                                                         nfc_timings->tW=
B[last]));
> +       min_clk_period =3D max(min_clk_period, DIV_ROUND_UP(timings->tADL=
_min,
> +                                                         nfc_timings->tA=
DL[last]));
> +       min_clk_period =3D max(min_clk_period, DIV_ROUND_UP(timings->tWHR=
_min,
> +                                                         nfc_timings->tW=
HR[last]));
> +       min_clk_period =3D max(min_clk_period, DIV_ROUND_UP(timings->tRHW=
_min,
> +                                                         nfc_timings->tR=
HW[last]));
> +
>         tWB =3D sunxi_nand_lookup_timing(nfc_timings->tWB, timings->tWB_m=
ax,
>                                        min_clk_period);
>         if (tWB < 0) {
> @@ -1356,16 +1370,18 @@ static int sunxi_nand_chip_set_timings(struct sun=
xi_nfc *nfc,
>                 return tWB;
>         }
>
> -       tADL =3D DIV_ROUND_UP(timings->tADL_min, min_clk_period) >> 3;
> -       if (tADL > 3) {
> +       tADL =3D sunxi_nand_lookup_timing(nfc_timings->tADL, timings->tAD=
L_min,
> +                                       min_clk_period);
> +       if (tADL < 0) {
>                 dev_err(nfc->dev, "unsupported tADL\n");
> -               return -EINVAL;
> +               return tADL;
>         }
>
> -       tWHR =3D DIV_ROUND_UP(timings->tWHR_min, min_clk_period) >> 3;
> -       if (tWHR > 3) {
> +       tWHR =3D sunxi_nand_lookup_timing(nfc_timings->tWHR, timings->tWH=
R_min,
> +                                       min_clk_period);
> +       if (tWHR < 0) {
>                 dev_err(nfc->dev, "unsupported tWHR\n");
> -               return -EINVAL;
> +               return tWHR;
>         }
>
>         tRHW =3D sunxi_nand_lookup_timing(nfc_timings->tRHW, timings->tRH=
W_min,
>
> --
> 2.53.0
>
Reviewed-By: Michael Trimarchi <michael@amarulasolutions.com>
