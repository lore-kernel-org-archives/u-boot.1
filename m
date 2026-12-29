Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A0C606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oH+Y+4sv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DO/C+bbQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2A9C80DA4;
	Tue, 29 Dec 2026 14:58:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vb5aogbfFt1n; Tue, 29 Dec 2026 14:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 030C280D9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798556338;
	b=jHjmKXJvMMMJRnU2GUXDzlAWSaOvAJIVZDHfPGtWTkcjVfBkboZdhnoWjH4Oi9CzxKhW
	 khCADKK4YFkIABBluHkx621v8XOdwKEvCljfaeQ9CT8wUTQ6GGiXEQjDpNA88RoUUIcIC
	 MNUXFOHOyI15U52a0I7WoTO7NjpGy8/RlRClpWvxjvlqrYzcYJYxODQ5hdLphLfU3pnBo
	 2HOngcyqWVkpo+iS+v52bplxA2G6t5ZmDty6Lcvj/KNZQkjsYLPrZlMX/IwHYUzX+vgs9
	 d9ToVduSzb+oOYSpk5GM+WCFaoNcjwy5GB9paLHjoCLx6I8K3amJOn5NBqbHBCX/kyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798556338;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YhgF86/+71KB0Jvfnt/q0wa9qONZaBC/2aXGwKUmSao=;
	b=IUR3ZSO4bM0sMXr5y4tXIeGGV/KjqYfiPyf7QgR5nBrhs51pT6SnzQN+g9ScpISoPtov
	 N6UMgWoKbFK2M7n7QHsAO77/nSvll3XobGv6kxc2RD3NAY0dEe8gPS486cNdfOchGwpzU
	 bwKG6w9KFy0O3Ly5Nl+Fgp+D+ztz1esjlJxflMr7KHM89gbsgPtzEo2vrEuheDFEgMheW
	 UvncQcc0Y6AhOgnK+e5V8oog7MdYo05By4Jb+qmo9As/0W+7lQqUO1J0UDgXeaaoRF6b8
	 z5OW7MGWGIf4MY3VAx6Ey5WAHY23cqQV607/+V9nhE1Kr4bqjmnMaSIf/Nquo5JiNpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798556338;
	bh=YhgF86/+71KB0Jvfnt/q0wa9qONZaBC/2aXGwKUmSao=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oH+Y+4svBvcFemvMpBlM9Av2XaG+JrRKhXc3iajmtMSedxx0C8NLKEqQUcrHDeoBI
	 FkcI1WCYCKMUSEDvsBGfgYkbr+kQVSS2cIrcDJvGtfmSj8GhlSkZCY8rBqFVzurSlj
	 i5ZoLLV9iBLR2O+X7N7s2V7kni/oGXAVYx77JfePt/VGfFg3DUKqmvlkEWj10fYwrh
	 oAnZ1QHlzhkMxxgSJU7RZbe+BsQ64l7dNgNtoCQx2Smukfnx09VKcLXezL7YEtRA/H
	 LTLx7W6zPPo32PAitgfGmqYWzZhoxhEegOtLPZMSVnLsoekrFe/XrHGuGjOY+jX1cF
	 fhKMwlgoVcVgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 030C280D9C;
	Tue, 29 Dec 2026 14:58:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C8632A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:58:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E67A7400A1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:58:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sAbrh33tpdJb for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 14:58:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9B8384008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::231; helo=mail-lj1-x231.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DO/C+bbQ
Received: from mail-lj1-x231.google.com (mail-lj1-x231.google.com
 [IPv6:2a00:1450:4864:20::231])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9B8384008F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:58:54 +0000 (UTC)
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-3c2e8ed67acso43763841fa.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 06:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798556332; x=1799161132;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YhgF86/+71KB0Jvfnt/q0wa9qONZaBC/2aXGwKUmSao=;
 b=DO/C+bbQlPW8cYIZpNhUOBL0WEhClfYxxLfMfGev2kKve/GgLASLpVSJZgBMhh5K4a
 4l6wrlC235xyTtu/WniJhrFrBzvZxI0NL3bYhfD18yQPvGv3MMOkrUuUEuavypO2nAo7
 6meZFs6ZGOHGwFqXi7TWo5otgpqcry5qsCGGrqpUVLeLrnNT5L95SYn8nVKUegKVCWXj
 oYhLmB8DbOaMvUgg7cbfKTD5f10Pq7PP7x7WLHlPsI+LdQ/6xIRcyApHhkjxvQDJvWQ8
 w2XdZFb0xPK02O1Qw18laz7u56kVGpiYwmDM4gjccixAIGofmql3HsJWX45NcvshfOl8
 k8QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798556332; x=1799161132;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YhgF86/+71KB0Jvfnt/q0wa9qONZaBC/2aXGwKUmSao=;
 b=a3jMh0CUn3XB44Diwkxy7FVaQ2JIhGX0bfSgh3b86JhG4A1gGY7jXNe9m6/nCARAQx
 Ymgw1BzWtR7k32sEfy1Y6Pz1rAvHmvitCuIy8Pf9x55tBcQiJaz6M78UlebQUt3F9GJI
 R0BRFLlJQ1Gaq2whUVM5Nwbd2A7oLUrS2XQgyNuDwzRwiz08Um9kmEIW0hVu7xaRn6oZ
 V42lidC8XN7lqFRyP2RCjPpW59XJfih0AMzKBw3rWQluClYIH+4d9Bl6sclsLXFX8zB4
 2dijq+5Y0FsI7qh/uqty60MqIbqGBSC8DS7NBk2l9uQuqTh9HO/vypkNGoOLT8CAfAk4
 WswQ==
