Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111B4606A332
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 14:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0lY8/JhE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQqC+fR/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D40F680DE8;
	Mon,  7 Dec 2026 14:38:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4s_5z1tBToMZ; Mon,  7 Dec 2026 14:38:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3F5880DA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796654316;
	b=oBJEIV9Hl9DcW5UYyB3+FvcMIbaccFHBrlYfKkEu9R/MtvSu4AZgpS4mfyVBBxbEQ/C2
	 dlNz9BsA3CVR0PpxEmTQ0+cIu2u/laP1Ow7JiPvo1MxKxVvWuIxQYbjDptBTMJwpWp25A
	 EMT96WmPEsObQtpOKMDdo/se+CDZspEHihKLJs+arOLA2MHBPb1wbBVVIgndTaEvZUNZp
	 subu2IjqHwXbhRwaLUcf4+bBlcEsc1qJ632EQOCgV3QraqaxTU86jD3ipisnPxiR+UNsa
	 u5mBEyFRFrje+XPFgEvQAqY034FnqT3Tfvyv9J0n78fpD1HzjcxAC0ZXzP3/qGAseaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654316;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=R0f++WQP7POVqQtywyVwnRuUUjtEgPSZGq++tlQZ9Ek=;
	b=ZwBfq6JcT8YZGvs6IfsA4vfBYgPsCgSirGlvxnAtkYGpoUFMepxqrfrgGkpff/GIPPx/
	 w2IfqEpVh1LQOeZa034sCKwZVx4Jhue/9wZ4NOLTajjdyID2m4nxQlesZfw0Fqj0mde1w
	 S9IRH11bs9Aqqr8SbDROOFrVbcKNouUGNfFzkZV0ELwziZyre5aT039+iQqCLQA0l5V6U
	 kFNf1wEWxdQ5NtE9A6ajy7JAi/3jUP7BPywBp3Rlz0eHcursRGGHkwZj8hlkaUpdYvD/g
	 QiXNPn6WqGkhLZp8ij3BkGXIDbM4xSB+5x1zBNA7t061pRSfK4EWxliWK71Mx1zvBcg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QQqC+fR/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796654316;
	bh=R0f++WQP7POVqQtywyVwnRuUUjtEgPSZGq++tlQZ9Ek=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0lY8/JhEgx6Aji138+QUdUNHcEtIuOhDYwXTN/xFCvx4WSQ966eW5W85SWy2qqnu/
	 dgxbUwZ70YfA/HunWD150cuRdUyx0sMD1d8u2LCOshximjPMaSPB1dHQxeC9HtUQo9
	 t/3V76CvRJN8jZo3qkzVpcaxfrLtmJfuTRysXBwJstHqXo2GspGt945J0yx59J9j7v
	 WVPNjEH0Np8JlXRCwXHlRzHFss5Ad46Qr5Ep6fHih0bya+NOs79BTv2UfLhHR8aFkT
	 2K3TUQNvm7IoVndu8XbZGVo+w57453DwiDiVe7VlB84jZmGUR25EI+HhMoPz5xcOqX
	 EMVYznRPAkK/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3F5880DA6;
	Mon,  7 Dec 2026 14:38:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 731A82FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:38:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6446680DA6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:38:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VtnS-MHbnYVG for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 14:38:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C1EF80D80
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::136; helo=mail-lf1-x136.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QQqC+fR/
Received: from mail-lf1-x136.google.com (mail-lf1-x136.google.com
 [IPv6:2a00:1450:4864:20::136])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2C1EF80D80
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:38:33 +0000 (UTC)
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5c39f9b64c2so940243e87.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 06:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796654312; x=1797259112;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=R0f++WQP7POVqQtywyVwnRuUUjtEgPSZGq++tlQZ9Ek=;
 b=QQqC+fR/9yakFiBYTX49CiLt6NwrQIQbRJoiMJZ8wStpJkKNNISU7hPj7qLGD0Bsy0
 VlmWhVRO3OfhhNjpZ+TaTLGIXhOmKACevy7wrri4B9Y9bofWvImFrHSJhgXx7x5OMFJx
 RbpEhYkGsKVxKXrVoOGJaECx1XiYQCK+j6mhWvNH5n5Kv1k11msUqJoHS9x68uHZrQ0N
 444TQiUhmewHiOsO3lwUk2JkIbIcbS5ye+2yxJ35xRHC8HTTSdKcnSHMXXKoKisQxJlH
 eo8ATHGN8AcSjuIoKovw+BHq6pwkBv+w2ucsX0FFFCIdedG02j+sAcMJ8JKWTvjvrWQT
 0W7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796654312; x=1797259112;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R0f++WQP7POVqQtywyVwnRuUUjtEgPSZGq++tlQZ9Ek=;
 b=OF52hR4D2FQ3VWUyZhJAQuydzVzMo76n+5XVoWx3LEkzBtA+opyVTFa7m1kn06EpNG
 QMciyilG7XPtmE3rwdkYVQP87pw9mWumrTPFDGtQ/qTuRltwoQWezum3pLLdONuP5CW2
 Pk50OiCSICyLO3LGnuX2Pw4Ev9160WNcndUF4XuPl673hsMCFwPRhBPrD3orceY5V/ja
 /liPEtKMd95r5/eu9yogkkYg7H9gHmJ3cWw44usewXETDV9KqbcEKHrsf81B2X4GOqpg
 5FJmLV63fLTlu8d7C4uSVlwgHiNMtl8fNkpW91A0Xan67VjGKWUHyT/NAK2f8Nq94J1E
 hEyA==
