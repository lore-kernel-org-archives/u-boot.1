Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D04606A335
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UhWpOS7I;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=W8eibXzz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7007B80E79;
	Sun,  6 Dec 2026 12:53:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zJ4qp3w1V-yD; Sun,  6 Dec 2026 12:53:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D82380E52
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561597;
	b=hFk1DqNc/CscJ7pIIFY+ih7Ul3jfeyMgIt5Rsy4VG6IIBiHvQFyTI78XhurSH8FD8hFI
	 3qG5jGRGM3lIhuruC65kunzHpGU1d7TllWZuU8mDxEgCXaA9OY8XREpWNPhnNKMrx89Pq
	 I+IcLGaCY/qw07XTOfvBzPdCos9D99ZKLYz+4tbwBI5Uv/LrzfleU+oeM0ec9j3LF2RRa
	 ioSXZpzMNEfgi4n9dg9WVAIzqBJxfyBzqrW+iON8dcH0MvnEkLvIZrGZetgrWbPvIY5fR
	 HO0D8XkFwyCo/wAMQKzKJ/AbCBJnOGSLLMGlxFMR0eDV0zpu02Lx4dbmF85cXxZZF5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561597;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sstSObCmoK/bPJ/1prhOs2wIryaahVN1lOWojxh7G70=;
	b=CTkqltPDdmdl9excJqasOnXMkj7eBBy2wanEmwo5phLBHJ6p1h1EEc2Xp0wPqbVmPEEB
	 KyN7idb064ov5myYv7ensUgqpLwqMD6jQpzXgSd5VxjC3HxMlRSSZkIQmdJkX+nw8mdVa
	 137SwWWUzpKHmOGH85lfs048McyQnxecUPVoQWWgAe82zpveXS3QfTeYQTAPBjdRixt9g
	 UWn1faqtJ1ACujsHeQMuZXtr3SU5viQeUkJYPTP/7Ud0go4kn9YeawcRXPxtw/OIrA2Xl
	 +yOjh+oDkxltv/fq/wC4huOK49lS2oysGSce0PoK1g72qUtCq8F9GkNywC9WtwfoHWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561597;
	bh=sstSObCmoK/bPJ/1prhOs2wIryaahVN1lOWojxh7G70=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UhWpOS7IQ3yTTZAH1SCu2+gl+BKqrY0EywUf4tNGG4OR0uHKqFuRxl6hmcjdjxSgx
	 k+a6KVeN3Lfom9SzGuzXDdZhCfc3QayXA9LFvpO0AEaifc0S8VqCasHz4t0iZguqnK
	 jenNMlVSXeM706y/hCwHa2avjK9m9/ZyfD0aWwF62EGq1oqr3iXxZgKokWjX5Fkmux
	 mCosu1wiRgN+VOM6M98oc1iURvYTF3SPtZebROZi2YysOwjMmGG2xN8+cfS/hcaJua
	 AhoZzviVUCxOWeNm7wI0hJXuCg+dHAATUd40TbndohWTNurY54gGVviTYsg4U97PZQ
	 uf8OtMRL32dpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D82380E52;
	Sun,  6 Dec 2026 12:53:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F3B57325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:53:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D96B94061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:53:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MgTyFmNlPvkv for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:53:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E992405EF
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=W8eibXzz
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com
 [IPv6:2607:f8b0:4864:20::132f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8E992405EF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:53:13 +0000 (UTC)
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38699cf08dfso3613641eec.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796561593; x=1797166393;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sstSObCmoK/bPJ/1prhOs2wIryaahVN1lOWojxh7G70=;
 b=W8eibXzz922eiLGGcdlzW67rCNUAhR05SyEhaWbVplXkblctDROnXv8net4qP6PlOv
 +oBKhigELlGw/Gw5ha67kRGN8YpJBlXow33EVfTePiIEejzzSlj+v9zMQvi/K7gST2Kd
 WzPcXopKCsTLOD8x37LtHLEmzS5FUPhjXgJJY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561593; x=1797166393;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sstSObCmoK/bPJ/1prhOs2wIryaahVN1lOWojxh7G70=;
 b=JiGzSZSTqHYtF3UBZHebG8EScLBlCN21lRnZ+4L6YVo70sR+Udx8JapYlqgBXExCkr
 plxsTgU90VZJMJvux9OMbtLw46VrQ2HjHzkHG/8fSXsd0/hcT2U9ZJfiirC7wH5aal8g
 7WUxrtO9RDvFJTe6UymePu4f6tBAQDYmTVukUGc8rIPhrVINmaNnt0n4F7xXGVQ0oCnC
 cNPQsqNqRv2F67ICyTTjmj6dOs7knmEdZJkUbkAYIGR9Q9I4CdxXwpPTUWh6n/zTxep1
 Ir56y3KlLuHJw2L/niLXQA1FdbT908j9IdAKpjSjAUyD0dLDqm+s/94JxFahsHimN5zP
 Of2w==
X-Gm-Message-State: AB4q+uEw+WN9YeBkIw7TJKTdunKcOjpLB5qFfKYaIDzCkGIADJqU3ku8
 Fp828OU+zsNpEdzQKsl4Te0vNvvmXYIGPcU7BLrdAfhQ7Rs3TTdFJ+OdEpksJw8pZQbJ5Rs1zq6
 c63MT3UQJ/MDw9rAr686S3Pep6nn3VVN3uuUouCItLQ==
X-Gm-Gg: AZFdTZeukpA0pESawGiJeGsIgnfnqY5EMk0AMpB52URh40Gc8gRog53gG/gT4JRywvC
 8iR0F9R2+BzhfPcxG7WCVRvK3wOfBPbz7RV1Y4zx8/zSA6kmnS7weowcPISSY8ktZspOBjPjBwF
 ti4WgzbUJhMaCTn0KvbR0v3/wcyUFCZVofgiHZM2Kp6qSXhGqrwxyqpiQFf/Cl4iJygONVBAGiX
 IepoR3rUEsJKcm1keHn9KY61FOtQggH++JMZSOvjx98G1h36EKYadu8WTXfDG5865Xd/VMNFVlF
 WBGi9LNRAthcVCLcmtnav10xlLGwr97JHidQDj2iVdxCqPCNp5iBie2eF3NoRHvjrbb9GqJ+rjI
 Jd1y2AhDbtCiZK5YoKvQ7TMJrezjUyDCP7fSDKg9LlaHiEqkdV58iOZ04ZRI2nNZohw==
X-Received: by 2002:a05:693c:65d1:b0:376:13e5:e8fe with SMTP id
 5a478bee46e88-38751fe5019mr7035435eec.3.1796561592901; Sun, 06 Dec 2026
 04:53:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
 <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-1-0b50b0d379ec@gmail.com>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-1-0b50b0d379ec@gmail.com>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Sun, 6 Dec 2026 13:53:01 +0100
X-Gm-Features: Aa3M54qSYTvpNbbKWAReD1-T_QpiGFlA1dsHEAUIQVJs0K_qKZGhYBPn7uxLERE
Message-ID: <CAOf5uwkNZyBtVOkdvgWssaM3EeP7M9v=R17HGF4FbFA+njOVxA@mail.gmail.com>
Subject: Re: [PATCH 01/29] mtd: rawnand: sunxi: group the controller timing
 tables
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
> Move the existing tWB and tRHW lookup tables into the controller
> capability data. Both compatibles select the same tables for now, so
> the clock and register values stay unchanged.
>
> Link: https://git.kernel.org/linus/9f2e033754c6c023150f184b4e72bbcc5d6eea=
13
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  drivers/mtd/nand/raw/sunxi_nand.c | 23 ++++++++++++++++++-----
>  drivers/mtd/nand/raw/sunxi_nand.h |  2 ++
>  2 files changed, 20 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sun=
xi_nand.c
> index 49748fddf80..1705441e570 100644
> --- a/drivers/mtd/nand/raw/sunxi_nand.c
> +++ b/drivers/mtd/nand/raw/sunxi_nand.c
> @@ -1249,8 +1249,18 @@ static int sunxi_nfc_hw_syndrome_ecc_write_page(st=
ruct mtd_info *mtd,
>         return 0;
>  }
>
> -static const s32 tWB_lut[] =3D {6, 12, 16, 20};
> -static const s32 tRHW_lut[] =3D {4, 8, 12, 20};
> +#define SUNXI_NFC_TIMING_STEPS 4
> +
> +/* Internal NDFC clock cycles for timing field values 0 to 3. */
> +struct sunxi_nfc_timings {
> +       s32 tWB[SUNXI_NFC_TIMING_STEPS];
> +       s32 tRHW[SUNXI_NFC_TIMING_STEPS];
> +};
> +
> +static const struct sunxi_nfc_timings sun4i_a10_nfc_timings =3D {
> +       .tWB =3D { 6, 12, 16, 20 },
> +       .tRHW =3D { 4, 8, 12, 20 },
> +};
>
>  static int _sunxi_nand_lookup_timing(const s32 *lut, int lut_size, u32 d=
uration,
>                 u32 clk_period)
> @@ -1274,6 +1284,7 @@ static int sunxi_nand_chip_set_timings(struct sunxi=
_nfc *nfc,
>                                        struct sunxi_nand_chip *chip,
>                                        const struct nand_sdr_timings *tim=
ings)
>  {
> +       const struct sunxi_nfc_timings *nfc_timings =3D nfc->caps->timing=
s;
>         u32 min_clk_period =3D 0;
>         s32 tWB, tADL, tWHR, tRHW, tCAD;
>
> @@ -1338,8 +1349,8 @@ static int sunxi_nand_chip_set_timings(struct sunxi=
_nfc *nfc,
>                 min_clk_period =3D DIV_ROUND_UP(timings->tWC_min, 2);
>
>         /* T16 - T19 + tCAD */
> -       tWB  =3D sunxi_nand_lookup_timing(tWB_lut, timings->tWB_max,
> -                                       min_clk_period);
> +       tWB =3D sunxi_nand_lookup_timing(nfc_timings->tWB, timings->tWB_m=
ax,
> +                                      min_clk_period);
>         if (tWB < 0) {
>                 dev_err(nfc->dev, "unsupported tWB\n");
>                 return tWB;
> @@ -1357,7 +1368,7 @@ static int sunxi_nand_chip_set_timings(struct sunxi=
_nfc *nfc,
>                 return -EINVAL;
>         }
>
> -       tRHW =3D sunxi_nand_lookup_timing(tRHW_lut, timings->tRHW_min,
> +       tRHW =3D sunxi_nand_lookup_timing(nfc_timings->tRHW, timings->tRH=
W_min,
>                                         min_clk_period);
>         if (tRHW < 0) {
>                 dev_err(nfc->dev, "unsupported tRHW\n");
> @@ -1944,6 +1955,7 @@ static const u8 sunxi_user_data_len_h6[] =3D {
>  };
>
>  static const struct sunxi_nfc_caps sunxi_nfc_a10_caps =3D {
> +       .timings =3D &sun4i_a10_nfc_timings,
>         .has_ecc_block_512 =3D true,
>         .nstrengths =3D ARRAY_SIZE(sunxi_ecc_strengths_a10),
>         .ecc_strengths =3D sunxi_ecc_strengths_a10,
> @@ -1959,6 +1971,7 @@ static const struct sunxi_nfc_caps sunxi_nfc_a10_ca=
ps =3D {
>  };
>
>  static const struct sunxi_nfc_caps sunxi_nfc_h616_caps =3D {
> +       .timings =3D &sun4i_a10_nfc_timings,
>         .nstrengths =3D ARRAY_SIZE(sunxi_ecc_strengths_h6),
>         .ecc_strengths =3D sunxi_ecc_strengths_h6,
>         .reg_ecc_err_cnt =3D NFC_REG_H6_ECC_ERR_CNT,
> diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sun=
xi_nand.h
> index 1b2c514852d..ad696e8cf1c 100644
> --- a/drivers/mtd/nand/raw/sunxi_nand.h
> +++ b/drivers/mtd/nand/raw/sunxi_nand.h
> @@ -185,6 +185,7 @@
>   * NAND Controller capabilities structure: stores NAND controller capabi=
lities
>   * for distinction between compatible strings.
>   *
> + * @timings:           Controller-specific timing characteristics
>   * @has_ecc_block_512: If the ECC can handle 512B or only 1024B chuncks
>   * @nstrengths:                Number of element of ECC strengths array
>   * @ecc_strengths:     available ECC strengths array
> @@ -207,6 +208,7 @@
>   *                     number of user data registers
>   */
>  struct sunxi_nfc_caps {
> +       const struct sunxi_nfc_timings *timings;
>         bool has_ecc_block_512;
>         unsigned int nstrengths;
>         const u8 *ecc_strengths;
>
> --
> 2.53.0
>

Reviewed-By: Michael Trimarchi <michael@amarulasolutions.com>
