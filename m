Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E94D606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 22:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1O/HQHIw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0VbbzWm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73F1E8109A;
	Sat,  5 Dec 2026 22:08:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xGw5iA2GSFez; Sat,  5 Dec 2026 22:08:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C11BD8109C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796508513;
	b=T398M3tEcqqeNK5FPqmhu0DZAVl4L0/C6ilKZc6ZqN/D2zLayhIMQfEvqTYuItDx1nPQ
	 Wrb/jk2jF14FZe9NL7QZDVjgSY8OtrDVbrZ7ioX1fG42aAAThw2hMRjX+2KYNKKRd4rmU
	 UjYFKZ0UlLy5H8hDb25zaY55zM9W+nNPauABgiRjaBZj94h/R2sHq+ghJgpATWP1zu3AX
	 UNuXaM0LJx5dKbJOgWlRQE59kzm5Y7RUxUJZsPiw7u3GZlcuZwVkh4pGZVZRu32DfJqD0
	 I0Qvvzf7rk78u+faV+FybfS/84GSQwUV+Ws8VBw6o+ifdI/BtuBa8IC3z3QqUMq921w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796508513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YvQEt9jKH4pbYu7iFE8Yk9r8FKzAdGVtdQbQf1eL4aI=;
	b=Orom4RDb7LjV+g2/z29As8GdiBbf4bs4UtwTDpnPmHm0a1P+060QzmxdOI+HOUymgLTr
	 ZhuDUDqnDXl/f4N+umvOP03Cz72rasP+5X67KrmKI87xZUUKP5HCehUzEmKM+rdEfosy+
	 2QxH2u8dmpWTa9Txi13TR+dsOt1BnugfPO+5DlILPrdKS2iX+G6GBSbRjxmopgCZVOMC7
	 0sVWPg+SrjO4k+/GA2jHlu41KxnzYfDhLA3/T57K5WqE2nQf/4tQ+6xjym6HbIwOyOh01
	 rHaVK9kL/jLi8SrH3pKhBOPQBUIeLZVYmK9WSXR3MA9HAQp8R7xkRRveQ8P0rH8kDLw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796508513;
	bh=YvQEt9jKH4pbYu7iFE8Yk9r8FKzAdGVtdQbQf1eL4aI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1O/HQHIwp/RBLHofv96OYhYxv5ry2y8nUdz3oe7LfunRMz8OruYEwP/vy5eWAt6yd
	 pv1HHZsHClwBl3/7apG89HkLzXq0hzkLu9dusSjl77319zJkUwLwRo8t6WOHIQ5Ve/
	 uL/FVhvxFuRZkmU1EB+umOpGzPpRXIeWAYSvdll3LdCCERJ6nssw658wZKswbgrVQ6
	 kZ7MOjo1IM50ln4MdpTz3Rrj2HiMrilecCgxdUBFOFqtDt2tvSFcwe0aLzBEQOMMSO
	 gwdPnOAhmwxktdHJqDdW6IsapSflxIwwORklZr6TIJkSKdLvGjnB6XXKO0U5MxgnIx
	 qQw3f+mBPALpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C11BD8109C;
	Sat,  5 Dec 2026 22:08:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B7B1158
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:08:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1D66F4005F
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:08:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vxNu52MbMkAw for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 22:08:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2322D40052
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::136; helo=mail-lf1-x136.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=X0VbbzWm
Received: from mail-lf1-x136.google.com (mail-lf1-x136.google.com
 [IPv6:2a00:1450:4864:20::136])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2322D40052
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:08:30 +0000 (UTC)
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5c3683264fcso1436588e87.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 14:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796508509; x=1797113309;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YvQEt9jKH4pbYu7iFE8Yk9r8FKzAdGVtdQbQf1eL4aI=;
 b=X0VbbzWmfxgtO1Ogc12NCy3GqA/MwOqsHRmNZC2ihmLJMEEPDHhsWUJUv3TXEzODoM
 kMJyR2rRYGY/GLjlszkqugvxXrPM0HbkYGJmdblmwX8DS0y4Pd6y6OE4H284biUMd5h5
 oipzqxnaTlT+ct4dt2mjsfbWQ5yiqNw5bAMfm8/wYXKb8rs5IWGPmAPz1FOgBMn/ah13
 EUpjMYLOfhCC9prFa3Lo8GoSn3a8XK2lp2zXzqyYuZGWjPCFUxSWhqWC+JUC+UkuZQOt
 x7rZR36MHoXndxLolhUPVxNqNRQju0J4gvvtj8tRsBFCyscuizQ9IEI+niUwh5C4BLvw
 BGPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796508509; x=1797113309;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YvQEt9jKH4pbYu7iFE8Yk9r8FKzAdGVtdQbQf1eL4aI=;
 b=jOSgjd9gSNYUGhyPVMp0zPLvLU3KRIA+6ucvI8JIZMy/Mz122h9xC7Ih6DEgrpmHph
 0LoY1eurHgdfOnkAL1OYTOpBH+Zcouw5Ui4o9VrcuQ1xMSNPrIC6hR/Q2y9BC2dcIWgv
 LSnoqO9OM6ZtvBIMx+VKtBwv9/QxM1PyicHqkfdj1r6vUJmk20cHUwT7vKeEhHX5dUuy
 asyBa24gzY8LC/Lg/xp7UmJO9Xl2nUBPjP0CYh9vEyt5mblpUsxk/p1WzhtDeIl0ohbD
 TgIUiGvAPRyUGtMwaOY2O6YwlA3+yq9hbaDui+E2truB410H5F7NtNVoGoEO++nIcs5z
 3sKg==
