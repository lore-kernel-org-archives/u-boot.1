Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080EB606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=x06Bg5Np;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RASbIOFc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC21540B5C;
	Fri, 11 Dec 2026 13:47:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IwmlWckAdXcO; Fri, 11 Dec 2026 13:47:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0BABA40B6C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996861;
	b=GdnXRoi5rg1Lbv8HqnywttF0yR3+jUFGGtEqN1jqC5JzYmpcL4NUQ5G/dOy0zN3Iy8Ng
	 EyrLn2GckICD+EA1qAWl9Zi5fWSAVsXYEc0xAKc8lMU16wYmT6+knTezZu5n0LqmGo8HA
	 RTnEXNnXk8B+ROntpomoF0Vim8Wbe7etDq02ObBLr7jaHDIyhEeHPLiEfuZuUnnvi9sj7
	 jvBumBWuF+gk/VoxTJ5PyroHZbwiP3OM0nrJTYR4TwwaiPBS+zRNYScL6j8xokbceJH5z
	 UYUzgriz/lMOjsCO+0XVQfwgxbwXYwt44429eVDo6Ano8mExTkRho7iFm9/S4GalbZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996861;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cLa8WfWsbwIjR5vMQ6lRnyv+fRN+fdf9Wza1If8qyQQ=;
	b=fav+Sek2dWZ9WBEo+auDssGaaTmsA/nS+h7unzTrYs5jAWomO3JqIzYy4cn3R8MwqdZt
	 kAOQqk0cfJAafBPARwXxiasMFdVjvmDBiM+bLjSg7kw3mT2PdvFhDZ0YsNuWbsa3rd3yc
	 I1ePqr/7ARNL5zVBXNbMzMPu2YxAApZBfZje+vm6DFZGKfWmoPLhnghaFgc1trrd7Zd1y
	 6pm1D2h85fobNNP9A7EIoKmqZMD5+MMfWC+TSznChS1fAasPEkRZo4mzAcvqIHvmBvkPp
	 L/127rRQs7V0KhQTSkxOay2IsqRx6KGnvshosfMtG5HCYZ0OogbJ2TUKNlGs54G4zYw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RASbIOFc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996861;
	bh=cLa8WfWsbwIjR5vMQ6lRnyv+fRN+fdf9Wza1If8qyQQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x06Bg5NpN7Gpw8bJnMG1bOQEh1pNjfDRExKF2mIFeBaAZXLi+28yTGasEDQIuiVg4
	 7kXdP1hnpGYQdnufNADGeW9g7Y1eJwC5wQeP4euAiM75nB9ISERCJKPATh3ZnUv0us
	 rLrxyNYIX7WyAMf4gbO6t6ysvii8sbYwkJkgOz0FUIqoisefAZUxtho5ud5sKCW8Cu
	 raUnS5iIie3+OQ556uHvdMFvwttIwTXO+h/ZVs2UWHWPNdZhfkB8oJWGULbKfT5K4R
	 YfJLcJKsXJp86yo3DxKGBhjXNRjRAcAjP7THLKObnaHFuHUfW3DdpDI6tiEvpHEOCC
	 QGOBjhldw7osA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0BABA40B6C;
	Fri, 11 Dec 2026 13:47:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 20055325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:47:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 01FC540B6C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:47:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kO79ELXvIxjp for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:47:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 556F840B5C
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=RASbIOFc
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 556F840B5C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:47:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 37ED160087
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:47:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E237F1F0092B
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796996856;
 bh=cLa8WfWsbwIjR5vMQ6lRnyv+fRN+fdf9Wza1If8qyQQ=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=RASbIOFc6EfJtYLmULlSi9QjNo3ALe0sOYLzdwfPr2OmRoKmhk7bCcBPNJGHL46Jk
 db6By5OoFWuSX+Gckr+TGKd/kFJprtUXOITXfDD1iuJqYQgj+kKnNsnx1jFs/9EgAq
 Nf986ljoV1c6bCTXt/AczN9gUyh1fD0vOv4QWaokhsija0RD6e+SSd3qPjchzWEgF/
 PzChLtD/C8cWbc1WrxVF7v8rpv5xqQAuxkvbrlZ3tzroJIToYCExqauHJuczV0lL5e
 c9tP64sYx2VByLrM0023XbVuSvXlO4g6sN9BA6GVMjwvEpeYtDseh2SZciwFDEK5Cq
 SXcxDUPP8bL+w==
Received: by mail-lf1-f49.google.com with SMTP id
 2adb3069b0e04-5be4b61fd3dso895250e87.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:47:36 -0800 (PST)
X-Gm-Message-State: AB4q+uHOcDY3YHLLfgzsdl58Gs6AoMSaBuvzhOeuxU8hoVIQLKmHJ3Vp
 NwqkfxT5wwmdKWPACKsNDDKvBlqwvS300NwtEJmglWoYDlzpjNoWYkD7uk7c2JWihk4TWFLSirl
 HuerklbCkteWLiiE4bfyHJzD9zFFvVZw=
X-Received: by 2002:ac2:5b08:0:b0:5c5:1094:9149 with SMTP id
 2adb3069b0e04-5c510949310mr56078e87.9.1796996855754; Fri, 11 Dec 2026
 05:47:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <20261210-upstream_pinctrl_gpio_fixes-v1-2-6994e8ba4faa@foss.st.com>
In-Reply-To: <20261210-upstream_pinctrl_gpio_fixes-v1-2-6994e8ba4faa@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:47:21 +0100
X-Gmail-Original-Message-ID: <CAD++jLm3+SXuAvvw4ChpFcHO1FEw6vFxwqdF+e5=LnKDZerU_w@mail.gmail.com>
X-Gm-Features: Aa3M54qh_kTYSkHZzapJqRemfBYmEJ1kBdaaAv-iAIfdC60HPkl_H2VsbZRdLgI
Message-ID: <CAD++jLm3+SXuAvvw4ChpFcHO1FEw6vFxwqdF+e5=LnKDZerU_w@mail.gmail.com>
Subject: Re: [PATCH 2/3] pinctrl: stm32: Isolate IO sync code
To: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: u-boot@lists.u-boot-project.org, uboot-stm32@st-md-mailman.stormreply.com, 
 Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>,
 Antonio Borneo <antonio.borneo@foss.st.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Fabien Dessenne <fabien.dessenne@foss.st.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Patrice,

thanks for your patch!

On Thu, Dec 10, 2026 at 10:50=E2=80=AFAM Patrice Chotard
<patrice.chotard@foss.st.com> wrote:

> Isolate IO sync code using STM32MP2XX flags as this feature is
> only available on STM32MP2 SoCs family.
> It allows to keep STM32F769 SPL code under the 0x9000 bytes limit.
>
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
(...)

> +       if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X=
) ||
> +           IS_ENABLED(CONFIG_STM32MP25X)) {
(...)
> +       if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X=
) ||
> +           IS_ENABLED(CONFIG_STM32MP25X)) {
(...)
> +       if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X=
) ||
> +           IS_ENABLED(CONFIG_STM32MP25X)) {
(...)
> +       if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X=
) ||
> +           IS_ENABLED(CONFIG_STM32MP25X)) {

Four copies of this! Implement a function like this:

static bool is_stm32mp2_family() and use that in all spots.

> +               if (gpio_ctl->retime || gpio_ctl->clk_type || gpio_ctl->c=
lk_edge ||
> +                   gpio_ctl->delay_path || gpio_ctl->delay)

This also looks like it could be a helper.

Look over readability improvements like this please.

Yours,
Linus Walleij
