Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9EF606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 22:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uGURHXyc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRuGzgPH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 987F5810AA;
	Sat,  5 Dec 2026 22:13:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qslIcp2vNSlX; Sat,  5 Dec 2026 22:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE2B580F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796508815;
	b=EA/kf7noXuyeWPmZ6fm28E8QRWn9FGwcZbw+8bBCEFSzGdH9HJotag9PKrL9VHvgBNeM
	 kFBDoXv03nZ+gaxepVKnoyzHiqtGIoQlNyQn9tWNFcoFtRCCIKvPrW+sHEe7gtRvAImcx
	 wVjxyx/RlMpPC1xTXP7TtCwAmfNLSW8vs/9HmLpDyWkNq18ofvJNycwF51im7g6JgpdBr
	 EYNM77EbIGW20Hp3IEjoMBm3byGE5s2K2IdaOjyr/OPVs6o+msJ4WyFt5JTaBdLHVMvCz
	 gtBihRYNDgbtL1cNOw3USrR1VaKU+9NVKCEn9rHIEP7cXZy8h/RyjpCGxdSdIAPEkWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796508815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OyadXxGlZup20cwQn//73DNMkxpAQEu+BdTAUNmSbSc=;
	b=SsYLuqcwYRPvefXkkM4JGfDdv/gg9mSI9fcB9l2MXTbdoUwFZAjZ6QUDXY7KloKnaxQy
	 meUEyJ/vTZvzW8oLZKV24/4hQ5Vr0Dhfw2kJ2TQQiOjs12+1BJMjVKPKl+YT7qEAkqopE
	 r0OEZODk3efU2iz66UJoNvN/vqTFAJBWrRGOV+qV3e8j0PUiAeOUNb+FB/+urzxz5CqMK
	 1elFFHPJTQNo2rcM264BpioeHjk9NRc3OJESjpufcZuqBYhD7GPw5DlyDzX0wG4sO5ZpT
	 7fCxEPsoPD8SPLHMsvpcIkPFjvaz8w4uoyHydvp85daD/E3N2I3p641yMlCN5MOAncA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796508815;
	bh=OyadXxGlZup20cwQn//73DNMkxpAQEu+BdTAUNmSbSc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uGURHXyc2EMaMTmii0qbRdYOniRDLUyG6r5FJ36yTcsyPKxNggUMx2vk7LKFfr+hN
	 smKQMl7hubZntJ6q7/bHOcZqlui4KrPk9sHj7YjXvhBmDQhGCF4JXW87lySzylwi7A
	 MV+uOMfPaRgzKI1v74wl6BMx17mNpgXqeLno3+vfAznNDEBiS7xDBfNJcd8IEP1Ble
	 GXORxAqFD+yvR59meSBQZ3Rs0dwjyu7lkh1/8zAlxSqdSwl/cTUWwX+fc/LZnun+J5
	 hNev5UDf2eFw922SmN1nUX626ZjWiR5XRDYqK9/MM9X4oQ0rmw6M2aEwb4XQfRZWfa
	 Uxp+gEpIE2VDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE2B580F7D;
	Sat,  5 Dec 2026 22:13:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id ADF0233E
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:13:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 92C8A60642
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yv-kOYmgy4c2 for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 22:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7147160632
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JRuGzgPH
Received: from mail-lf1-x134.google.com (mail-lf1-x134.google.com
 [IPv6:2a00:1450:4864:20::134])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7147160632
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:13:31 +0000 (UTC)
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-5c08539c827so1732997e87.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 14:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796508810; x=1797113610;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OyadXxGlZup20cwQn//73DNMkxpAQEu+BdTAUNmSbSc=;
 b=JRuGzgPH9EZLK6ssDnImMpgwaJr4h7JTK5rcxuw8xG39alTP3jToWdc2FPYGLNbyN/
 a8Y2P8XiNMDp2AiSO0eg+JtDivJajuYf4QBwyZDXEiiRy3UlLfMiorHTu+k3GwvbkOP2
 rjbrvWwoOnhvPVbMiIo7nr4oGFZgwr6dBSzBrcN52IllbAIJxaPWOZBsy3v0Jq73pUlX
 O7VXkhao8sPSHsL/vxEwZedAPLBRwnHd+EHr1KX2gepMJNVu3pMN5Yu06J5ElENXZSmP
 C5tEPhJ3HqFa0l3EwyIZILU32zhzmh+yj5OjszypbGbNuholbUY3BTkmYs95jxcQvrs9
 rilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796508810; x=1797113610;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OyadXxGlZup20cwQn//73DNMkxpAQEu+BdTAUNmSbSc=;
 b=dfXXGkKfcUbyicItJcInCVG8nlM/ufHLySZd+2wWV47MtaUhU0vKG44B7TuRYTIeTD
 LGUb5J3SRtYrh7hMYnDkCGlM2Iv0zXrIYfn6s6pQDoo0n9MQYBxR6pvKNdaF10vosvAM
 BzmywMnStTMxPa6dlUJo861+A47sV1NR3ryM9Q1h7kYcQIzWV3olpliHU5lhAYJuXfh4
 iI59A8mS8zHlk/Y10hjt4ijtISUdbyiMoSHeVZhSAVB9ga1QaPlVL9lzNMnyVAsB9jHN
 XLINBZRy/d/VM0B8/jgj0/BrGbQ5o79xcCAtO7gMqfszdF/bqj927aLv412ouadY20yz
 XRgA==
