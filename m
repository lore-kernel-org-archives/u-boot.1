Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69928606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 23:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pjEUsGuE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqKKH5HJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1920E6063A;
	Sat,  5 Dec 2026 23:02:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mdpvHR9a81TN; Sat,  5 Dec 2026 23:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 517AD60629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796511759;
	b=Px5vnWq6WT5cTx5o086ZHFt0zNP7eL7OlVfzjIMTIuTEnosXAURI691YGbje71cCnWU4
	 r8NkL/Auv55vEO1WdK7SAzJx2J5g2cjCOFKHdopOaRTlrMpdtJg9ZNXZhp4zEQpV3dLog
	 t/M8800ZQCgci5exlbewqMr9ub/CnoHngNv1LgNqX96zQXcedJpdo22d6EKzOLVzQiVb6
	 GY+gz6yAPjn9KUrV/5xveM1vDi0w1CbYcpOwKPZ+TJrfdeUKH0/yqc4a6xPLAOMKMr7Cq
	 MiQNF+zT75tOeBuyS1Hg6TfwGLrUtYsFVlRELOLCvCdf9CDyeugDhBvphhG8bzuz+dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796511759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7/Xd/F5efNBF99RnQyRlqEO1g76/VELnBkC2Lv2XAK8=;
	b=m2biKqBLAD83AkHc+aoVlwhiWsSRdU/0lUg0xLeMncO0qcEFgbXBYg30hkKVkvtYJgKA
	 IG+f9rBCZ0gdrzLB5NfWKbWSY4ofEfFIkTVOOSNkdSFKcqzAChjXAtMjyzMmK2SUF+yMy
	 TtBp6o207QrTyFa3anBLeFtCYwg5AIgt3vS0C2MdDI9Mguh6RwerINAiL7xA1+olBo2xc
	 ty5xYAZ6mWSnXasqA6aU3IuZLQBXeGIsoSABwmyZvAvfOgsIv2Xn4opqzE4vxQMWg7dGa
	 u4bShC0ZyleSN52Hy73eboNB9tUCNuACvNM4cDc/ZYItZDHjppqIqpbe7ylhvQM+kbg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqKKH5HJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796511759;
	bh=7/Xd/F5efNBF99RnQyRlqEO1g76/VELnBkC2Lv2XAK8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pjEUsGuESATGoYkeV6MDfZhwkJhty37STt2tUmkZeaICi8WOtC6xlNTJvtdgAtS28
	 I1uMRAPQ0pnFm0lnKxH8VKjcNdfx3L5RtwOVOdLlzgnR1Qk9QW4ifj9VZg7hkFLjU+
	 5M/Jt9l6CxHvCl/yd9J7YbjNp55daX/38MgQ7LaGVICsqj7XMHwNHSBVhsdFxa2w0V
	 koXIdfuPxnsEHd9nqrPZuCXKgfDW6k2ulIsH2OobPC3xI9JrnOQKpvanRcOIJff6Va
	 GIuIpL9ObNyOaTzerEdn+78/RHTfdsVWiKAfZ6xVtRGVqhpYDz+qYgvKrsazAMmIQ5
	 wbjxqAuQbDASg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 517AD60629;
	Sat,  5 Dec 2026 23:02:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C1342C7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 23:02:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7DB6F60629
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 23:02:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CxRPqkvfyw9l for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 23:02:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 624EF6061C
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::22b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22b; helo=mail-lj1-x22b.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=KqKKH5HJ
Received: from mail-lj1-x22b.google.com (mail-lj1-x22b.google.com
 [IPv6:2a00:1450:4864:20::22b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 624EF6061C
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 23:02:35 +0000 (UTC)
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-3ae7d1ce1bfso18633151fa.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 15:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796511754; x=1797116554;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7/Xd/F5efNBF99RnQyRlqEO1g76/VELnBkC2Lv2XAK8=;
 b=KqKKH5HJlP4ZWFy00q/j9dFudT1I2yPZLYf7GDgoTdvuQU1eUyDHVJy2vd033tmqmz
 nv1j3hi8QqhcU7UYXaGk1T26kF3bFC7Uy86xG6+i4eRK8VZMxqO4ppDrM//3dI+cmnto
 mAKSoayZzjMJ0LZfl3gU9DX3KzysZ4Or87IBGsMlTnDJ22UpMRHBK5/mNDxkS2X9AUKc
 YBBXdxSV0uW2eIf/Eet57nYh3x6tSyYbbhRWSLpxWhIKdEu/S9qqi7oC7UVsPAKiXkz2
 T9/NUHtUNgJgO/R9X8XgzYJBsvtoPUmmBvMOl57ICbvVV6+cwDDs3izaFHIcQoI0KajJ
 6xDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796511754; x=1797116554;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7/Xd/F5efNBF99RnQyRlqEO1g76/VELnBkC2Lv2XAK8=;
 b=uU2qnDBfqNWfOYe/nP284nl5R0vw7qRcrN4JR01LgplldasnQ+mwT+nQCYcXbpEco4
 5jWds+6fp8IKWYRrEdIvO443Nd7pg+tU+thYMmqLmYNH/xfx4xheUtNWGStPCcTIbL/A
 3tGYRr/tHPyr9RA+74loPZRJteTd82rVNl1cyFU7dLKLtE24xrJMTNyYjbW29LFWepxA
 onYW7jxyi/cedtU8P4RVrX8pjp9lVHe+h/tzjghWi2DnCNxEOtBumfeOTbqSD+rVZmZL
 roTWa8wQmqPFgT22J0JR7RsP42QSf676IPYVTz/A4DOLsX/CKEMmaY0gTXIVsk0SnQlj
 mTOw==
X-Forwarded-Encrypted: i=1;
 AL+hErGHDVp1WYY7uVn4gGcMlu8d8okzjpby/RTsQfmBsv3zM3XKEf/w2VCF2USJ4ix4515BbruVB3k=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEH2qWZj1qK1PmhldxZycMbAEnCRbjQzBOgg8mDmcUCcoedF2Ab
 jdEN+b0Rf3Jw/WmATS8pUz+x8c3oeeVjoTZxzJ5jitH2buJJ1VcskVqIm+75jCAvloPIPh5CEMF
 dlghxhuxEHh0B+eLiUsDRPGXuSrj3G+s=
X-Gm-Gg: AZFdTZcBtr6t79qBWXr3UZ3CgNqeDAosx5CKhDbNTyovPWRAAINN5z8HBsT8JHLOSQt
 MUWOzkJoQYXt8PLj5QcZJBTgmIRUmR7kf080psHw1auanG2/iJ7i61y8VC7ulIXTzRtATyvMwcj
 GC/YdSjzLM2nz/0XS2+qnvf+D+ZtJ7PSjnAWEv4fUPeEJQAjw7syR3L/ntF6h0a8AmeWUvi1TBK
 0/PVPyf51S5FssLW7r7YYPFOfDV4c9H3RkMK9IsjU++pIIORWKCPXhI0c5mOVp0UD/W+ZpdmvVC
 x0cHaPGFIe2PcuetjxZ9H9IQGm4lzwB27Oqg7EGliezXeD0LKE8GkLsYNAjrbPpTtWDVfkEKWTm
 usSYvOegAGJxRV3E3GVCO4IVti7YjXCGAvSKG1IP8cZmYPJdWbJzU61CBNBK5Eew1Jo4hG35zbV
 b7nZyWe2fHBTbbEO1t/c3EC/Hq10kep+5dDFsEEqqtsC5lvXA=
X-Received: by 2002:a05:651c:e10e:10b0:3b0:187b:c4d4 with SMTP id
 38308e7fff4ca-3b0187bc826mr2287041fa.29.1796511753807; Sat, 05 Dec 2026
 15:02:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
 <c1f130e537b2e0a99c70b563c37d5284ee0b0ef1.1795694935.git.nora.schiffer@ew.tq-group.com>
In-Reply-To: <c1f130e537b2e0a99c70b563c37d5284ee0b0ef1.1795694935.git.nora.schiffer@ew.tq-group.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 20:02:22 -0300
X-Gm-Features: Aa3M54qYKb_WlldeRX82xlf_9q9uPxQEVCx1cE-H4aSZ8mwz3W0oKzuEdZSYsWo
Message-ID: <CAOMZO5A4-26jS2xRXQdv60FxuAMAmoQ0GpYpMuudrVv9baT91g@mail.gmail.com>
Subject: Re: [PATCH v3 6/7] power: domain: imx8m: add support for power-supply
 regulator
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Nora Schiffer
<nora.schiffer@ew.tq-group.com> wrote:

> @@ -450,6 +464,14 @@ static int imx8m_power_domain_off(struct power_domai=
n *power_domain)
>         if (pdata->clk.count)
>                 clk_disable_bulk(&pdata->clk);
>
> +       if (pdata->regulator) {
> +               ret =3D regulator_disable(pdata->regulator);
> +               if (ret) {
> +                       dev_err(dev, "failed to disable regulator: %d\n",=
 ret);
> +                       return ret;
> +               }
> +       }
> +
>         if (pdata->has_pd)
>                 power_domain_off(&pdata->pd);

At this point, the power domain has already been powered down.

Returning an error here causes the power-domain uclass to restore
its usage count when reference counting is enabled, even though
the hardware domain is already off. It also prevents the parent
power-domain reference from being released.

Could you reconsider the error handling here?

>
> @@ -458,6 +480,8 @@ static int imx8m_power_domain_off(struct power_domain=
 *power_domain)
>  out_clk_disable:
>         if (!domain->keep_clocks && pdata->clk.count)
>                 clk_disable_bulk(&pdata->clk);
> +       if (pdata->regulator)
> +               regulator_disable(pdata->regulator);

Please drop this regulator_disable() call from the error path.

If the ADB400 handshake or PGC power-down request times out,
the domain may still be active and its regulator should remain
enabled.

>
>         return ret;
>  }
> @@ -515,6 +539,16 @@ static int imx8m_power_domain_probe(struct udevice *=
dev)
>         if (!strstr(dev->name, "power-domain"))
>                 return 0;
>
> +       ret =3D device_get_supply_regulator(dev, "power-supply", &pdata->=
regulator);
> +       if (ret) {
> +               if (ret !=3D -ENOENT && ret !=3D -ENOSYS) {
> +                       dev_err(dev, "Failed to get domain's regulator (%=
d)\n", ret);
> +                       return ret;

Could you check for the presence of the power-supply property
first, using dev_read_bool(), and propagate any lookup errors
when the property is present?

This avoids silently ignoring failures to obtain a declared
supply while keeping the supply optional.

> +               }
> +       } else if (pdata->domain->voltage) {
> +               regulator_set_value(pdata->regulator, pdata->domain->volt=
age);

Please check and propagate the return value of regulator_set_value().
