Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACB6606A325
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RXt50n8J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwdeVXdu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E10FB405CD;
	Fri, 11 Dec 2026 13:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xnmRxnJxcrBi; Fri, 11 Dec 2026 13:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45AD240645
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796997507;
	b=W1rPG5skZR9opHxiSBun5AUoObWurJxkE3ir7CsifETDldkCTVIY/EUM2Nsor0QxfuEz
	 VfcYgvjmJ/lZfQGzEXEaRuTwoZei5eEMy+e7beKhKdF1KkKPn2PzrX6FxEKZbYwRWtFVQ
	 Ydkaeq6g8oxbAlijqDFZV2EwFTJauya0hdglwtq0G25oUl/v1vuaVmfUaF6615T9/6OcN
	 Q2SPfqLLnP/Xi+XeB71NOyJziSXAyNhm7/QdtHAS2Bec99miIVtGd73DDvpo9cOOpkyQL
	 cm1j1PSDuQpqVAEGEG5NyzQcVkYnC0qIl7ygXbSEm/uHkUu48wRgSs9jCmcfYZ5mgyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796997507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KTi9gmJZZV9g+u0Y6IOfuTSyLi1Z0/W8v6MMOTbY1ds=;
	b=WyQ8nUz9xKhBEPRt31JIrL6T6Kh7Jp+XoT3ZUzmrRkt/lC8j2eg2mnWsTnFUQ2zQi6vh
	 NvWhMzWoYq7ydIhPdjeTwAg7+tWZbHCxPQT4Iaqv07byXDEvIPc9XQOZNHURZCAEu31Hl
	 osdFFpE/40IvKDn9a1koT0Y0G6UZ+0Jn6FP99eMJhdcMDd7K8DXnBo8ViPYZXOUU7u/cq
	 kgnwEidoFe2L3HWF7p4S3cIN0jcHCo0mQJv+A84ypoobhOm9+0obw5FMSpGsXNmcL/ONx
	 nuAI4tiKp4emJWttESrVhcTxcQAtk6lo7vrr8O4VBLane6EiS42OeC9E53hV0Jubj2A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796997507;
	bh=KTi9gmJZZV9g+u0Y6IOfuTSyLi1Z0/W8v6MMOTbY1ds=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RXt50n8JmhAMmfSKtUSyNfbzZo3OllxyVtT6+K9nKIE2+UXJVldfw8OjZM5aPp9E+
	 g08WPDtr3XgMiPxTYSJ95/V7f9tsWXfl9rPuDln7SfL15O4EPoZFz7zEAb2gh8Lah0
	 pt0VNBGCLhqutBa8NeFgdsxWGMJv4ph0VMpXwP1Pq5pa1DsxFDnAO6+uf+ZYMDUnPv
	 tAk8HTbs6QIRpJTgqOMHwoal2HPgBgS6ljsDqMxNgvoFQr5YUKuSschkqZg24NdGmz
	 zE7IWJBqhIfiRDIxSybHTPAYyGCNivLAfr09qqi8Rh7r/JUoTdV4evqIju8SMdPEau
	 Dj3aOx7G84CSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45AD240645;
	Fri, 11 Dec 2026 13:58:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9448E762
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:58:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86570605F3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jLjsUoNporra for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:58:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF0DA605E8
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UwdeVXdu
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DF0DA605E8
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:58:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7874262D04
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:58:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2891F00A06
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796997503;
 bh=KTi9gmJZZV9g+u0Y6IOfuTSyLi1Z0/W8v6MMOTbY1ds=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=UwdeVXduK4PPf3/70yWi/st31A0cLnJX0qIKippK3KPMeWcolCjMAanszA4i2I2h/
 bZTvfBY2gbPu8BvOAS/u5IhZajzHSXzQ5Qejp5Ea0APfp6lUCfXepD4E3vgBKnzdCF
 Hl+tsIrivWb28C3X+H3UzIMEhOO2Asp5kk32qDICqybTcUqcGendwDOegvqxetsErP
 A/6i2eEfvhmEjC1gVQa5CcFWPi1hQTrNlHpc50LGNUAesO4eHCNwJqRStzNCfM6Po3
 H7HbyFQuJh18jCAa0m3RB6hoIvUPosNrfzrmoDBN6lQ4Z1Bqq6YqEzo+U0OqYBJ5oM
 N/7y2ah941OJw==
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-5c3a0d969c4so722974e87.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:58:23 -0800 (PST)
X-Gm-Message-State: AB4q+uHQI2ISvZaYTjR2FyEHMGRorOJGmfRaNKh16qON2SNNcziqw5iS
 ojxoXU670HQHFr3VqBiJU6wAatI6sCPYWsFMqKVZhd7UIiDfRsbqyFlY3Hjtk28Sz6UPvGcdmOP
 bvH+d70SDp37FI0uQlnSLNflNBKC/T68=
X-Received: by 2002:a05:6512:2525:b0:5c3:98ac:32a9 with SMTP id
 2adb3069b0e04-5c5053f4b4fmr750057e87.0.1796997501990; Fri, 11 Dec 2026
 05:58:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <5351e12e-dae1-4a40-86e8-0031adacd04c@foss.st.com>
In-Reply-To: <5351e12e-dae1-4a40-86e8-0031adacd04c@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:58:07 +0100
X-Gmail-Original-Message-ID: <CAD++jLkt1SnZrmfzKWetcSqGL+zAQ0QXGxoXLxMFcr=yNb4G-g@mail.gmail.com>
X-Gm-Features: Aa3M54rsttBNn4S3WGcOCa-FDft6psrwKY08XjEckCFuzQ3uSkexWaCEns4u7vE
Message-ID: <CAD++jLkt1SnZrmfzKWetcSqGL+zAQ0QXGxoXLxMFcr=yNb4G-g@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 1:18=E2=80=AFPM Patrice CHOTARD
<patrice.chotard@foss.st.com> wrote:

> I missed to indicate that patches 2 and 3 are temporary.
> They will be reverted as soon as STM32 MCU's support will be removed from
> Linux kernel (expected for v7.5 kernel [1]) and DT sync will be effective
> on U-Boot's side.

What's the point with merging them at all at this point?

They are big so unlikely to be added as fixes unless it is a very
serious regression.

Yours,
Linus Walleij
