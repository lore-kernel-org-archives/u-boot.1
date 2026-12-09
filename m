Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3EE606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oKy8clT0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1yKTIcq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5245480C8F;
	Wed,  9 Dec 2026 20:39:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F0Bs6T8NWj3L; Wed,  9 Dec 2026 20:39:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 924C080F1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796848776;
	b=T5wE3CEfooBHNjaaC7L8M/ZYGvhmy2EQTq8309XH7tiLJHRrr/bXL7irbVnX6WBSYhFy
	 vc87vD23YX8K2EZuCjdXoLAnmaoHtcQFu7zitlYTKcKqFfn5cVYixZ2UCT6M0jjsgw5yh
	 Ixzfx5G18XDwF6k3510cw9XFJLxQGsDYaaILPBkBKHgT7tKh5afoR71kmkCYWCqfAxFPF
	 mcLlf5I9GgpwfStfnhynIgdz2GYWaI8a7B/qnqBvXGiP0b0UcIH+jpSdc7jF05nwX47kX
	 fRolTFGHL5CcgpLGsHvUVSLGx8boHKMHP8J0Hf/7uIWbq6zUoDSJR+VqOLX8drFAzVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796848776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1xFbNdR3Ez2jqpuQEaKT8Ygyu7VhdgTqEsyNgr+gRc8=;
	b=WwIEF3ns29zeO3RWoW8SshNt3sIsaD1D7CE7606cXVIUYb8tSbu7zLg+oiDbH1EVtb1g
	 KrjoF2WtLDOepHLOF6Ed6Gs/wSAV2bx+TnGNF3g4BrWzY0nbZN/tLyH38VAMeqQ2QGUXQ
	 LIZL+19cWUW3r1KqXJkn62iIeFZvy3eHnctM4Hc7IBk+2ihXUZ/V3CNVyclO1A9zmDf7d
	 nJDXY4TPJQQmmsfXUfKIeTjLzB4smXTCAAu11EWucy8YTJWouKiXbdXh02loGXbbeLKSf
	 9OAThq7M3JrpTelW+4Bh6o24xq2rCeV3bWKPZw/CMctUQDslmKVHV/K1CSkPEEXSuAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796848776;
	bh=1xFbNdR3Ez2jqpuQEaKT8Ygyu7VhdgTqEsyNgr+gRc8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oKy8clT05FN9J5+GQJbeC1b2UJBJ0Dbe7fHzKQGbtOWUCoDejK7qe7Qc8I6Lnd+Mi
	 aP1XRazQO7XsrRnA2yE6Gn5OAN+H/L7bQNbUxkmB2dVq/2QAzYdnRjLGohkubHfN0E
	 TcLfnscRxFaaOkzCHCfFxXeyMqMM6yyPvLYfiWikMYfqiXpEhCEzMU5pTaEiC8+wkA
	 sHNmcvrPtxNQ4noC/fmCFu0SbwpjawrY5CJ5zSLUGzbiHLaQsgTUO4wIKYHaBdnqtX
	 RCgqJHyibUyUe7Tp+F5TL01tbSS+0XRdL+kMel5wBqEM136ee/FlkBomCd26koc8XB
	 o835+Be60euig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 924C080F1B;
	Wed,  9 Dec 2026 20:39:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BD861BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 19:24:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0DA2860C21
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 19:24:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LmVuDsIMjXmJ for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 19:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93CCE60BEE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=x1yKTIcq
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 93CCE60BEE
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 19:23:58 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c516a574bffso202609066b.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 11:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796844236; x=1797449036;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1xFbNdR3Ez2jqpuQEaKT8Ygyu7VhdgTqEsyNgr+gRc8=;
 b=x1yKTIcqwsfUt6Mr9AQnZsVSHUFptaWtBKiT/kk2oXVNMeVuS7m+x/z0pOc/TyQkw6
 YcwCpaq6L495ogni3IQKzQCUvWQO2ZVYfyvWl9fiJnVicZu/ZNuMRvLl92mzhMKzIDvg
 igXt4ymiaDVvszwrMcFul3EqaWuwMP9O6CNTQ8ubv+B/0Env3YqCRzxQ1D1ck7kOrpfU
 +nI7EhZ8YVM/+cloF7ifRFKUKw/I7rB7blKKU131icEeDH/j01M46XC6Qmo1wwqf+iWh
 s6ofiMuvWF5MYW+Si3KDmd06TrTUWnlBbvo++E6dDG4FAY1MNMEUcHLmF5yOkHZUIF+8
 YelQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844236; x=1797449036;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1xFbNdR3Ez2jqpuQEaKT8Ygyu7VhdgTqEsyNgr+gRc8=;
 b=W3EesbZFBsGilCNvuiI9ijXjT11cQwmR68LoIuImedsCpIS841LlAKygBtC/SlwA6Q
 3Jnq2PNGFrctqTQT+RF7F+db/X68VQlWmDLJNqo9nRKtdusQo2DBp5ozwXRFLcTS9+g4
 QQ7dJ0Pg1B6KPItfiEnvciJpt/1q3eDmp/hkIDnfZkfCFvPKqpjTByNRxsQgQoOlkyJ5
 kL+D/5g99LdOlgYniWZIQdoSIKvz/Brx/o1L0gYrhjKLw2pCYEk344l7ZndsvasEs809
 wZ8bgOamVA2JWWxuXEc/bbiiLEzt9T7XGSxBPZ9of4LApJuOBsk75Lfx4n3FAqJPreqc
 tjyg==
