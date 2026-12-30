Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92C3606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 19:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l25byhsd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIT4Iyn2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 766C760661;
	Wed, 30 Dec 2026 19:28:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tz6T6nQLy0Si; Wed, 30 Dec 2026 19:28:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C97BE606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798658918;
	b=IgF4xM9+u1J6viLe0BIaKULOobkSi1tnCwx/XPTfpqlR2UFVz3iXf0e1Xkk0hikcOtgK
	 szsSFJJxV7SsoLxqPZkbZby6tiA/7SLPEnHMvCbhMaCWdQROSozwTvxI3YicXsBND/wsh
	 se9k8pzXnrTvSi2GumeuR+IyCY1SRY49UoxKZ5wFX4YlqUEYIc/8iXEKHkrRWHAJ2ZAO1
	 tpckxdjVqkjvR2TIuy76XRBR4alFtajoLJkhHtWSJ23njWDcgvpDH2WgMmXKqtaSzUgJd
	 2CuEaxRQRwog8k9uDuxUj0Mmi/N1leTCDu8azXYU5qwvqGPlpCRL/4O+ZGtMUvPv41w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798658918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tOgwKUFbTHTaj8w6kZrX6lqvjORuqR5zAWyMGL9dMNI=;
	b=p5LWvH6kHaphXntyYULSErk+m/kW/9JxW9OErvcnjIb2mSBsag56CdNZJajsVPuT0KFF
	 +fXIM5/+AM1dDfXA3oJVYEjkA17IOeiDQiPkjobrwowgGJUjF+K3Wt08O/u3XHFJOFkIr
	 9/6foXRgtU/8tUrSCpgj5dpLv+1aggfQ1TN43Db2Mj4iDrgLzzCTC/F8q7MSeN2Ka8WER
	 DvKKDN3Kx9r5/IL4+m6YPZ+lns5/ibgdhH10pbRZSj+LMTO76kPacIoETQ0kW6+KlSTj8
	 7At9xIgrgxMeNe4YKc4n5Uvhtp50Hci6TgVr0omqPFjJtQBf8kWZOtzFpGqoc9Ce0OQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIT4Iyn2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798658917;
	bh=tOgwKUFbTHTaj8w6kZrX6lqvjORuqR5zAWyMGL9dMNI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l25byhsdkJ/sFX+8h0JLAhH1vVQiWV4yuGK1Ana1WoJt8GiK5Yie8HkghCZ/ym4u2
	 ZypubdCzLOTEI/c5mtPdVIE5N/jo0bY0nErXKFavmoe7AfriK+Mlu19B5XXUyVB6+p
	 QnfOtdEJBvgd74slwq4qAIMIVlZ9LoeW/vgrngc4ycCTQ5HY/XjWWpFh6pDUFpjAy5
	 tZgwTyn/h/S4sHtM4JSyD5+KGISNw4XX/AtrRPGSCPR1dATSm9dpz6BsdbRFI5TslD
	 Ysu1DGsGtJ6G2KjVbmg+bXHlxzNkb0tqrVXODOdRmyl7wP4csZ3M/JYQjYhpLw6up+
	 vBzdviwFOWsiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C97BE606BD;
	Wed, 30 Dec 2026 19:28:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8DC3D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:28:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CE638606BD
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:28:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YIl0qMAauAyW for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 19:28:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D220460661
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZIT4Iyn2
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D220460661
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:28:35 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c5c0260906so5250471e87.0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798658913; x=1799263713;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tOgwKUFbTHTaj8w6kZrX6lqvjORuqR5zAWyMGL9dMNI=;
 b=ZIT4Iyn2hAJfnD6hOErBi1p60/7X6UzkaE5E4u95yyKpXFJOuWG2nMN4Bta/Q4J2ME
 2Fzsv32+NE2sYwLaCvFt+vOmOWtlX0GtH/EOW1OJscNCgYnDtAPjiG7hYkqNXjeB6DHh
 PKBxm9G/EX4B5g8hXcvD/RRMhQTbPiqBqGmSD43f5pje+X5aP5epakWGIkNG2zHIt+aZ
 o6LktQHZy7wS5d+FjSmRy5wkLeNXXCZhA+q4x38ckTu/MlV6eK4xX0jw2xetK3rm3AiS
 Rs1FBPLT4OLh/dv/06ehLDJCkrE3F3L8XYvtugdnzzGfvKcp9a/DUnAt+SYXlXwECG7B
 wXLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798658913; x=1799263713;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tOgwKUFbTHTaj8w6kZrX6lqvjORuqR5zAWyMGL9dMNI=;
 b=civtubzL2ux6wLI0H/xdZDE/+dnqeTAfjCKHmzJl+SAzmjtR2qItiCJCr1K0H0IGV9
 ec9Rf2jG96r9s8BjMQU7nLjlCXR2gbEjVbCieKTJhOXOlxX3xRzLkQjeOySg4rPg6jkj
 YhGmFCciCzhw7tHBjelNfg3wK6xC7DyAghw0BxIFMyJ5foPTSM5gBk0aCkKFiDJdqSBO
 cryx0QFdqVomEkKB1QaBqnDtS7mAjqU4+mr5L6pS8KTBfKjApTjMjSXvDnDcNXQtbBzY
 xLQuKnIGNWYPlxu171TCne1mUGKPoIoVDNy/UxQGgK64PjvRxirOvEUhOTkW/CuBCPTq
 374w==
