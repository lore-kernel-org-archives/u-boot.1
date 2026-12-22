Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2486C606A33C
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 00:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jBeYKjHB;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Rv+Tdt7h
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B0FD404EC;
	Tue, 22 Dec 2026 00:28:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dcjaH-2Mbi3I; Tue, 22 Dec 2026 00:28:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0C329403B1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797899292;
	b=gvJIhRDiJYeVasdtB+OhSRyOB/wNVSlBwUSwmLLBk18sVpXJUQfw846lBUiM54tY5nsN
	 /Uv9xDKWvRHCstq0iu2UQLqOPjU+YrSbVJFRgydOY/NZLpoJhdMC7RP6l2DV91EVLOAJ5
	 tqDNOVf5nJCAX+uML8MJLDDmzxp8GghrvGa4U+2GY6f8AzeAsc/lXvi1R2xOhPp9aSZVK
	 QkZzgj9vVA/TMm1PqmAv+tyVrxNCypUCp5+NkyDv3B7QSR2N6fvY5nk7E4tvV+z5AWpdn
	 MTyJRIZHgZGjTFzIezyG0KBExny+rH7cOUO0luXNYcJCumjefzwX6rtIIHwEo8dDefQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899292;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1yAF/4BBfd6XlVDv3mw+p5WGM4Jq/1yqZLvbdIHpeGI=;
	b=NN546PDv2r9Rq/OIGEsO/6crefToRo9AwcX1qmY9BQ94+5UVJenDLvJF16/9D2qJPmcL
	 po2vy8XRo8N0JF9I7ykIzxUoWmEOIoSy0Pw/dKiM45eEO+CWui4G7AYwIH5/UQNpyIBJD
	 qV8pyMCB3VhkWk+6z1nCbJ64ALQDnZCu39zp7ppnLv9cRfEiJDsjtvR419IoIMYSJ574b
	 8rcQKxN5HqDLIVlounmzZSyygvcnb1uo1BIG4TP4dcVkRnOnsKDBMMpvx7+Hyab/FNDqo
	 aYbMIMGkOGHyVOPi/gQAi9PfqC/E2OGUTiPfFHYk2gC4K0TgRXndI9EW0PGmmKhGD+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797899292;
	bh=1yAF/4BBfd6XlVDv3mw+p5WGM4Jq/1yqZLvbdIHpeGI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jBeYKjHBOvSLyV1ZL3VACJCgsD28to97Xy/bu0tLo3KzjtZb/TiB0qT8gjWsgoTBJ
	 nIyreyZahTgfhqbEos11HBS4JU7azwr5wdQVmsVhFiiVmYzV+pTLG0uMMSiaqP5M1S
	 JXnnIsAr4r0DrJR6Ods7DK0r/oZOAuyj/fnc0A3UhIt6IWUMOZ1+snsWFQPC+NAG7X
	 zovkgKc0fpptjPPMAWDQ+k09pHpgs5UASnqyCZ5ifYJ58l1KTnr/A1kmf55S0kdrMD
	 G0xzWsFgrRyH9dexfmffLJownmTxClWK+gsQ5wY3k/Y5PJgOqqiZakLgfWa2c3ahBH
	 WRi/hnmHClQ3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C329403B1;
	Tue, 22 Dec 2026 00:28:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EB89D3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:28:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 71D7D605D8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:28:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eb5SzRy9bedV for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 00:28:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 31575605CB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112a; helo=mail-yw1-x112a.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=Rv+Tdt7h
