Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677DC606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 04:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zd67jsPP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoKv0d7Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11B4C40474;
	Tue, 29 Dec 2026 04:31:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uM0GXTdNjGF5; Tue, 29 Dec 2026 04:31:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2A2F140448
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798518713;
	b=cXl4FFsi+qkIcp4pETtzeDq5LjYh6OjnHLgCvXcdX1FwHUg91wdRZgXmwzRdT1LgDbkF
	 XZ7VJX5kDVeAHmhN1MdR+rpdO0NhP6L4dlc4esA4jh/h8NSUlVfPbQ9yaGNBSyQOvxu3g
	 lYnMJrQjlnUajkAyqd+s9QvGo6x5xGyQZQuivmWmtrCWt5Q7oM/RUaMHjCikRkqxdwwN4
	 ImeZVP7htFbT99x4Q4qVZ73+qF+3d7K/08B5EMMkOK/HV34TgEMRKoLnLbLUBLUz6XatT
	 mHAR7uxPc+h1Om17ViGCVGteNqI3Ta81wmcuqRG70toGhy/5LcQ6fABsiexfjy5gUXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798518713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HQ4SfkA/YIul42vd50MHAZHqOw4zDpgeOoE8yZm4iSw=;
	b=lZSbCGiNffu8bSaHwcO3AkUe9tuZmJ87yzoV6wOCMsBtZv4gy2t2jDFh2rxaY/55oWF6
	 fRQFZdpdRtKFx8wzQWYakIlZodxXSrRZI5Litx+aa8vfAwvOIZlLvYfyKEkPZ3bNr6O3F
	 BFhBXD2x5BHfKHJswbc9R/wUEwniIwqa5JvYL8K/G+Q83rSNaEhrt/SCVsGbInyUTVpzJ
	 Pmyi8hcIk/V1i27P9FNTV+/NzXf1eebIry9PthvBDXr37rNaQshB1OFSL/OteWfXUiRZd
	 S7yXhfVUxpfjoQKa1j6ez5YbTv5dYt+e9BnpaL/v3iuiIuPykVo17mBQz7LBWpSltZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798518713;
	bh=HQ4SfkA/YIul42vd50MHAZHqOw4zDpgeOoE8yZm4iSw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zd67jsPPim+QOLPA0wa9lpXa3J0YGabKIU8UeBiG6oT8MesJDpx/bKipkzx4B4RoU
	 NTCGFA2nKvNXi8QPJOc5fc/IJIcquAwg8A8gYKrCCqaFzyTU2AGkE8ckjNHoZej6pw
	 UZ0SaHGMwTWLgYVsnEs8dggC93db0Va7hckQxmmaTpKIuG8mln3jcnnbpXp5F+aCBU
	 fAjW2Gn0YGk8s/L/K4nSYrSD2+jalclLhOYnuvPCisTvGaBN7xUkonXq3aAxdjm+tH
	 Lxb+o7NNNflmPBunSgEqlpGDQWfkrjp4S/fD6o6X42IKzzKgGoJc0q+Kwg0YKSeeJ8
	 2zFLwIA+kBC7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A2F140448;
	Tue, 29 Dec 2026 04:31:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 919123D9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 04:31:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8F3AD806FF
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 04:31:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PmlcXABFIwRr for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 04:31:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9E8168068F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BoKv0d7Z
Received: from mail-yx1-xb12b.google.com (mail-yx1-xb12b.google.com
 [IPv6:2607:f8b0:4864:20::b12b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9E8168068F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 04:31:50 +0000 (UTC)
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-68093fbb824so3877809d50.3
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798518709; x=1799123509;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HQ4SfkA/YIul42vd50MHAZHqOw4zDpgeOoE8yZm4iSw=;
 b=BoKv0d7ZkH9WbPdQPZduTjxRiMaz8F9BUUXBW4S9zCmGbgWuFHLlHwTPfzEQp+80+G
 YR2aTUCJLN5Kw+EFpNoI7StDMLyLfYTjgs6c8IEr4Q5oDHiYN72Nm6F8XMZPLcQAY9vu
 pcqcAOxZJAkPCx+oy6fJ6qhrcynlw3bo5/VyP4vk7L6gHtOCTpKiLbjLttIzExn2h0ZO
 DlQYKH0JdHCGx4lHzz77DybvCvi5emLt/KU1wDzx0bDh7a8Vaga3x5UKblqyv4amu03Y
 zBvJw6/84eTfrh72MzGUCWticOTId3fxxj+pgKHr5N0N3GSLAaaVSUFOVgKuuJjZabXv
 Ww8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798518709; x=1799123509;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HQ4SfkA/YIul42vd50MHAZHqOw4zDpgeOoE8yZm4iSw=;
 b=iCkvlb+LwbC7HZL1Bbaoe812v3ASKEN0XkI0nKwX45SzJKEgRHYbn3SdxJ+w5Mi8AM
 BbHLSJQ+PNMQgMt7zJJ9baJKCyLJf9ridZaXUxA9ou+MtraTVgM0HkfwOjbT4xd7E3Ax
 INzxLIH+6U2FMJC7/UdEmS5sSNWiyU7OPLFZaEqiTzmQ1RJ5Mv4Km37NzfZ8FzKhe+t/
 Yb4ShkABG7fJp5DkKeGZpO6FGAdFFeq0FGxWetLdm7rGwAcpyUeMf92be55UULr6uQEB
 jq+mkM+7h78nJ2hz/J8KlGBCpgVcX86w8narrib23M3B4TGm4IhkCPWC5k3PAPlcWLxD
 DNfg==
X-Gm-Message-State: AB4q+uGh6AtkR2StpeQ/DmSREFYGB8zhWgWs8MyEN+cUno+TtQjzxzAZ
 gOQ8zNCP7lIcxJdejiuvv3fztz52SAJ6/+aTMbeUdawJsG/OlFsOweK4FslkgSKke1Kwqe3qDIT
 4GjpTJp6vFNjNAhJXH2ZSLL5526XEpNr8X9eV
X-Gm-Gg: AZFdTZc7jCYEIZDgSsZ68Eb/X+lmtDPEw22QRAFDEyY0FhBSolkJYxM5t20w1XaZZoE
 EouIw/C8l/GWi/xqZYLAfYMJdQwa0nuNIvq33crnTykZRT5LjzKo+1jQkYqZKidcJRSnB1tPaJb
 ElaGXVBjNgdAnfoih1MoXMRbNQBD5DGXwmBj8IV+BFTB5nIpA/YsqrFaKLQgT+OQ3lerAs7EIQl
 yOjWdGk28RAUVTSAQ8D0B9BD/Htn+M4ABUUS+Zh8iBCY+bsUrWXSdEE3GRYkEQ/EHQekHZFeSJU
 gvGR/g0pfzITHD4w2r51t6+iIU+//1+QztOJZC0GaGwXM/QoMRjBGVuAzBqgexAjOGBvy8xnNJC
 +G95syy3LeO/0xq7t7hyJd0dRLLQZTxhfgiG2NO4oeb/Or4id78ngo1EZUcjxuv2iQuuIWQXFdl
 pSD8v/
X-Received: by 2002:a05:690e:4814:b0:681:f7aa:e44c with SMTP id
 956f58d0204a3-6820eb7d6ebmr4031629d50.81.1798518709335; Mon, 28 Dec 2026
 20:31:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
 <20261213073432.118642-3-prasanth.padarthi10@gmail.com>
 <20261228201120.GA3699183@bill-the-cat>
In-Reply-To: <20261228201120.GA3699183@bill-the-cat>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Tue, 29 Dec 2026 10:01:38 +0530
X-Gm-Features: Aa3M54qefCZDKrj9GjRntkEnZa7DpV3V7M7Ga2Fzy4wzbkoM5xcBcs39fzxRrUI
Message-ID: <CAMFFDGhApVg-BWm1RDE5cFo5xYsVToBj68o9f8zXNZqg3e2Qig@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: misc: document AST2600 BSRAM
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, ryan_chen@aspeedtech.com, 
 chiawei_wang@aspeedtech.com, BMC-SW@aspeedtech.com, joel@jms.id.au, 
 sumit.garg@kernel.org, maintainers@aspeedtech.com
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Thanks for the review and the pointer.

For v2, I will drop the direct dts/upstream/ addition and follow the
devicetree-rebasing process properly, and I'll make sure to use the
current mailing list address (u-boot@lists.u-boot-project.org).

Regards,
Prasanth

On Tue, Dec 29, 2026 at 1:41=E2=80=AFAM Tom Rini <trini@konsulko.com> wrote=
:
>
> On Sun, Dec 13, 2026 at 01:04:31PM +0530, Prasanth Kumar Padarthi wrote:
>
> > Document the protection and board-assigned payload resources used by th=
e AST2600 BSRAM driver.
> >
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> >  .../Bindings/misc/aspeed,ast2600-bsram.yaml   | 44 +++++++++++++++++++
> >  1 file changed, 44 insertions(+)
> >  create mode 100644 dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yam=
l
> >
> > diff --git a/dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml b/dts=
/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml
>
> This is not how upstream changes are brought in:
> https://docs.u-boot-project.org/en/latest/develop/devicetree/control.html=
#resyncing-with-devicetree-rebasing
>
> And please make sure to use the current list address in v2, thanks.
>
> --
> Tom
