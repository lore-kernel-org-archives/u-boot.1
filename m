Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A69606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hNQFMa2Z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMudx6ef
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F83D80994;
	Tue, 29 Dec 2026 10:22:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nkrueo2QKuzd; Tue, 29 Dec 2026 10:22:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6105380B23
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798539749;
	b=Ha1dQ10/jSe7CFcjiJES6rN1fUZ6H+qKQfIbZXdkH69dLF4i1nWqA2kACm5SQHMmj2XA
	 b+NwTHuVRFf7jNIgOQFbOMOwzh7zikvEdu5KqFC+3ek+EYtOnVQaYc+WJdEqWLGekLTLf
	 LU10uyK5cwrp0Fn7FDRxHPjF7dez/taJ5OwpKKOkMDEV2qQviFGhYl6fJBDJ+5XXvXZav
	 Jl2tGpjjJ5BhVcVociNhA/ct15P1WbawhBxddWfIUaWWqDptMrXkK5qTZSHe0jJd1cnoM
	 UbrnMPW0Ln+gZhFedm+MK5bI2Gu0fDcDgZPy26U7m+f2lUYIcOOWCR3249kuzCjBpSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798539749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vqpIBzHE05uy3ChimqMRsC52ilaZhRfh3rD2aVYKpas=;
	b=fjNQe/mg6nzrQTAHnKZwDC0O0lTkRPe2MlQXMubwlmTMuEAjkLJVAHEPlMCP3MdmvFdX
	 KVAtjEkqQdzwRY1Sd3PzQfhefFEINR2sDJ1eq29hbfJQNKJ0HZUsGGBiKqiN8FQ9EqcpW
	 Fg+miDpbB0fmRo4SxPmIcL6mhz8canDw/20fRomq0nkB3T/gT9RPpV9W7XT72Jgx4Rj+R
	 oCJu7+ZCfH+5abNStD/gmVXRe4FCNwKSnl+DziM1IHP1OH9KFzHigVXVRObjy2BQ6fdPQ
	 hr5PG5HfbvFwJ7q97N56wO75UR5WxGhM4Hm3+RGxFx1xI8fcfxoJNSFVPinfvPh9bhw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798539749;
	bh=vqpIBzHE05uy3ChimqMRsC52ilaZhRfh3rD2aVYKpas=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hNQFMa2Z6tjKzE1znraDMOedfYu+HaHi2l9H0qU2jgPLxU9j4iuOfyKoIBi2ca8N+
	 WsFy7N0TGD8SY5YcrK6QIL8G7wWWCY3SDPIWl8QWNloM1PZ2gJivkm71aZXLrex0QD
	 JvCoTvgVO+UpdGiDuTTWJ194VcD1zM/5iCpNrWIuMiMY0Zeg+3APcG6XT9vgnyNm1I
	 cNajEHdnX3fnrLH/hwX/9gXXoFnGfshlHNZmK2+RjUbhQaqrha6jnbnYfeNmUJC5XM
	 sDuOivV4BQV9a+GuLmHrjcIfGwDnpX0qfKTAfsTmEW+sGcDo777PEUjv+DCFevpWPt
	 z/Gj5+MSwqYuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6105380B23;
	Tue, 29 Dec 2026 10:22:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B953C1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:22:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AAF7060697
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:22:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LytcBZobsdT7 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 10:22:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B01036068A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eMudx6ef
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B01036068A
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:22:26 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c559930c761so770724666b.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 02:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798539744; x=1799144544;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vqpIBzHE05uy3ChimqMRsC52ilaZhRfh3rD2aVYKpas=;
 b=eMudx6efI8ZWiLuaGuFSh+WwfOaDc9ZG2tTd/iWlSqazv72TlSJID5q8OR7+uvjKH5
 Sr7WtSqgVw5B+LmGrzisru+1/ymyUz8oAAKFIjdSzX/hI+QdQIDZfIpiZPuBU7VdfKYe
 hHgmN14Hzn+QFT9/GxZWhXpFgD7Z+Uqit1YVLRKs1OrVUnBFw/hxcu2x/t/No/NCX/KL
 xH/eBBb8rVhdEYjep+S+nsqnKO8g02HYtbnJwnRJ9fMMervA+I0GAnwAWv2k9sRO32b3
 6vXGpJ8vf9od84JuR7NEZfyz61DK/7rfejdOadk64DVLhdZ9+JJHLZQnXYurRZ5tFaHL
 YtDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798539744; x=1799144544;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vqpIBzHE05uy3ChimqMRsC52ilaZhRfh3rD2aVYKpas=;
 b=Zmr+398TK4MZljXMLQjfIxwls/WwsAqkW77Z9mvD2DQb9NJs7cZuYzedUtwzLftL96
 n/BBOQz7mLy7u3aGy3sNihcfxJpQzJZZkgElxNX/9DswlI2zjnzGMeNFepbLksk0W8Fw
 nK+iFQGrJfNVJ3+v2beThBAGs03QAR/OEWzHmY+4BmdRWyv92Gzf4ndSamuS3eAlGyYU
 E3Z61fY6ChpUkaG9HMxiVmFQjjZ+qF/Z5279y1+bxFMLCeOStQz0teJBOkBGaGTMuuIN
 D4eJmTO12DMlYOSo3Yk9fMHh3eLphWx4gAek4/J8t504Zn8Kj7g2vjmopFXWVBDc8Brj
 lO/Q==
