Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF842606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 19:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pc7Z/Bic;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbsjwK9+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30FBF40659;
	Fri, 11 Dec 2026 19:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iPiO0yKBFYMv; Fri, 11 Dec 2026 19:43:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CCEF40433
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797018225;
	b=lCcPsgDo7ynUDYjUQSm3pOYz+LPHlUQxgHatx1E//KLmaMLTzoVDemp0Bn3pw2+iotvO
	 CkYSkaUMKA2T6yHee+C8WZtV7DSTJvfuRfeTUu6rS8gOeLoXhnBdlKN5JIvhda3TRP9UT
	 clRcEEVa5pLKPZjlRMK6mQOnnVm2hxmz12HEKUEHZiWtvX4A4ZgCZ3WE+1QHE5yiFE2Yv
	 ie8xhEmhGj2AZ1bNlS9kvlSpgbiBsSFO9tJW7NYXXJV62cwehS+8XcKChxdt8bkblwwCM
	 q0Tz9nnifZfIg9YCj4StzDF20obhAamib2OYprqMuPRYNmJCGzoHHCa9ycBt0vLzweA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797018225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QIW3X7KeRFqdbUq0h+6c+6MVc61omLlblveZlvFrsu4=;
	b=GLAwQKnROqK/mLPGAUPH2x65DspkE0X+u2Itq5bCrJUa+5hZAc4/Kc3OaT71CixtZBEt
	 8WBJpjUqGHQKpsDvLySnJONfwSlRpc0fdiYiF5ee8osJFALAYEzH+0Bs2Q6Y3nN0DjIRP
	 g2QGFIZD4nRNf2+arTa15gZnflktq4k8qntWgFpjxsEqezbYpbLZ4rpfk+tsah10Tzyb1
	 Vd5m5IoXQ45Z4JwXXRYbGt5LHbSev4eu7a9uT8XF2zIYipBTEIij2tBD8/KiPVrxoJc8q
	 S7y0U11OQAwlNAVJuyR9ghsgYr5FbjhKR/gTse640wPczA2mfyrx8o1TtGj+UffoNLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbsjwK9+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797018225;
	bh=QIW3X7KeRFqdbUq0h+6c+6MVc61omLlblveZlvFrsu4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pc7Z/BicNA581jw4bruVjBGyPEPOgBcwaMyMA3gO8hNwkWOaPUmsZGb7G3MDNy57L
	 yoi6ly4KdHshMlOoeBvHLsnzFGoynN4dKKOlz0tvcPxKcKJDw6VK6eTZ8Hn7faOBlC
	 GMlMYWt3BCdYW/VkuEyg1ajLJEjeQ9XyfOEJM0XNskxqqWvFuQYAGqqUKPHdH8lZOo
	 fdFNP0cW5GMiXr3kq9xPWUpJi7ANQUj8ICPdEQRR5z/oJx/XFGtL7TRwnK6aRKNGx3
	 +FkVgT2HBf4mCGPPE+EdaqNZpq/S9ak01buU5ghpH8bpGwkNfCk2rS9Q1+G0+Uf9F9
	 IMr3tQl/K8oLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CCEF40433;
	Fri, 11 Dec 2026 19:43:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E8A241BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:43:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DA16940433
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:43:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QWiLi6Al5NC6 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 19:43:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BC4E7403E8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12a; helo=mail-lf1-x12a.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WbsjwK9+
Received: from mail-lf1-x12a.google.com (mail-lf1-x12a.google.com
 [IPv6:2a00:1450:4864:20::12a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BC4E7403E8
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:43:42 +0000 (UTC)
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-5c3a13bd8d7so817351e87.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797018220; x=1797623020;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QIW3X7KeRFqdbUq0h+6c+6MVc61omLlblveZlvFrsu4=;
 b=WbsjwK9+w0uitztCYptsCyQw61hPCyvzkgCFGt0NCeANzNxUBlBHA1MfjQsPDRmts1
 64P4ItkPmV++ochBfraHb3LnliejOAfgsHg6bUzvrSXtlAZysD7yC0s8VFNNMSAcsiWS
 OSOrvPX0lUeO6UZixLNp6qlTdyLiJpOP8wzI6FTMx+wqP0pAtAMNefxo//NkZi8KCVkf
 lUtYrMKfgXVnHhUiRKX6I2ZTdPrzobneNsCAGVaVMGun9Ju3meuYt+8nwCuEE/u+2Ytd
 47T+zFycFDadXxg03Z95kemGr90n/SDMcoJmNGxTAEpakNXYI9AMvfPxOld7b/EQpmlq
 DW5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797018220; x=1797623020;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QIW3X7KeRFqdbUq0h+6c+6MVc61omLlblveZlvFrsu4=;
 b=AFKatuVX1WPJTZl22a4EqXb8T06+1deqksgXiYYtYK0U4XV3+IgddxYLjKYP7VKlp4
 545wfh0PICjN3PxzdJDaQBihoOT+RRQoWhwnrBRCzYfpz/IwrDbydnTwVzWnv7HyyP/s
 h+XCVRfjxRieRw0y3j4cbwq489ehFeAgClESCkvjkZ0cXHcLheFnn6PVKKs4NAsVumyb
 W0FbZI9Lz8S+VryGUxzGRONB3gqs7h6oQ3o1wRFk/ZAc+2WilVa5L07WKIMZ2pMDCIXF
 QwkrKVocmwfoL/AM2AlkaOoX8QeDm6+dyfuiBi8+YTC8iQ2a+D/yCOUxPQ6eGBvR+3uL
 MCMA==
X-Forwarded-Encrypted: i=1;
 AL+hErEP6eBFQJTK7AAKVOCHMwYM8z8VTnvGVnntswDJezsL+l8FVBV5Y56zpADNCOxdmVqyzYPc8T4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGAf7L5Bk2j4v5RFJJ0oOpFKtYh8puJpvN8kcziK4+KJgIWnXuO
 5cDuTL2MlxelJERasFfYMLxJCY2UDxPUUINzRYQqXPZRL10WE9Z1PC4gSJ7zjddut9saNsZPhw4
 bza1PHg5pL4CdxIx0TqxSEg+Mh/fRLZw=
X-Gm-Gg: AZFdTZcsPqjKhygozRrg8+bv/0q77c/1nSu1DofBZxc0nssQhbY0vgcUJl3+zHmS03V
 PcbHg68ei0XC5UVlRH59XeGS6GgTFDsQRjZOcJz1OwyXmGQrjUtERMqgWlBlJh2aOZNNDz/0t25
 0OdVsoUZckpw3mJUVobRikqW8d8cOoQ641xxng52Mdoazh3VZmIk5PWH8TFod0KGQunWq8ZoFBQ
 eytAE/MlLglf3fQaaq4WR0wfO8jDAYX5IyTJvarC7UZ74RgEovdK9IU9B75WVQ/d3oTakodLytW
 7MEylyOXCDPa9FGfjC+6Dh9AO4TGPIVlHvFkWNMQFPMH9mUO4JcsHxAqDIAvsNNK5bzNO0IISIa
 NsUBhTjV0UpWv6d1ASGEelL47uI2U5JrLea3AViBXbKqxqANNYbAmtBPkBf1FMs32BMOz8poyMB
 O2tgFHI4/1Y7Dh8HlJEw8YWoPuUHuJ+3XSzzfEzwqqOl9SCbc=
X-Received: by 2002:a05:6512:159b:b0:5c3:9b9f:f8d9 with SMTP id
 2adb3069b0e04-5c5055724b9mr854969e87.29.1797018220243; Fri, 11 Dec 2026
 11:43:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211192538.48AD568C7B@verein.lst.de>
In-Reply-To: <20261211192538.48AD568C7B@verein.lst.de>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 11 Dec 2026 16:43:28 -0300
X-Gm-Features: Aa3M54rx1yMF9VcKJ4dJZEYE1-wwWeSDrWbbP24FYcVEuSypXVyb5uOAjmKsQeQ
Message-ID: <CAOMZO5CGsXBy2ixP5b_ijfSwYwUF2PSS4KMH9WLoQG4QAfW8eg@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] Almost complete Raspberry Pi 5 support
To: Torsten Duwe <duwe@lst.de>
Cc: Peter Robinson <pbrobinson@gmail.com>, Matthias Brugger <mbrugger@suse.com>,
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>, 
 Anshul Dalal <anshuld@ti.com>, Michael Srba <Michael.Srba@seznam.cz>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Johan Jonker <jbx6244@gmail.com>, Guodong Xu <guodong@riscstar.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, Michal Simek <michal.simek@amd.com>, 
 Yixun Lan <dlan@kernel.org>, Simon Glass <sjg@chromium.org>, 
 Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>, 
 Anders Roxell <anders.roxell@linaro.org>, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Torsten,

On Fri, Dec 11, 2026 at 4:25=E2=80=AFPM Torsten Duwe <duwe@lst.de> wrote:
>
> Hi,
>
> The NVMe part is now completely merged, and the board_late_init()
> has indeed turned out to be unneccessary.
>
> The remaining patches are simply the RP1 components for their
> respective subsystems and the trivial enablement of DWC3 in the
> config.
>
> Changes of the patches themselves are due to the substantial feedback
> by Simon and Anders. Some header file additions were (meanwhile)
> superfluous and thus got dropped.
>
> With this series, USB should work now, ethernet is still pending.
> Remember to apply the fix[1][2]!
>
>          Torsten
>
> [1] https://lists.u-boot-project.org/pipermail/u-boot/2026-November/64121=
4.html
> [2] https://patchwork.ozlabs.org/project/uboot/patch/20261119183502.30B9C=
68BEB@verein.lst.de/

You missed passing your Signed-off-by tag on these two patches.

Care to resubmit them with your Signed-off-by tag?
