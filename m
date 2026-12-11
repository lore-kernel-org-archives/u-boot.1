Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D6F606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 14:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZwwoWrts;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EE/jnxHj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29AF440B1B;
	Fri, 11 Dec 2026 14:24:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sThMjwGb0bZP; Fri, 11 Dec 2026 14:24:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 829D740AE1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796999067;
	b=IhQaWxY+bxdc+fjTqOvsco5w9IdPnO66hBxS9etw3UbU1PXjc1rFarsOgZDdN6DeHmiO
	 aHFd14QAmJh2jUpsF1yNNoV6WYiOG76PqQ6ydo4rC4C5z5XbmuWmZf8qLrc1RnMF+LXbw
	 wyiKvK/d5QBbNM1x3yBo89FsGeX5k+hwELN7n89WkvJFd6XmlELQzmXtHE2kdqaFHZSOQ
	 OCQ3p4Aec14aR5aBL/appWlPM0rMn8Fq2YWW40fg4Dp87+dGmV9vczcvLS2W2UnMt66JJ
	 nQ0m0W8aGyXnz7LTX+JJNNXxDz5eSDeD+LBMPUpzK9wr5IdtZ1v11XdHT+pAKTcojZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796999067;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Rd9YUTJnA7zrgo1bJhbBqxLUBpbPf7roaB+hXAFXiG8=;
	b=ke+1CSmn/NgyRU4eiRf0gN8Bu3J3bhlzGYPSZMl8jtBwF6sVlLcbpGnjnPRh4yXiSH6C
	 b82+Rg600iYS0IX5FZxTaYmstmMvf3yAx85ayJtA81WGogsAxt5Dp9eZvb75fSaBjOz2g
	 LzGx6mhaawE9xbFdAGhQ1xdZ9obv7btYLaQ41jz7sbfiRotdWUvsDb7x+9C53wWzXmJ1d
	 KWGiuFOEuCYA3IwOCNRsC5jGM7LJkYbfklw0wsKu4A2d0BIO5r4d62Ud4JdQeS/uegxsq
	 0wH8o4kRkaIH9xo6lx4hGbBezEM9bNojT4kp4an/bWwAc/VJlkKZK1YlRFhyyxBvoCw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796999067;
	bh=Rd9YUTJnA7zrgo1bJhbBqxLUBpbPf7roaB+hXAFXiG8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZwwoWrtsmvNk/lCUk/8L8kMAqEG7njQrgiNCbnu4ZjHoOfGmMa7K3VRN4pdG3DRpu
	 iT+6L9hzfvx1yBwrWC7ABefaQ9sduxjq+cR3uO/MESN8JCaebVY5F/68T9SgEgUiCQ
	 FsYBWswpNkoNvzF/fQ9xnL3S6HwwBw6Clwjl2OLgWXlUdxVoY6q+R63VTqGb9lVZmK
	 ink0Kl8rktMK0u0p8OxoUe48NkzqdWaW4yh0UF2j3USwhsI4QzVUUwr7FzSaPNydyE
	 0mITeke7DPqSz0ZxqlhdkVnSpBVknMBNfKP+AGEVeGniCqkbAVCvjXN/1yoo6aR1JJ
	 jl3uyJkxtr4Ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 829D740AE1;
	Fri, 11 Dec 2026 14:24:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F26D2364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:24:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D80A5406BA
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:24:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8MTwycUKoh6W for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 14:24:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F16D406B1
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=linusw@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=EE/jnxHj
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F16D406B1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:24:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BC0BC629B4
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:24:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E7991F0156A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796999063;
 bh=Rd9YUTJnA7zrgo1bJhbBqxLUBpbPf7roaB+hXAFXiG8=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=EE/jnxHjTZGilBnVBB5lZpggyut5vlGtd8OWerct17V2Hr9ioPkR4xjR7HFNMbTPQ
 /f0kEOsL29/q+yGmcBrPrdb8+nqZx5W6g2MyUzw7o4m/bq4WKtZq4DDoCRj2MPHUZv
 TLzst6netvmZeciotMsdTmCQFcGESYCmOxMx8IeVAv6flM0Uk9DkjVr4dWb2Qfdcgo
 6F0Q7fCQ2j8hQsX0ywU/z7Wcd2wwX6eDy/jorj4gpc38JIcM/9n706esDRcr4DBjyy
 lwY1SZ7QRyR0YLcTdYXNevFxRRTAQnybssi+JngQ2VlBtjKqvcxv9Q2YnmUfySUy0D
 OXW5WEEaXC/iw==
Received: by mail-lj1-f180.google.com with SMTP id
 38308e7fff4ca-3b03b687cbcso8666091fa.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:24:23 -0800 (PST)
X-Gm-Message-State: AB4q+uEhvJIVRbYYY1nBeXbXtthQomX0kOTcFBDIQ2Kz341pHY5KR2OB
 I3YIiHS/k25hFp5uXfb6PfsaLQhIkwBaP1xiTou+WkDdPSyM5eUAmT7g4vc7Y5aqyLnumFGudSd
 tSNhQl3qd5Ajwu8CuCk/lKaarMljb+b0=
X-Received: by 2002:a05:6512:158b:b0:5c1:581e:6f81 with SMTP id
 2adb3069b0e04-5c50556306fmr565644e87.67.1796999062193; Fri, 11 Dec 2026
 06:24:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <5351e12e-dae1-4a40-86e8-0031adacd04c@foss.st.com>
 <CAD++jLkt1SnZrmfzKWetcSqGL+zAQ0QXGxoXLxMFcr=yNb4G-g@mail.gmail.com>
 <3ecf7791-5327-454f-a2bc-87f3f0a6c4de@foss.st.com>
In-Reply-To: <3ecf7791-5327-454f-a2bc-87f3f0a6c4de@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:24:10 +0100
X-Gmail-Original-Message-ID: <CAD++jLk_WUxB7MCfiKE2kG4z7uevUgSC_8qDBwpZ5YYSTYfEew@mail.gmail.com>
X-Gm-Features: Aa3M54rMKqPqa-JU8qyQ-Cz97dXqhImRH0X1veHx3foi9pIkx3nF0kS6w-ok9Ls
Message-ID: <CAD++jLk_WUxB7MCfiKE2kG4z7uevUgSC_8qDBwpZ5YYSTYfEew@mail.gmail.com>
Subject: Re: [PATCH 0/3] STM32: PINCTRL and GPIO fixes
To: Patrice CHOTARD <patrice.chotard@foss.st.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Patrice CHOTARD
<patrice.chotard@foss.st.com> wrote:

> > They are big so unlikely to be added as fixes unless it is a very
> > serious regression.
>
> They are not fixes for v2027.01, they are expected to be merged in the
> STM32_U-boot_custodian/next branch for v2027.04.

Sorry my fault, just mixing up U-Boot and Linux mails in the same inbox.

Go ahead with this.

I think the best is to not even CC me on U-Boot pin control stuff because
I've got very little to do with it!

Yours,
Linus Walleij
