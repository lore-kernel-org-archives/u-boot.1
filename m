Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44CF606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 22:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mHo7f3wF;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRQC6EFM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98C48406CB;
	Sat,  5 Dec 2026 22:58:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ooNY76S1sxhu; Sat,  5 Dec 2026 22:58:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F0F22406CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796511496;
	b=OHeoD3OaY5th356GoyPZvMYRJl4abeE6Da8f6uLHkLEVWAkRJNiT5jubqDYAN2UQaQW7
	 3p//AJKd2faBuMTANIVARnmB34P38+q1ZAF0YaJQv9r1rOhJ4ECnqWTkKHJiK4R++qA00
	 ojdSdS9r5rFzs61kg8PTZ9rKBwwtBQLQR4FZcQ713mbCpcoBCaMhQdeS6/zWuOM8lGZR/
	 VY3ODGnJ0iSLOZ0orsdLlF+XN+CyWNaea0Wz0GwPmr1fujmBD84/w2W9wu4eFHTgt+EXY
	 aJzhQanSUi3QL16gdd42z0m+5TR31CbPUxB6zNL/duYRwh0DaEhzwGntAAYulqvS+iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796511496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=snOTkQKipR9JJenHamqn6HrpOMjs/nyUf19HG22Mtao=;
	b=QjkELSjF5xMsgUWbTlie6ErlmP4GL2JOMOPTRxjuwOl+ajCm7lF6XmxtAngxiqnI3eWY
	 jnqPDtplYGMmDYVFVg+TLXsdb1rYVLVJJntlwCZiRsIqVRdstvnswF2E1z6upULKneT9T
	 /kNG6pIxR3e79cTrX91TYEy1vJLwy/WsJmw520+esRx4jsvLX1dI/r6EcX/U4/Ofc9BUE
	 KRdo+DN2B1xoP6iRzmf3fFQlw3pK6ELqBUDfl4r74+jp+BwAVQcbiZOh9ZyowJ1LN8qYO
	 YlAbiAZwW8mbIdnTFrCPShkz1HCHxgkdua2aqp10AfEYVH6Mcoj8ktJxLA6WzQeEdbA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796511496;
	bh=snOTkQKipR9JJenHamqn6HrpOMjs/nyUf19HG22Mtao=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mHo7f3wFkHox3DTQU/fbS7s+5/yaU7CzQVtKWsecbTHuJJZEjB7i2HSZ6zbGiSMt6
	 bWEEMTiDPpnlMIlKK5uIKByr7et6hZDPnsLeIbHskb0lIIPi8lzmvvt3yYwXRLtAFs
	 cw9lwRFT2r8eRiX/EVij4Lo3gJJWYSwtJYGoFhsI4RSdrvJLY8rsLDGf+dLB5N/yP2
	 izVtjLuQ4nwXzfHsScF6s1Z0E8AEAf/GU5ABFA9J8kK9J7ZcjvCYX9Y9wsylt7dZWH
	 JsdP0WOiTg83C5sDi/b8jEhBIofILvdvEO/h4/TTV/33uILGhwsEF4mhO0QDwCvHqt
	 gB675j5dBa4qw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0F22406CE;
	Sat,  5 Dec 2026 22:58:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 09F7C33E
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:58:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DBE2180F22
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gv2QuJm2y-5i for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 22:58:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC70E80F20
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=cRQC6EFM
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC70E80F20
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:58:12 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c1a3374400so1579173e87.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 14:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796511490; x=1797116290;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=snOTkQKipR9JJenHamqn6HrpOMjs/nyUf19HG22Mtao=;
 b=cRQC6EFM3Gh6moR2nwvQ/YALH3QEWmIwZC+Y50BO+3BmvQ5DlMJs7Rz5ZsmUZVgvCC
 mlhpwYPAXrUFCuDjPp2O71J56Mmdj4Ga8H5m1lR7vQibs+mtGPG9uWHKYmC6fwUOX3W6
 gS7Qa5T9fnP8vkb6ko40a9EJFvmQrP13NT8iBYuz1UkqKgQxNK6EQaQB/FPAh6haifP7
 a4NleU+ArCHmj5Eep5I8WduJvZ9RzsKAzsboQRDYnFkFQT9UoUcwe9C4U9oe+/kh40Kh
 fXcigSOUal1YklwQQGpWgiAOeE79a/pY0LBWusHUcbrkkQdHHhM3k1U2T2ks8iCKIWpD
 JIAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796511490; x=1797116290;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=snOTkQKipR9JJenHamqn6HrpOMjs/nyUf19HG22Mtao=;
 b=x+EaLRPlhF8tZxvELrPyUifR1J2eubz34TLk+TdE35jaYMbSotFEVrFfeOYkFYec34
 0AwvBwPBj5sJf4swaxqVYN2Ik6Yv5NlSTDoV+PSprPfng9T0N4hOnSCJwcRDI1SR5R1C
 UvoA39rsB9nZMY1N07kaWT8ZbIyWE5agfdLKd9WnjWX0fpaYTHd4DfowozycG1Byq+wZ
 RCb3nq07XF+acNPYcBdXhS0nP9hc8N3peDJv1Eyas6iOYTPQpjd71ok2I4Rd7St+65qH
 OfGv3i1nVD+rdWIAG9F8IC6GrUCKgl/l6Qf3J6h8xdmgw7qEKqABUVsbWSfsn9KVCaPQ
 Veyw==