X-Gm-Message-State: AB4q+uFbRAOqlsrcSqxsF7c6/ZkAoWf03XBHpt1+LRjcLJ+73BRHHKPW
 okTnYfzITaHo2iluWpAdwINkORmUGdxpHJZGRUnLxyWkCyPZswRdJl4XN+hopa9bhbV5EAQyflS
 2e7N3rHZihwxNVXdk497U5NGsg4rUQbs=
X-Gm-Gg: AZFdTZf8MDFh5vfQZQ9ZQ4C7LIK0id7a8T/wKw37S6Ssd7ld+zPKlEYQ6GgVXHuQn8V
 3NGuF/sVCHX07x0qfCFGg3LHXL+btgE8JIMrbbEaXYOxuVhyMUrqsKN6PoZyhmgAuPL8mM6ZMWS
 nmEBZeOAMUnCBN2PMVaA+/f7TAy5Ffsp1PWG3ULEgdgPIP0i6j9mKafuq/oV2mwAcHqGKVeW9E0
 eyq+oakHIcgKLv0e3JbCVgh9chnJumcHSCSKbIrWcsHdtaoxJwMZNV87NiTZECpMQK6ioN1NVDf
 EK0eeSnCcc/B6SUtrv/U1bYgHs83V0liDirgmn6Bx4LDL0g6C/hYTl0E13FSrqRfowygPge99s5
 bH4qZuv3vvoiuR7ilSqwU3f8hUBwUGkI1T00Vk4kbWjCI1x46biSFYNDpig==
X-Received: by 2002:a17:907:940b:b0:c41:e0c0:e6b7 with SMTP id
 a640c23a62f3a-c59ea7fe155mr1505432866b.12.1798539744006; Tue, 29 Dec 2026
 02:22:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com>
 <20261221-rk3128-clk-v1-2-78efd49b3acf@gmail.com>
In-Reply-To: <20261221-rk3128-clk-v1-2-78efd49b3acf@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Tue, 29 Dec 2026 11:22:13 +0100
X-Gm-Features: Aa3M54qUewWhLJshwNdN5IeHPsonzdaND8pOlQXyDH6tvahhrJ1VAeXo8fgz6UM
Message-ID: <CAC928HbhzMAf-pPdcgS0fj3btkby8YWP+dPtD=uqMZU9utn-Sw@mail.gmail.com>
Subject: Re: [PATCH 2/2] clk: rockchip: rk3128: handle the SD card clock IDs
To: =?UTF-8?Q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>, 
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Il giorno lun 21 dic 2026 alle ore 15:25 Krzysztof Soko=C5=82owski
<krzysiek.sokolowski@gmail.com> ha scritto:
>
> rockchip_dw_mmc sets the rate of the controller's second clock
> ("ciu"). For the SD card controller that is SCLK_SDMMC, but
> rk3128_clk_set_rate() passes only HCLK_EMMC to rockchip_mmc_set_clk()
> and returns -ENOENT for the rest. rockchip_dwmmc_get_mmc_clk() then
> returns 0 and dwmci_setup_bus() fails with -EINVAL.
>
> rockchip_mmc_get_clk() and rockchip_mmc_set_clk() already handle
> HCLK_SDMMC and SCLK_SDMMC. Pass both IDs to them in set_rate and
> get_rate.
>
> Tested on a Powkiddy A12 (RK3128), which loads Linux from the SD card.
>
> Fixes: 9246d9e54194 ("rockchip: rk3128: add clock driver")
> Signed-off-by: Krzysztof Soko=C5=82owski <krzysiek.sokolowski@gmail.com>
> ---
>  drivers/clk/rockchip/clk_rk3128.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk=
_rk3128.c
> index 80d33c68e..654bf18a1 100644
> --- a/drivers/clk/rockchip/clk_rk3128.c
> +++ b/drivers/clk/rockchip/clk_rk3128.c
> @@ -500,6 +500,10 @@ static ulong rk3128_clk_get_rate(struct clk *clk)
>         switch (clk->id) {
>         case 0 ... 63:
>                 return rkclk_pll_get_rate(priv->cru, clk->id);

I suggest to add here HCLK_EMMC case, too.

> +       case HCLK_SDMMC:
> +       case SCLK_SDMMC:
> +               return rockchip_mmc_get_clk(priv->cru,
> +                               rkclk_pll_get_rate(priv->cru, CLK_GENERAL=
), clk->id);

I suggest complying with the coding style of rk3128_clk_set_rate() and othe=
r
rk...._clk_[g|s]et_rate() implementations, something like this:

    ulong gclk_rate;

    gclk_rate =3D rkclk_pll_get_rate(priv->cru, CLK_GENERAL);
    switch (clk->id) {
    ....
        rockchip_mmc_get_clk(priv->cru, gclk_rate, clk->id);

(Even if this means making an unnecessary call in the other cases, but this=
 is
a separate point that, in my opinion, would be better to change in all the
drivers at the same time).

Regards,
Massimo


>         case PCLK_I2C0:
>         case PCLK_I2C1:
>         case PCLK_I2C2:
> @@ -533,6 +537,8 @@ static ulong rk3128_clk_set_rate(struct clk *clk, ulo=
ng rate)
>                                               clk->id, rate);
>                 break;
>         case HCLK_EMMC:
> +       case HCLK_SDMMC:
> +       case SCLK_SDMMC:
>                 new_rate =3D rockchip_mmc_set_clk(priv->cru, gclk_rate,
>                                                 clk->id, rate);
>                 break;
>
> --
> 2.55.0
>