X-Forwarded-Encrypted: i=1;
 AL+hErGF7H6pwSrN1hIq12PjJA4CIZZJNbCdW/3HslHshfxNwMgcKa13mamPUP8GG1VhVlDPcIF8zvo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEGi6yp4ndWC9biyeU+26LrUVAsqyCbk+lPUIZ9oBRYYSeyUStr
 dZ8Vy6AZ/gjB8q6h1TFF1u4tqFpETg4Jcv2I69qsMh48KNa2+nQfqZ2DpdflBa/Oe0mELxhbfS8
 7QKbm4mRvYvA3huiWjUaaKyWIjkPAHRA=
X-Gm-Gg: AZFdTZdC7jll61vjyfrJXAWG4qgOpGs/ljhwznocIA30x84gVa0NovFa21tCV3/AGbN
 0h6fC+lUQ8FxxoExI/s0WG5z7LKuzJVfaK/QcjyhAzREBuzRuztvJA0pAd/lsPsi3aXy3jtnM6Q
 OTDSHdJyTx9Ju2yxw8JhM6rmQDoDvhVHAfWmV4Aeps3pEWiEtZ8IZit+/IsD3N8lG4w9xY3I/7U
 0C1QIXavpYyPkBlp/JjexR6ipZs8mN5k5V8BthGu4caoqB+nkbaTcvpgJVdMVT7LXzF7kEpI5zr
 /ykRYFPy4SyamC23/zx4C0qSpyMLqXj+48xoV+92pHx5/RCCvV218NaSldFrnvVBaEN/9vq4wLo
 PYoGb185dDQ/N/80KoXZ1e4EtdlcW9kvzzjj8pwZQ7moDplsvGCNI0zgz/EktQKD8Drk7haXg27
 uggOLB/h5550hv72OsdHAb/TewBw==
X-Received: by 2002:a05:6512:3a90:b0:5bf:e643:cb75 with SMTP id
 2adb3069b0e04-5c38618174cmr1270017e87.48.1796508809606; Sat, 05 Dec 2026
 14:13:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
 <6e13d5d33627302c12500ef712bf4a1c32947dee.1795694935.git.nora.schiffer@ew.tq-group.com>
In-Reply-To: <6e13d5d33627302c12500ef712bf4a1c32947dee.1795694935.git.nora.schiffer@ew.tq-group.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 19:13:18 -0300
X-Gm-Features: Aa3M54qrKWm4IK4VZu-ar00RLLnzIZnLOQWVtZDfsQZXeyfja-k9pWq_GTSEDqc
Message-ID: <CAOMZO5CG5ES7yVGhGo_fv+UOJ0EOFbNsKiByRwcys9Pz0np0yw@mail.gmail.com>
Subject: Re: [PATCH v3 4/7] power: domain: imx8m: do not unconditionally
 select CONFIG_CLK
To: Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Stefano Babic <sbabic@nabladev.com>, Marek Vasut <marex@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@ew.tq-group.com,
 u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Nora Schiffer
<nora.schiffer@ew.tq-group.com> wrote:
>
> No clock is needed on the i.MX7D, and currently no clk-imx7d driver
> exists, so CONFIG_CLK can't be enabled.

Could you reword this to say that the i.MX7D power domains don=E2=80=99t
require CONFIG_CLK?

Dropping the select CLK looks fine. I checked that all 31 in-tree
defconfigs enabling the GPC driver still resolve to CONFIG_CLK=3Dy.

> Signed-off-by: Nora Schiffer <nora.schiffer@ew.tq-group.com>
> ---
>  drivers/power/domain/Kconfig              | 1 -
>  drivers/power/domain/imx8m-power-domain.c | 2 +-
>  2 files changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/power/domain/Kconfig b/drivers/power/domain/Kconfig
> index 46c127ef05c..8809887b1c4 100644
> --- a/drivers/power/domain/Kconfig
> +++ b/drivers/power/domain/Kconfig
> @@ -43,7 +43,6 @@ config IMX8_POWER_DOMAIN
>  config IMX8M_POWER_DOMAIN
>         bool "Enable i.MX8M power domain driver"
>         depends on POWER_DOMAIN && ARCH_IMX8M
> -       select CLK
>         help
>           Enable support for manipulating NXP i.MX8M on-SoC power domains=
.
>
> diff --git a/drivers/power/domain/imx8m-power-domain.c b/drivers/power/do=
main/imx8m-power-domain.c
> index a3ef49aa67c..b5c3b2e2282 100644
> --- a/drivers/power/domain/imx8m-power-domain.c
> +++ b/drivers/power/domain/imx8m-power-domain.c
> @@ -517,7 +517,7 @@ static int imx8m_power_domain_probe(struct udevice *d=
ev)
>
>         /* Grab optional power domain clock. */
>         ret =3D clk_get_bulk(dev, &pdata->clk);
> -       if (ret && ret !=3D -ENOENT) {
> +       if (ret && ret !=3D -ENOENT && ret !=3D -ENOSYS) {
>                 dev_err(dev, "Failed to get domain clock (%d)\n", ret);
>                 return ret;

Could we call clk_get_bulk() only when the domain has a clocks
property and propagate errors from that call?

The i.MX7D domains omit the property, so they can probe with
CONFIG_CLK disabled.

When the property is present, -ENOSYS can also come from the clock
provider. Ignoring it here would let an i.MX8M domain probe without
all its declared reset clocks.