X-Gm-Message-State: AB4q+uFrbr4n1olBB79Ub75HTGLXDyxPBA/dqsNYDh8agCOPd+vu/S5r
 Yj4ZZm3nDmKvRBcxvd5qhYvuH/PoAT95WwV9Z5zWOQvjax/StILnaavm9KOzGP1sCi0gKFAsDK7
 oyLcYddeJcs2iZwok/NJL2g+QJWzXWQg=
X-Gm-Gg: AZFdTZc7CuLtDXe1mEv+IRncg2bX5jGicDSMTTHq97peseJc4FZ8FhSIMPUH1g2OR18
 uZ4kRtqFoSPFj2SmqldheGx+4CE0Wnrli75OjaH8CuTfJ0DVfSN4LqkV2vVn/2suIdPSmk4RWxL
 HB5+MohsKQhi3dF06JloJWrSCt3n6wZFkjbqQK2bLppdcMmq+kSqW/6vFfN3qeOfKuF+6N9M0Lo
 ypICHT4Ng/zuBuQjog3w5OgwsBDtOLjeza+lwEuvkqQWtd23H1YV3nRPQT+2kv7ckZ6c/vG25KA
 22IHwTGI+u+at7D5HO0STIie5Urhshkmt7qzG4csd5qG4UlnSb5u7v+3j/D8IAtwv35118btF14
 6v8Bg4prFV6DpgHBM/mNYyA+qliWGmVUaBAygkw==
X-Received: by 2002:a17:907:2d2c:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c55966f0c34mr265227266b.45.1796844236246; Wed, 09 Dec 2026
 11:23:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
 <20261205-spl_ufs-v5-6-307188d68995@oss.qualcomm.com>
 <4c3692b0-e21f-4463-be99-9e1c7025671f@baylibre.com>
In-Reply-To: <4c3692b0-e21f-4463-be99-9e1c7025671f@baylibre.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Wed, 9 Dec 2026 20:23:44 +0100
X-Gm-Features: Aa3M54rszaZ6teQa6YRtOxq7zxgX0euNgS_O13FnNm6wtGZ_UJZO9maq2HVacyM
Message-ID: <CAC928Ha+uxwkKPQQamkvP=ewE3Omz+_RNehbLb=4bTNgnGsp6Q@mail.gmail.com>
Subject: Re: [PATCH v5 6/6] spl: ufs: add partition-based U-Boot loading
 support