X-Gm-Message-State: AB4q+uGSNAaACtb6kTsM/tSLvnXerB465QAmjcmlppXIAUnAxdQu3rHr
 ew44wj/6OXCG3r3Jt8QZAQ94dAu47PEJSzlYwdq+Gfc8/9IdJcS28WWySXK7x1EeBJ0xbLfgcke
 s/JaOEp54alf5omyoL1C0bIdHgQwaEvY=
X-Gm-Gg: AZFdTZd4AbdzJaXvrmsAvbxi+DYXYh1xx6225yZG5YvpGakvYjzpE1pO8aEz+DS4e+U
 o7bIDrcAgFOV50gIx0/l+HGUJCQS4T4YxgEihmku7rtFmW6OCdWIc+inSXj14MPks9Rl6GJDPhe
 jNVJDqqPFyQdO8hmc7kir47sNwtwZxmG9ONZAThYGW8X5u0YzbwbflEtVcKMD98i0YCP8K9pnL1
 YaIBybhCb+Ca2qZOkDfqX53jyqXkHOWYl2f+Bi57k2ixwbAB0xE/dy2/oOd1Y3rLK+rGeo8f9OA
 1SPlaBk6/VMnglkF2Jlq/wSEGfrO1ZCysVAaEIjzDHRQF5TjmEnqsrw8DZZpgB8fCQ44ZrPoDqy
 3GyIrYkPrP/4wujW7CLEiMA9v1MrF+MWsLo8HhJ4tPgaCKxLYQDZyKB6No8xuxfYJMARwMSRw1l
 AnxNf26PZzm+hkBQlxGHqmgP5wHSDY5XN4QizIu0KDvUGd4EX+
X-Received: by 2002:a05:6512:2252:b0:5c5:c24b:b978 with SMTP id
 2adb3069b0e04-5c5c24bbd09mr4185552e87.46.1798556331680; Tue, 29 Dec 2026
 06:58:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219012951.2984834-1-otavio@ossystems.tech>
In-Reply-To: <20261219012951.2984834-1-otavio@ossystems.tech>
From: Fabio Estevam <festevam@gmail.com>
Date: Tue, 29 Dec 2026 11:58:38 -0300
X-Gm-Features: Aa3M54rEvNA8qzV0Q5w9obIdY0GW7WK5xmES6HHdrKIyTA0IAFbwlIoPwyBIl0M
Message-ID: <CAOMZO5AyOx5sVKEnr5xzu3=xP78mnHn0yARDpjjUq+hnkS+Fgw@mail.gmail.com>
Subject: Re: [PATCH] crypto/fsl: do not use CAAM Job Ring 0 on i.MX6 and i.MX7
To: Otavio Salvador <otavio.salvador@ossystems.tech>
Cc: u-boot@lists.u-boot-project.org, Gaurav Jain <gaurav.jain@nxp.com>, 
 Tom Rini <trini@konsulko.com>, Heiko Schocher <hs@nabladev.com>, 
 Stefano Babic <sbabic@nabladev.com>, "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Otavio,

On Fri, Dec 18, 2026 at 10:29=E2=80=AFPM Otavio Salvador
<otavio.salvador@ossystems.tech> wrote:
>
> On i.MX6 and i.MX7, the boot ROM uses CAAM Job Ring 0. The HAB API
> functions that U-Boot calls (for example, hab_auth_img) run in the ROM
> and use this Job Ring again. U-Boot also uses Job Ring 0, so the ROM
> and U-Boot change the same ring. After a HAB call, CAAM operations in
> U-Boot fail, for example the hash verification of a FIT image:
>
>   Verifying Hash Integrity ... sha256Error in SEC deq
>   CAAM was not setup properly or it is faulty error!
>
> Commit 45651a3d6910 ("imx7: Disable CAAM Job Ring 0") fixed this for
> i.MX7 in imx7s-u-boot.dtsi, as a temporary solution. i.MX6 has the
> same problem. A device tree fix must go in each board -u-boot.dtsi
> that does not include the SoC -u-boot.dtsi, and it does not fix boards
> that are not in the U-Boot tree.
>
> When CONFIG_IMX_HAB is enabled on i.MX6 and i.MX7, make the driver skip
> Job Ring 0 and use the next enabled Job Ring. If the device tree
> enables no other Job Ring, keep Job Ring 0 as before. Without driver
> model, use Job Ring 1. The ROM can then use Job Ring 0 and the HAB
> functions continue to operate, for example to verify signatures on a
> device with HAB open. Configurations without HAB do not change.
>
> Link: https://github.com/Freescale/u-boot-fslc/issues/56

Can you reproduce the CAAM failure on the current mainline U-Boot, and
does this patch fix it?

Issue #56 was reported on an i.MX6UL running u-boot-fslc 2023.04. The
log shows a data abort during SHA-256 hashing after hab_auth_img on a
HAB-open device.

Can you confirm whether the Error in SEC deq failure in the commit
message was reproduced on the current mainline?

Before applying this, I'd like to see a console log from the same
board, defconfig, device tree, and signed image on a named mainline
revision, with and without the patch. Running hab_auth_img followed by
CAAM-backed SHA-256 or FIT verification should show whether the
failure still occurs and whether switching rings fixes it. If you
reproduced it on a different board or with a different sequence,
please include that reproducer and the before-and-after results in the
commit message.

I=E2=80=99d also like to see dek_blob tested on a HAB-closed i.MX6 board th=
at
switches from JR0 to JR1. For example, imx6dl_mamoj_defconfig enables
the command and has both rings enabled. With this patch, the
descriptor goes through JR1 while jobdesc.c still allocates and
configures secure memory through JR0. Can you verify that the command
succeeds and that the generated blob works for encrypted boot?

Finally, which board was tested with the non-DM path, and is there a
known board or SPL configuration that requires the JR0 fallback?

Regards,

Fabio Estevam
