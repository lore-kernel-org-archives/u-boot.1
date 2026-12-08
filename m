Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE68606A334
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DvAXhZnJ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Oq+dI0YB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AAF86810C6;
	Tue,  8 Dec 2026 20:19:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HmGYvYKjN74K; Tue,  8 Dec 2026 20:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05CC6810AA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761162;
	b=UQ+mwvp8R3sfBGdBxJxS5LtBTjI4LEiZgI/9ps3Tzeusx7a8Va7ThEDu75yPZrp5i0+3
	 3DW2wE7TyXXI6UiSkMR0desTaVgnYpj6jFGfedHw2h0XmkGMupobEn4b4dorvc8b86AED
	 wu2bgDATde3fGX919w1NjTOj2l9LuPaMdcvf3uLG5PfuDBQy6QCvN+I/I8Ha/eX8jjXbP
	 /Yv/GxpY//OIlYfvqw+DxC6sLsh564vGwj7kV6qQ2NRt8fPRfuqFVDq2l4ash9HZ5Jme0
	 KV3oSaMbpmqIp6evPVt/EcO8aroe3DjAR6KW0dU4BqvNjm1BhUDFbOxvK+zOf2n0W2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761162;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+dtVp/oMEnDb+PaCi+8sCMWlwGqzvSXHzwu4DM1pIDs=;
	b=fSyImzkXQ86SnFrAI+ykarPnuZpLYuw3KxXTU//USDcnOeYceQrgwFNqW2eoVXHhjfnZ
	 03n8OPesx9rKJfcSVfJVMmj0JCCpmMZNmydSoewSntVgHgPZ50E72aivU1/jzN19ymVog
	 i3f1uiarVeAQkUWjU3hMrkLTgbWfXq0VIXJ0JXtchngh7lDOk57XiJ6W9WTLX79VHfQXR
	 wOXFqbEIzur5dJRKfrbzsNHHaxyNyZA15pokZ5QeI+6APISY7vMnQgpwokc8cD3MAPIHt
	 P0lzMQuyU/khEVxKASaDbRMhOA9tEDdv+tKtv1O0SqPlL9JIegpa7FqDSLw23yMvJ3w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761162;
	bh=+dtVp/oMEnDb+PaCi+8sCMWlwGqzvSXHzwu4DM1pIDs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DvAXhZnJYSEFJrCdBMxAnhJXWerUCU0KGLmjzgxQvHQf4wBkzoPe5igsxZpOIO9+D
	 t61XWX13SFXPDe8X7cGTB0VI3V+k6uZ4MG4Ho+ReqqIajM4EPxXC/crAe3nIgYE2q0
	 dgkSa4cAQkPCrejKjkrj38XE91OUkpbKV8WFg/bIyGgNRe3IsjWdRAJmCIky6mXyp9
	 f5t2KIuGgPxwrk814ZTaXUxxJ87y2bHb3bXNVnYIpgFZPujOfAv2YxS8w7m1wn6uIH
	 aUjiL+lDcTLMJQrC9vWgi6YfSqE1wPs4l+FMME/xI+nUch6p7dYwIlIjaPf4DUBepg
	 HIMYDiCqLc0og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05CC6810AA;
	Tue,  8 Dec 2026 20:19:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DDEC437D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D014F4032E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vouyQowBEqaf for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5D244031B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Oq+dI0YB
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A5D244031B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb69f5b161so999715e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761148; x=1797365948;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+dtVp/oMEnDb+PaCi+8sCMWlwGqzvSXHzwu4DM1pIDs=;
 b=Oq+dI0YBAJDzo0Dd1y2BOTJ+PzXK84ceh8XiVND4BFrNX+prTd6aNOYsVK8bhRWFn1
 QSaIH3C+FwARuLcHE9Jc8CIOgpN9VmqX0Ew/X96DLr/vJHSiVJbs2W3DrpkZfrFJ/RxO
 AkHLgSTEXW+w7Prn5mC643HtNSRUEHN5IVdkWmvvK0FXRR5BDcbKYiOeBrpNEta4CmNP
 TuNQuihnP+2k0rxKnzFH+ooqssNsm/mfwd1QKHDS6aEbvsI22GA5QdY6mW5ovhoxyeQ/
 0U8PX+pNtKzEMBsOeThir+rpV567UGMWdsF87Cb2TtriLf5tN56ONdLdbVdq5OCrLwJ8
 Be9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761148; x=1797365948;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+dtVp/oMEnDb+PaCi+8sCMWlwGqzvSXHzwu4DM1pIDs=;
 b=h0St16cN+ZnStMOrJWLYDujntCv1AV1M8TZICZZTg3xfw21w7a+C1UlXyw6DC9USDs
 DlooNoShzrFQs1XEA69fUFhIkxFgYEPwlf4Au9FGdZQAi4EUoQt3QLAXv28Ov6vvbLhM
 aWqRF/Qwy/IMCWgHQjkgyMNuLjs99D1Jnj9nOKGXOcnSgypTmBY+aZTzQH0+lXF88+qL
 oOOZMkfwkV81jrncL/8j+a+R9/e+rcDi2xg59AlUpj341CxHdkAk7JLny59gpQ/OwcPM
 TbDyKkyQZN6X3hJ9I/uCkrgQ/EjeNZcGK3ksmgd97vAvpxD+8UozPaSVOlSYKRhY9rxT
 Qm9A==