To: David Lechner <dlechner@baylibre.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, 
 Johan Jonker <jbx6244@gmail.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexey Charkov <alchark@flipper.net>,
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Martin Herren <sputnik@on-the-web.ch>, Julien Masson <jmasson@baylibre.com>, 
 =?UTF-8?B?SsO2cmcgU29tbWVy?= <joerg@jo-so.de>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 09 Dec 2026 20:39:35 +0000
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

Hi,

Il giorno lun 7 dic 2026 alle ore 23:13 David Lechner ha scritto:
> On 12/5/26 5:30 AM, Balaji Selvanathan wrote:
> > Refactor spl_ufs.c to load U-Boot either from a raw sector offset or
> > from a named or numbered partition, depending on the
> > SPL_UFS_RAW_U_BOOT_USE_SECTOR/SPL_UFS_RAW_U_BOOT_USE_PARTITION choice.
> >
>
> ...
>
> > +/* Find and load from partition */
> > +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION
> > +static int ufs_load_image_raw_partition(struct spl_image_info *spl_ima=
ge,
> > +                                     struct spl_boot_device *bootdev,
> > +                                     struct blk_desc *bd)
> > +{
> > +     struct disk_partition part_info;
> > +     int ret =3D -ENOENT;
> > +
> > +     /* Try partition name first if configured */
> > +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME
>
> Kconfig always defines string options, so this is always defined (dead co=
de).
> Most compilers should fold strlen() into a constant here anyway, so we sh=
ould
> be able to just drop the line above.
>
> > +     if (strlen(CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME) > 0) {
> > +             debug("spl: ufs: trying partition name '%s'\n",
> > +                   CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME);
> > +             ret =3D part_get_info_by_name(bd,
> > +                                         CONFIG_SPL_UFS_RAW_U_BOOT_PAR=
TITION_NAME,
> > +                                         &part_info);
> > +             if (ret >=3D 0)
> > +                     debug("spl: ufs: found partition '%s' at 0x%lx\n"=
,
> > +                           CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
> > +                           (ulong)part_info.start);
> > +             else
> > +                     debug("spl: ufs: partition name not found: %d\n",=
 ret);
> > +     }
> > +#endif
> > +
> > +     /* Fall back to partition number if name lookup failed */
>
> Why? It doesn't seem safe to assume the default
>
> CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM=3D1
>
> is the correct partition.
>
> Would it be better to just fail if the name is not found? On other simila=
r
> code I've looked at recently, it seems like only either name or number is
> allowed, not both.

I wouldn=E2=80=99t do it in either case. What is the use case?

For MMCSD, the sector, the partition number and the partition type are
alternatives in a Kconfig choice. Moreover, it would be useful to have a
common semantic and options organization (and naming) among supports
(UFS, MMCSD, etc.), if possible.

Regards,
Massimo

>
> > +     if (ret < 0) {
> > +             debug("spl: ufs: trying partition number %d\n",
> > +                   CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM);
> > +             ret =3D part_get_info(bd, CONFIG_SPL_UFS_RAW_U_BOOT_PARTI=
TION_NUM,
> > +                                 &part_info);
> > +             if (ret >=3D 0)
> > +                     debug("spl: ufs: found partition %d at 0x%lx\n",
> > +                           CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
> > +                           (ulong)part_info.start);
> > +             else
> > +                     debug("spl: ufs: partition number not found: %d\n=
", ret);
> > +     }
> > +
> > +     if (ret >=3D 0)
> > +             return ufs_load_image_raw_sector(spl_image, bootdev, bd,
> > +                                              part_info.start);
> > +
> > +     puts("spl: ufs: partition error\n");
> > +     return ret;
> > +}
> > +#endif /* CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION */
> > +