X-Gm-Message-State: AB4q+uGpl+hLvdOf8E7ftF1KdyOuIpJIwYSjHkngpVAd1z4d87mDNeZt
 GDBZcUhVuIk6xzP7e7101ToLMKsM3A7hskPmMMnJ/qOHuPNq3xnThWano84d3UZBhmJQgv6PrJ1
 6zjNeH0+hACXcPQ6oD75u0NKxkK9B+74=
X-Gm-Gg: AZFdTZdhkS2qWIKQKFUzBM9C7BQQ3gMKkcsrZF4N2wYiRXj9IMXO5KTMLty+YRPjL87
 j3hXau+fR5rOzrcvlaHr6COGpyjkAsR1BNKUnO1WdrLVwdug9RdXS2tngh0lChp9JPrdSnFh0zA
 HbTl/KRTdNhX45TzFqclJjofXUDUvNL1McAyDe8Hb5PtbSD7UN56YPLGplkEgMS3R4Wl1UV6/6T
 jwBJILk+6Eo3UU7T2DpbMMdPeb8/V55KciLmL3ZDWNsQVWq237zYyiT+L4j/NZiF9kkoLPzzaeR
 YvqLFBPa3e3rVLnlFyfbvPFgYk8V9nUf7oll49A6rgUbMZp2OktcP0kmTjbPv1VCszpwIeou62K
 A5VOUHh8fp2tCDZX8FnYOz/gyMjHPrqarhbnlGWWwZzvQz+EtHi40TOb0sBoZ22MmbcyDdSA9+3
 suyjNeL+6or7zHo17GbE+oc8BeQg==
X-Received: by 2002:a05:6512:1107:b0:5c0:62:7fe7 with SMTP id
 2adb3069b0e04-5c379a31b52mr2897906e87.43.1796654311271; Mon, 07 Dec 2026
 06:38:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121123451.2471185-1-dario.binacchi@amarulasolutions.com>
 <20261121123451.2471185-20-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261121123451.2471185-20-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 11:38:19 -0300
X-Gm-Features: Aa3M54r7bTYcOvtF-BR-vsM18hARiewvFO5Buo68lzxBfV7oGRBDLQEI6_slR_o
Message-ID: <CAOMZO5Cnkw_+e7wL4fg4X+-XP6XxWGXG_Qfw_iVskwDRk13JrQ@mail.gmail.com>
Subject: Re: [PATCH v2 19/25] imx8mn_bsh_smm_s2/pro: Enable display on
 reference design
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Heiko Schocher <hs@nabladev.com>,
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 21, 2026 at 9:35=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> +&lcdif {
> +       display =3D <&display0>;
> +
> +       /* panel is r8g8b8 */
> +       display0: display@0 {
> +               bits-per-pixel =3D <24>;
> +               bits-per-color =3D <8>;

I don't see the 'bits-per-color' property used in the Linux kernel.

Why is this U-Boot-specific?