Received: from mail-yw1-x112a.google.com (mail-yw1-x112a.google.com
 [IPv6:2607:f8b0:4864:20::112a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 31575605CB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:28:08 +0000 (UTC)
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4e04eda5aso2184957b3.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 16:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797899287; x=1798504087;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1yAF/4BBfd6XlVDv3mw+p5WGM4Jq/1yqZLvbdIHpeGI=;
 b=Rv+Tdt7hVUBzgNSuDsxx9B8L/qGMBFETlTlr8Lt9c/fcuQ83wUSa6Nc5QHiUpWBsQr
 fT1Oa91508W3wlvOPPCGjEuihQCQBnR3lz1mHeIhBm2h+rD7zWOH04+Vh65ODsV/X6RE
 3lNwOpS3LVnAhdXY9b038UyjwucuGdwiMJ4c+GaK1Haldj1fNLaBXkozlYJCQ4qLiJXS
 skzXXUb+gOCk6cFzPU5Rlqi/vys+tX0dOByQTmsskeF3cHbfWer38C9XgQjcCuOhrLTr
 YZ00E9EO3pRyLpqJPjPj9JJJ5coJW3r5T/s2EWFpP3+hjId2MjD9TYUsvgFz9JU2Q1pL
 b0gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797899287; x=1798504087;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1yAF/4BBfd6XlVDv3mw+p5WGM4Jq/1yqZLvbdIHpeGI=;
 b=UvOaWUIPlHjcWeRGILnnPY6rOJSaUOtKFuDA7eSH8dGnK11glixzKMiANca1/AZ7Kk
 J7aXyUYOZ8khF9Ps/An3XK3ij5RK2zUcKubekO8CrFBy4UgZhMAUYGH1THA06ykwCK5M
 DuHEdi4dgsKvV6eI2QdfAjzCTYAQfOCWf6XmcCg68OSWQ/OuDpSZu//4wKLXiz3YuO9+
 8zEklUf8f+ujVgZykSrxmURYZOzB3Zx8hp+ExyR4X24v7TXUuo7BjTe1JQFX6DzWExRg
 FWN5fu0Rv7rYP9FiFwBrhLoacY85klx/Am6lyLXSv1r1t5T4wYwqzZ6NoksZcQRvuCbR
 lygw==
X-Forwarded-Encrypted: i=1;
 AL+hErFP7/MPHjerpvbwck7NFpmYC5NkAM+Ml8U8tIo7F0NA1Shs82EYUr7v7sboGcupmAOrw445KIw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE8mnwQXbMaz4wtfgV2z2bSFYm6/wEqU8WkizGY6VnxSAH2QFEP
 r3IcIIAzCW88ZYj5DzEJ6MtipyFd2oxfcWxcmnZh8pSEyGS8H3agsMfyOMtyG23KwGWnXWWvpdT
 hCP4G1DDdWKre+UrzRxrACt4zRgsDf6pfrLLwLq/q7w==
X-Gm-Gg: AZFdTZeVJphn833dOZpRnA5w5NyF3r43oNuH1kzU1lHz9dzep3FfjwL9+a++zBafv3+
 IqG5tomw5/9QiovYlOuzjjb6QzfBuIjOB4Y9coTrKQYyAZNk9QoRqnvJilJsCdO5C6+bRj5D9lD
 StAvov7UCKhEWJo0TmJK8T92aPcclcaYElo1KX+7I0OnX9j35R0DbPER2iIpjIoxXeZxH+iOiMO
 Pz8URO4o3STC//YijlKdAW2VSQVr/sDzNiAzehtnWlUoeMhb+KidYiruiHvYL5uKS+ICpF1GpA3
 o9mBaQ/Qmx88L3qYjJ2P0EW0zEZ3xz1M6ra6Yw4wElE8fW6eTzd7ym0pF3AMNkQo8XG1hRNW96h
 3I4TDuCt83Pf8bepLabtEwBlwMZZEbz3UuzCoE/jyP0lnAmNeHAiQKbFtUruM3gVeCu4wI5mD0h
 y4RUpB0czgz0TRnrKh6FMxhxCQpbBBmbtqnYfZ4jquWvEZU9c=
X-Received: by 2002:a05:690c:e1ce:10b0:8b2:e27b:95db with SMTP id
 00721157ae682-8b91909d243mr727837b3.2.1797899287632; Mon, 21 Dec 2026
 16:28:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
In-Reply-To: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Mon, 21 Dec 2026 18:27:56 -0600
X-Gm-Features: Aa3M54p5FUKwKoKWjAJMCO5r_4yy7MhwIcY3qCua0AkBaqk3zFkK_Z3mB0n5NRc
Message-ID: <CAEev2e-nPjJqnv7txN9Jt5pppcZmPy08tWcFapNMvErHf9A6_w@mail.gmail.com>
Subject: Re: [PATCH v5 0/2] riscv: Add an FDT fixup for M-IMSIC/M-APLIC on AIA
 systems
To: Yao Zi <me@ziyao.cc>, Leo Liang <leo.liang@sifive.com>,
 Yixun Lan <dlan@kernel.org>
Cc: Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Guodong Xu <guodong@riscstar.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, Hiago De Franco <hfranco@baylibre.com>,
 Michal Simek <michal.simek@amd.com>, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yao/Leo/Yixun,

On Wed, Dec 9, 2026 at 10:36=E2=80=AFAM Anirudh Srinivasan
<asrinivasan@oss.tenstorrent.com> wrote:
>
> This series adds an FDT fixup to have S-Mode U-Boot mark the
> M-IMSIC/M-APLIC nodes on AIA systems as reserved before passing the DT
> to the next stage. This fixup is behind a new Kconfig symbol
> (CONFIG_RISCV_AIA_FDT_FIXUP), disabled by default. This symbol is
> enabled for the spacemit k3.
>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Changes in v5:
> - Add a Kconfig symbol RISCV_AIA_FDT_FIXUP that the fixup is behind
> - Enable this symbol for spacemit k3 by default
> - Drop E's Reviewed-by because patch has changed a bit
> - Link to v4: https://patch.msgid.link/20261203-mimsic_maplic_fixup-v4-1-=
41acf30f9b68@oss.tenstorrent.com
>
> Changes in v4:
> - Mark nodes as reserved instead of disabled
> - Added blank lines for readability
> - Check if APLIC/IMSIC nodes are enabled before reserving them
> - Reorder node disabling blocks so that APLIC-only config is disabled at =
the end
> - Checkpath warning about fdtdec_get_is_enabled() can be ignored as we ar=
en't modifying
> the live DT that u-boot is using
> - Link to v3: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v3-1-=
e028e28fb958@oss.tenstorrent.com
>
> Changes in v3:
> - Reword commit title to say M-APLIC/M-IMSIC and drop references to M Mod=
e to avoid any confusion
> - Link to v2: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v2-1-=
e29e04bf1b76@oss.tenstorrent.com
>
> Changes in v2:
> - Rename riscv_aia_mmode_aplic_imsic_fixup to riscv_aia_mimsic_maplic_fix=
up
> - Drop most references to OpenSBI/Linux in commit message and just use M-=
mode/s-mode software
> - Link to v1: https://patch.msgid.link/20261118-mimsic_maplic_fixup-v1-1-=
52dea8f39779@oss.tenstorrent.com
>
> ---
> Anirudh Srinivasan (2):
>       riscv: Mark M-IMSIC and M-APLIC nodes as reserved in DT passed to n=
ext stage in S mode
>       riscv: spacemit: Enable AIA FDT fixups for k3
>
>  arch/riscv/Kconfig         |  9 +++++
>  arch/riscv/cpu/k3/Kconfig  |  1 +
>  arch/riscv/lib/fdt_fixup.c | 95 ++++++++++++++++++++++++++++++++++++++++=
++++++
>  3 files changed, 105 insertions(+)

Since this patch is for the K3, I was wondering if Yixun could take it
via the spacemit tree.

Could Yao or Leo Ack this if they think this okay?

Regards
Anirudh Srinivasan