X-Forwarded-Encrypted: i=1;
 AL+hErGU+MMbX+aRSEwRwWlZPfh1O8NX/aUIfpawS7ogpvvhRxgWiDZAOn4Omu4RLPTXTdS6HceP0T4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF3Vq+DQaVb+2MFTdhJxiARL5FMOuwPoIAWWkGoWiD0gHs4VXuO
 2lTzm2F5UHpM7pUFBwPjY7YNDDyYjUHiiZb5xwrMpSO8TIty+sFLDUzm0erdYgCSSWhdHknBVqx
 esI6M+W/5R94G0hRes5egsLqb2aYefaE=
X-Gm-Gg: AZFdTZdIz6NJ2YFXXnkHOw6AD5xnxZd3uHC2E6EH2nzH1E6Hgsh/FQoFoV80qH2q6YD
 OcWAl3SKjpMl+s1G/zJJ2NylmNoVTMWkU8LqvS1oOgX1YAue+ypfiud9gnndk6quV1q/07IvvZw
 lvywbThtxFmzbWgLqQE28fIPfmhFfsSIMoJb6yJjTUXlK3vTgRqt2Waalc+fR0+KsowYhxiGCzc
 F4jJ04z2p4BZAHkjHWFMzPGyAonI9d+Np9P5fRRpqFAGaosHtQbsXFUkcZXigCfuiuSU3cU94Jo
 /w0gCClk8RQLXlLs+Alz6pUmszHJTL4g5yppC8OK8S8w/suxQvgvGuBiyGwcutPPdI/YCiVi7N8
 vrtEORFmHzgB3/hnqdmncTP5gZGg647a/uASUtq43MvCyFVAbvoT3/cQj+THKBB+x0QyQyojDOg
 V4Ov/hb26nzsv6ZInwh00nHkx7xA==
X-Received: by 2002:a05:6512:1103:b0:5c3:7b2a:f83d with SMTP id
 2adb3069b0e04-5c3861bb45dmr1621715e87.47.1796511489841; Sat, 05 Dec 2026
 14:58:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
 <3415df204f287b0ad440d5becab9f4345a4a79e7.1795694935.git.nora.schiffer@ew.tq-group.com>
In-Reply-To: <3415df204f287b0ad440d5becab9f4345a4a79e7.1795694935.git.nora.schiffer@ew.tq-group.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 19:57:58 -0300
X-Gm-Features: Aa3M54qLSOxU0jhj7XiHauHon2kD4u8oPr1yJpp2kkSrrEqWgWeHNVaaniAiFUo
Message-ID: <CAOMZO5Bu3Oi_SnwOi23U8uiDAskhVpXsAmn6588yhoV3+B_0Hw@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] power: domain: imx8m: add support for i.MX7D
To: Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Stefano Babic <sbabic@nabladev.com>, Marek Vasut <marex@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@ew.tq-group.com,
 u-boot@lists.u-boot-project.org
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

On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Nora Schiffer
<nora.schiffer@ew.tq-group.com> wrote:
>
> Import the power domain definitions for the i.MX7D from the Linux kernel.

Please mention the Linux source file and the kernel version used for
importing the power domain
definitions.