X-Gm-Message-State: APuU4Z82zFfQqvciAFyHRyIibIKCdJR3fK8pM6LZ5TxQ6TNGZX3zeZNq
 DaLfg+00z6BR3fOV5/bm90hCnDNk1B2RWMyqt23VccB4wjWKNljk9zS50yg9plK2zq4=
X-Gm-Gg: AZFdTZc83+zXGmdOevnmogCak9Or/XjywpT18NgAiKKilXrpGTWEqQ7LGUab5vZRWCv
 KnCdUh3n8c9TtdKmXiJ49IMRprrLizOqJB++Cco4AKKKI0Q7ULcVAgERcgslA2g22PkVbevLcZC
 FUFeMjmVH39sBitCryaSKJ3nwG8h2XpZK43ke5h3Ub7ljzXR+BR9NsuJCQ7ndJOaPXTchCpumne
 wY90fDnTYOGg0AOwfDhsR5jb9YyKku4xHhWlXV+E7CT5VzJgvD9Owkt08nBD3C6+jKao8g1oKTS
 0qSUD+wsk53+LGo6Ab9QLbWm1S735BWuAedDPxvesw61tU6ntly41psrvn2l+JBpCburFgkhez5
 By5JFDh9yUgrssk042iOAmcfb2r9MBOTEj/uS/iUG+qQCZ0/vLkwq+hBLO/ZS0z0GnZ6zZsoQRF
 tvUrYyL8qD7P7tmCbZFzNamInndWQi84k3PvN2t8qa2krU002j4ckrKI9iPrKkjgAPGWwUd3CoX
 XTiNNe3+/ErrTNO3VfEAZW2x1zRgAfV1lgVaiIvmenZXEj+htQYMS6ocNKv+y2yYkSiOtJ0ronf
 wXuW+yRMQeJxW1POD7dWRkUj+0rGzEKvgWorTjZmhVEL48CuWSg=
X-Received: by 2002:a05:600c:8116:b0:4bb:e5d9:d50 with SMTP id
 5b1f17b1804b1-4bc0ed39842mr9855095e9.27.1796761148584; 
 Tue, 08 Dec 2026 12:19:08 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 08/13] mmc: spacemit_sdhci: Select pinctrl state
 based on signal voltage
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, u-boot-spacemit@groups.io, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-9-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-9-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114179.720960.10115480144016820707.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=932;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=bzj8ze16bnb/PtSb2LUlaWdfbHZqIFk1BG0yX5HaSp4=;
 b=zQoQz+X25EmeH7vAfs3NEjntv6Fq3ZiWpsStYdhc/MXuY3LelpkZMX/rhmrCdUe+w/yCfjr18
 2fTbczx3BtUB4lR+22Qf8QJ+oSBI75XtopARnC/1Iihywa9xZ1sWvcw
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:07 +0000, Anand Moon <linux.amoon@gmail.com> wrote:

Hi Anand,

>
> diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
> index 45acab38b4be..132bec8d1c16 100644
> --- a/drivers/mmc/spacemit_sdhci.c
> +++ b/drivers/mmc/spacemit_sdhci.c
> @@ -341,12 +341,62 @@ static int spacemit_sdhci_wait_dat0(struct udevice *dev, int state,
>  	return 0;
>  }
>  
> +static bool spacemit_sdhci_has_pinctrl_state(struct udevice *dev,

pinctrl_select_state() already does this lookup: with PINCTRL_FULL
(default y in SPL too), it returns -ENOSYS when the state is not in
pinctrl-names or its pinctrl-N property is missing. Ignoring -ENOSYS
in spacemit_sdhci_set_pinctrl_state() would make this helper
unnecessary:

	ret = pinctrl_select_state(dev, state);
	if (ret && ret != -ENOSYS)
		log_err(...);


Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