X-Gm-Message-State: AB4q+uHKL8sycrZ2ZCFKyiS8n/mpwWsGvYmdNUm70XVjd7lSFZevA3Li
 mCs+Qj0MyZZkMDD59h6GH6bgoAJhKtorRXOwi7AYugwdeLqrv5Nj7hGkWvmC1y37MACUAxG1p/B
 UXvVL/KrCVEHjXH21zIV8QKoF3scI5W0=
X-Gm-Gg: AZFdTZeLyO19g7qUHl/cLwRd8wc2nMzGTA/FkqQaVnvUjqC2I9N0WfOY2kWh+HEDA6w
 xR+Xg0DbWjpMAeWNNYSsRf0uEJTXnEIpYbPlnsN8RWMAiALMmksfq5WaT+lMwHlzwp3NPImneSX
 wsHm/jVVOjSNlOvNUA6Bp244FLYVHOGl+Dcrm0fJkQo+7j1rnyVX+x/9iS7L+zhWuG5EVtP4Mft
 wv5GepX7ZNjse+H9Gbx+KN39IEOU3MCtp8O10fwsQiD5CFN3eiG1Ovmlcwt9tBFXTr1QFHpuNDY
 VDdMTqjVhd+uLZAtQQFk5NYCmilBYrHQsOZnbFgNjkT05M3kCG71zHIEP5rhSTP0idbSAtiOmQH
 ynsqu5k+puDKdSh/mZmGLhOJB9BgXmAbZlTXmdhKUFFIb95CWtYoTREs/D6i+S3BQjiM1GqEy2e
 E4hOCwNGqhEl496vTwOnZEaNbslmjw7GiiFQjhXAyhKTzVa1VkVMVfmt1HQTZg/hj2eYrz
X-Received: by 2002:a05:6512:3da2:b0:5c5:ce09:8ad1 with SMTP id
 2adb3069b0e04-5c5ce098b8dmr4879161e87.63.1798658913035; Wed, 30 Dec 2026
 11:28:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-4-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201006.465386-4-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Wed, 30 Dec 2026 16:28:21 -0300
X-Gm-Features: Aa3M54p_Ruy7w2iqhr0l7MXlkjl0bSaOxbqd9KNlm-nQAn56kb4gofVrIOsn7AM
Message-ID: <CAOMZO5A7fJytUKB23xS=H6fbnuCbck7wV9LuDzdFeAv=AtBbZQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/7] clk: clk-uclass: fix parent reference counting in
 clk_set_parent()
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, 
 Lukasz Majewski <lukma@nabladev.com>, Maksim Kiselev <bigunclemax@gmail.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

>         ret =3D ops->set_parent(clk, parent);
> +       if (!ret && CONFIG_IS_ENABLED(CLK_CCF))
> +               ret =3D device_reparent(clk->dev, parent->dev);
> +
>         if (ret) {
> -               clk_disable(parent);
> +               if (clk->enable_count)
> +                       clk_disable(parent);
>                 return ret;
>         }

The existing code tolerates -ENOSYS from clk_enable(parent).

Are we guaranteed that clk_disable(parent) does not release a
reference that was never acquired when clk_enable(parent) returns
-ENOSYS?

Thanks