X-Forwarded-Encrypted: i=1;
 AL+hErFQh0dCXR+eqN9R3IfEwqmvNiDVXKbcVYqLKS2fMVYbNJUMlCUlo1xnzHwkuqti1hZz5R3iG48=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF/ApeeiPqHACS/8qo2TKEfGb9mVEiotwqxQihukzt9xbOD1bdq
 wCsL1fBLQm6+OTe3h4QTVHEKlPHv9ZJsjrmXto/HR796lNvg4zvFUjXSA1KQ5VtYxHHXA0dFo0J
 zT/B81WcF5vqTmHKSlYNLGRD9dyWiH6E=
X-Gm-Gg: AZFdTZfGLAin9eT0GczYoefqJfExgcIOubwCbqGbMOjStFljZE661jDHUyNW05LgRVJ
 djP2J0QhQ39u074wMqcnNpk0l+hytlZo4wXmisUwzabmschdOA5kzhDCEBOZAxvAsvHLczuPhqd
 aHXXVF5Q9mwXHwFwYbJNdAC3uH5QDrQvbNnZ5QALDRB3jSxVkQO8DbXPBbp+k/YmHmJv6C0dthw
 xtq3XZdsOLmvprv43KqquL3DSt6izADRFhwO9NQzmyr0YndFoyvP0rZnHUcqXOLPPDVVKyRW9l1
 ffi5DkXtOHpqhngqL0+37q3e007TOpcEotUCM5weh8QgsDJDTeiN0ZFLKDgGz1/+vA32wVrOOhM
 wwxPF8+bE+e2dfixNZy7k+vOf++hYx4s4vXFResC/dFlXB9IcjISTaMXaue+9F0VXID9ctGBvbG
 opJwiZHmaZJElQNoBsiZln+ojl7Q==
X-Received: by 2002:a05:6512:400f:b0:5c1:5b6d:af59 with SMTP id
 2adb3069b0e04-5c3862219demr1318354e87.66.1796508508456; Sat, 05 Dec 2026
 14:08:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
 <d2b13ad33afb19f47c9f25d039b0915d26172d6a.1795694935.git.nora.schiffer@ew.tq-group.com>
In-Reply-To: <d2b13ad33afb19f47c9f25d039b0915d26172d6a.1795694935.git.nora.schiffer@ew.tq-group.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 19:08:17 -0300
X-Gm-Features: Aa3M54peYm8lWypMW0kfZw9utDr3-A-dOWo2GctHcy2LI5ZEHB06zDQbqfnh7Mo
Message-ID: <CAOMZO5D+oGz=KGcqsOPFUqXb+NM0FSx_sY58-cVdrF3NyoQ5Gg@mail.gmail.com>
Subject: Re: [PATCH v3 2/7] regulator: anatop: add support for
 anatop-enable-bit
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

Hi Nora,

On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Nora Schiffer
<nora.schiffer@ew.tq-group.com> wrote:

> +static int anatop_set_enable(struct udevice *dev, bool enable)
> +{
> +       const struct anatop_regulator *anatop_reg =3D dev_get_plat(dev);
> +
> +       dev_dbg(dev, "enable =3D %d\n", enable);
> +
> +       if (!anatop_reg->enable_mask)
> +               return enable ? 0 : -ENOSYS;
> +       return regmap_update_bits(anatop_reg->regmap, anatop_reg->control=
_reg,
> +                                 anatop_reg->enable_mask,
> +                                 enable ? anatop_reg->enable_mask : 0);
> +}

The i.MX7D MIPI and PCIe PHY domains both use vdd1p0d. With patches 6
and 7 applied, if both domains are active, powering either one down
clears this bit and cuts power to the other PHY. The power-domain
reference count is per domain.

Can ANATOP follow the enable-counting pattern in
regulator_common_set_enable()? Update the hardware on the first enable
and the last disable. When a disable leaves another user, return
-EBUSY as the GPIO-backed regulator does. The regulator_disable()
helper used in patch 6 already handles that return value.

>  static int anatop_regulator_probe(struct udevice *dev)
> @@ -229,6 +263,12 @@ static int anatop_regulator_probe(struct udevice *de=
v)
>         dev_read_u32(dev, "anatop-delay-bit-shift",
>                      &anatop_reg->delay_bit_shift);
>
> +       ret =3D dev_read_u32(dev,
> +                          "anatop-enable-bit",
> +                          &val);
> +       if (!ret)
> +               anatop_reg->enable_mask =3D BIT(val);

Please reject values of 32 or greater before calling BIT(val). The
enable register is 32 bits wide, so the valid bit offsets are 0=E2=80=9331.
