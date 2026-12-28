Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE0C606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 20:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VFgezPhO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJFQTYs2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E007D404DC;
	Mon, 28 Dec 2026 20:47:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DtIBFReS0dmf; Mon, 28 Dec 2026 20:47:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E77DE4031C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798490821;
	b=VWclSiknEVo9rtNSlevdu1ZDda+JbAsyDeRHX9em66P+TLUxBqL2jD/DJZe63keAj1Hc
	 P3I37uKGGALVGQCRWjUKpM78/IAHh2kSkAoifExjHYcXIVyaMkt+J4CJHE4O/BXcTwqzN
	 MuL1T/yoSOWHpTvMAOXLOuKYBh0R/PmEzF1rBfN1r/tTjBia3r3iBFioipG1fUE45YeuV
	 t7njyvD1Tf97X8RNS32FRUrJUAw36DsrrVotn3StSqJfK2OE5/6ud0NNUvEHGvVtd8XNY
	 lTqwntjJe+Crvkvhg00x/fM8YF2AGNPrS0hJlz8sORFAoVejUhZJ8yI6U5WpRTNV3Nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798490821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ka0YrffXzN3KFRjFC57qxYzx2fYZelqL0Rd7yp0n3V4=;
	b=YNnph8mTuoiJYFVBKEaWaxAuNcnYVkWEvS79RKSllctDNqxuPiV9EBFHW/P/Vj0vxy8Q
	 a28YKAhMkFL8VhopSKHv4ioH/+TC9YwWP2+q1qOwDXih3X3DmOPPcG0FhPstVZeZrQCqg
	 o/45LY+L+6Ywz6HlUoXCbM4AYmWhf4dR6zUvZcyNx9zwvFF6t8ORpAl2rNXTkFpWacSFb
	 U9kW8XQLutstMmx+DghtaR5YZ5rVPTF0Uaa56XhpPzfwcnYNRCiSr2zjOBDcRzGV8ypWw
	 apW/n1uIVmXQvovIXGyduqm//TWN/L8eMdfhCQlg3Z8Rs/W9aIqWCQ7o8+u1dwF8wYg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJFQTYs2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798490821;
	bh=ka0YrffXzN3KFRjFC57qxYzx2fYZelqL0Rd7yp0n3V4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VFgezPhObzDbdihBaMFvRI4B+rkIBwvs0Dwaqg3jECO5C4UArvr4aPOuCX/7qEg1o
	 e+8X6uzr58I7gI0JBnhZ/+VCsedRGSA4MPZbwF/FccNOimgtB2xO6iRZCP+Rz+qIMe
	 5NM34NevQZNONDgoqxckj/SZv+QCnP7k/RJTgNSmOvHEvCKyJ5Kzp3KDzxt9u+w//5
	 iD9VDqkcGP2MiRLmZBpzGTSkkTzS4P/EiZj2e/W/mYeX6idnnA/+Whq6gUotCrmgPt
	 j7oJYmf7ESI4Pm9QkwRTELZiwX88Wq0YIol4rghZRTg26D1jc45G6YLbJwRlGM63dM
	 e7qqz5ALsXkLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E77DE4031C;
	Mon, 28 Dec 2026 20:47:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 255D11A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:46:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 173284031C
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:46:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WsLa0Ro-yBf7 for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 20:46:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D0673402FF
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::131; helo=mail-lf1-x131.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lJFQTYs2
Received: from mail-lf1-x131.google.com (mail-lf1-x131.google.com
 [IPv6:2a00:1450:4864:20::131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D0673402FF
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:46:57 +0000 (UTC)
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5c5c0260906so3723937e87.0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 12:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798490815; x=1799095615;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ka0YrffXzN3KFRjFC57qxYzx2fYZelqL0Rd7yp0n3V4=;
 b=lJFQTYs2ExveAfOWEk18xpx80WzuW3BEEXsUdzX2ZooNoAiLaqMlfXH9n2MZ/NTiaa
 +5RULJ3LTcLiNGLKij4qxZYPCKB2NVrEBA8jotlA1V2mbV14YqpzU9H7Wz6l84vgLFln
 FLbkIOmm5QK6cX/w1wxVqnOJGcvvQL8fw3Udb2Nubg/CNwWnLkOxHQ3RKy26S6jDS34E
 cPK0oiblphcbi+tEAry7/fTNCZKZIJORmA5TFZi6FMXAJt2wVqixFTTG+CAviyaPk2Ns
 qp0yzhQ4caQe3HhXUj1QDo/ZVycEccDY6E9XB1HUmuOY+RDwdrgYWW6BhAZMLAJfp3eM
 XN2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798490815; x=1799095615;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ka0YrffXzN3KFRjFC57qxYzx2fYZelqL0Rd7yp0n3V4=;
 b=RW7TzE7Owtc7Y03KyrPrzy2lrYCUoznYcj4ZFEajMCYRbI514OyrtOa6nKhHd3vIxT
 CayhUxYSJKJEvM3+0tPhIYiCXAN1QJvBmJef9UUtWeQNM7tUefN38ELZrDpvowNvWOI9
 xmZ4ZBgvCnr/6k9udRnlSSqMMV4KvEktaz2HosSccrTvXmxW6cSU+kpuxbppKNFGOUc/
 f9m++wbitSBZoSbYv63UVvLxE+3MjP26s+bM+dTZCagJ0oUvT9Z5eFKFTtBJdfQo8lYu
 zReTOdnNwh7ucmoIIx+gy+mXUc1sgMSuQd3iQD80WfEs9qXtiKnwwBw9b1KIuDt65XDp
 FJXw==
X-Gm-Message-State: AB4q+uHIWiPShltLLWz9L2UE/c0LCqW9PIIyh3wD3oreI6OVIndkIrnu
 l9YsznLh3E7pOZiV7ZSUY7HxpBDCNy/ZC3NBUXmKFjyi9WE0vnfcHN7AY99mnBUbMcPYMbaOEPQ
 PUKZuOk4hEdY8HIJxeVAN1DgaEBIjDDiOt+sx
X-Gm-Gg: AZFdTZe/GRgsxaT3qpramXb7EZOZrXleZCVEEAB4JdvCSmxNsHozUSV83kkWj0w13S/
 NeCIxe+4SDomIRaGpM5ibGCFuoAx9jvz0cLYOo2Seg3StnpCclowoCYu5u6AQaKjYUzKI3VXGJJ
 Ml7tMAdNGqkMxyt3A91JhsgGJcvxBbKNgWZOtpnsqigXyltHLlyQ5ZwpjKesJ9F+lDm+DX8dtRx
 JJRu7thU1n2ZB9sLGlOJr4UsR7E1AN8CoyfIrphU/J6cvMzgvNWojGFdouGI4Nsok4P+TOXJJvs
 8UobHQYPihFDHRySCuDViljrF0QYyUAjgravM95QsRzr757lFTIA/y6eLXzHv5/CT2mbQtc2vm1
 nG6IqGrmDk3XuRP20E4c/suHNIONLy32xGLk4iKlXjrr56gn89ftLPF2JGg7rtvtrwSlYHpsMOf
 3P16P/d1S0kEGtQbeCjRmBqDZFDdZTnLsrZIEnRKuLYvd4eA==
X-Received: by 2002:a05:6512:1111:b0:5c3:9752:2800 with SMTP id
 2adb3069b0e04-5c5a4012f48mr4423923e87.55.1798490814779; Mon, 28 Dec 2026
 12:46:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 28 Dec 2026 17:46:43 -0300
X-Gm-Features: Aa3M54q4lqkTV2sOgQcJNF2OCtbost4W9LZ23ffFOHy-oOz5SUWSvd5-jU2Uam4
Message-ID: <CAOMZO5Ba0ghJUQAXHsAvHGc8NTtFYhUn1FpD-iFk2=Oq1nWqHQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/6] clk: parent accounting fixes and i.MX8MN video
 clocks
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, 
 Brian Ruley <brian.ruley@gehealthcare.com>,
 Lukasz Majewski <lukma@nabladev.com>, 
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>,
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> This series makes the clock framework account for the parents of the
> critical clocks and of the reparented ones, and adds the
> CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_UNGATE flags, following what
> Linux does. On top of that, it adds the video clocks of the i.MX8MN.
>
> This is v4 of "Support display on the BSH SMM S2/PRO boards" [1],
> now split per subsystem as requested by Fabio Estevam [2]. This
> series does not depend on the others. A branch with all of them
> applied is available at [3].
>
> Tested on the BSH SMM S2 PRO.
>
> [1] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amar=
ulasolutions.com
> [2] https://lore.kernel.org/r/CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=3DkA0hzC=
FaAMK7DvHg@mail.gmail.com
> [3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v4

This series does not pass CI:

arm:  +   popmetal-rk3288
+binman: Error 1 running 'mkimage -d
./mkimage-in-simple-bin.mkimage-u-boot-spl -n rk3288 -T rksd
./idbloader.img': Error: SPL image is too large (size 0x8800 than
0x8000)

https://git.u-boot-project.org/u-boot/custodians/u-boot-imx/-/jobs/187029

Please make sure v5 passes CI before submitting it.
