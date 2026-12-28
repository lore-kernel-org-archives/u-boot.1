Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22E1606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dX/ofl3v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q68QSp1E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07ABE80B04;
	Mon, 28 Dec 2026 18:20:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tz47SSLa9tRF; Mon, 28 Dec 2026 18:20:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5D34E80AC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798482038;
	b=hrui+7NtiQqsUFg0z8ttOl84PPG1w5y6cRp+C9LIyqb8g3O+bzqCXpydSQxAb2icMSym
	 agyBFsoGr3uxXadyOvdQwXEQO6IaaZy67zWq2ZJWF70hMdLnID7SgKzsRAW0c1m/CmNyr
	 HK+UYmUNZb5q4A/kmNHBsBcoiPPWwsGwdrLDY46awazvzvWQ3tPdjn+XqFjL4Mk2FYC3s
	 pLIQWKiK5ga53/MnCYz2F+GFS3GlhxdTt/AUepJgJvnCtJF6rQZUbCj+O9E0imv0ldRBl
	 ajCn5HrJxSfM5W2xJjBPy+WATy0ggy7PKkYd6R06YJcaaN/46R9derumWH2MGvQMe+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798482038;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Hp7Xxyx822xd3i0ijGTvIQJrypBrWA8ly5WdQcdO5xA=;
	b=K7p6atRMEPkBlbF/LndHcnFb6JdlAkvIWKOEA9kow/eDEJ47Zy1whzZ0RxomIaqjUOcv
	 Udtx8W6XAnJ2SY6xYGLP5dzQ2zv4lAzqErBWyRKOy/J9JstGN6ybL0BNElhAuwwYOngIQ
	 2mwl9TQRGXvKMTBKrNd/MunC55kMse5LvdNxwpN9gI6zxd+koi3oQT8eIAyXNy7jr9fb3
	 4+Qg0DFGxe5dtIIt0IcBhi5ET+qVP2e23e+F3jTkT6yLmWweOs+5FqhELCDxPOCWc6V8A
	 kw4fav74x/dnvz/wlXeAdt7FmwS+WBYDXmAcbUNt4sEgo7RZc7HRkazE0zRJsLt5dEA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q68QSp1E;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798482038;
	bh=Hp7Xxyx822xd3i0ijGTvIQJrypBrWA8ly5WdQcdO5xA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dX/ofl3vdXtTpKB7qwjL56eREPECr1ouhQ6xRaxJtPFbJB9PRyMG/t52+7s6kPiHX
	 gvkXPURITqH25Ua1akjIU4rdku72nKpo/55VijVcJrYPmXVwoIznbM4HTfkdWcePnB
	 bU5xq/59fTF8lLXpA4VZiM5UumfhCjtVlePTfM+nBOoym9qgcsqnOAI2wI0F5YidWG
	 beel5mvVMRoiILvZRdv8AtNxfrWJrTfc8sdXHd6GLJdAQsPZ2V6hAu58Lkl35+EZws
	 VYMbVsDbyZK/SMHc+e2phkfvcnCOLZJ+jQd2NMtigHdqG1+KPCOiBikjhbkp8Zsy2f
	 RdxzBMh3WtRLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D34E80AC2;
	Mon, 28 Dec 2026 18:20:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AF70243
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:20:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A18A080AC2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:20:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UljSxdfg3Bw4 for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:20:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BAE5A80AAA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12d; helo=mail-lf1-x12d.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Q68QSp1E
Received: from mail-lf1-x12d.google.com (mail-lf1-x12d.google.com
 [IPv6:2a00:1450:4864:20::12d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BAE5A80AAA
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:20:35 +0000 (UTC)
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-5c5ad0c9ce1so3968061e87.2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798482033; x=1799086833;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Hp7Xxyx822xd3i0ijGTvIQJrypBrWA8ly5WdQcdO5xA=;
 b=Q68QSp1EYWeWkGCM8Mgs6Rjgu8LUT1brPpAi37R/lj20ZgouwJV8tf9KYu/Uzh8yLT
 tZ51t/jJY4CtFqGyMPbCLMdqFtYwmhjgIBba5r1Kd+Kmzfq5fPxlK6jpREAsBAi/V5Zb
 A8VYYk9chcAVVggCta4pwFWzd5kR8F+g7lKFOpHBLckqAwYfNKv2HHDOWol/H6mtvqOD
 gOBcD0lZnusU61sjMOpo1QlbGRctAp0HFqoHdiO6GFmfUJyeZpDDx1/9JCdXpWpW6/ap
 vYagXjPt6UU3/s5mUH/I5gcT89gacBqpzx2v3QZ0pgtQyvDdCej3F8CvhoiLgLlOuv9x
 1PZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798482033; x=1799086833;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Hp7Xxyx822xd3i0ijGTvIQJrypBrWA8ly5WdQcdO5xA=;
 b=n8PEkbZquZHGqxIBLdoInZ9jJHhIGxo/nx96FB4Jw+34m3F7Y3tJaJz/3skAhN3MZS
 AVVnzEZYHDdGfmz5VkMrl96MdOaTN6AXohLSd+znLTNE36oHTTX9ndntRYdWVN5zhD+v
 K7wnxylPNZqQAdKs8rmOA38ZCxx6Riwk9E/AG2cbO/UTB0f/puQHV3F8jYyxKq71lLxe
 n6rVneeOk/zihDIlNXwnHuei9XTAv8GpYNBkCSpehWhaiGu7coz7QyKIzR/t76S3SOcR
 Z3y1mHwsSfU6NVyZtuYPoETIujRykG2rqFA8QOXjuUA9eJ7qMVZI4B2AeIqd172vlshR
 g8Qw==
X-Gm-Message-State: AB4q+uEGT+rB1FqkdtpjT8TjiJIObUWmZLtgnefZNqDPWlfU9qT2PAd0
 wAaXLTG0iWRRbqZ0LtpCzEtKK4mFHCfHIVpooO02mmVvfiEGuXeqPKpz4ErK86KI5Kb2Noldmfi
 4Yl6zI4Xfi6HZGIja1KgLXJ1dImOZoyM=
X-Gm-Gg: AZFdTZd+sVBA500M8czM/urf/KKI6+lEcI9Bfs5wUcrJ1djN9xTcE8VSByS02m4/R76
 lUUL/qTOG+VbPP/CnSC/6Tup3VF23CNYguq87wEH+zpyidi1UCm7Z6kxBZl1ho5fnjpCeDBzfuM
 h00GjHVB84NCjY9+Vgj1vwcw0wCx/yirDEPilKXkFsT/IpDVqg+qBqc7CPRdWWg2fzQ/82OkBeF
 YSH++c5ah+XrIcu1Q8Mc9Mx6+6JRqSV/U5nwfE8oHYsKwFbKwmSo8mcockwVs/7d1h1rBIw4cwz
 ujJ9tyLYMqgw+J2ffc7s+6XcTCpn2DsjMudgucdZH9BvTESqu9g/Wu3EcStHXKpXDyAKCJzEXXY
 /mjdti+15fe+IbpCHBq3ErAJva5bNsTgIYBcqtQob/AjdWD/HRsv5sgJeNBZkqpU1UyFgS/GWpZ
 LhYuSQVT5nlYIlMgLc/QEwyZhFoUdO9VjWWJRflb3qq1iSKA==
X-Received: by 2002:a05:6512:3d94:b0:5c5:6de6:30d8 with SMTP id
 2adb3069b0e04-5c5a3d2c3d8mr5192235e87.63.1798482032876; Mon, 28 Dec 2026
 10:20:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-3-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165350.1402014-3-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 28 Dec 2026 15:20:20 -0300
X-Gm-Features: Aa3M54q8skmGQ4ljAQmlTaW2q_n7bZ00WHfkhn36LrPNbLCxldiFELFDM_h46OQ
Message-ID: <CAOMZO5D3OqC8VMUJ3Nr8vYx_w4_DXDqvKFYNGvz9j6_CNUwChQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/6] clk: clk-uclass: fix parent reference counting in
 clk_set_parent()
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>, 
 Maksim Kiselev <bigunclemax@gmail.com>,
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
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> +       /* The clock no longer keeps its old parent running */
> +       if (clk->enable_count && old_parent)
> +               clk_disable(old_parent);

Is clk->enable_count reliable when clk is a consumer clock handle?

Shouldn't we retrieve the private clock and use its enable count
instead?

This also applies to the existing check before enabling the new
parent.

Could you please add sandbox tests covering successful and failed
reparenting of both enabled and disabled clocks, verifying the
reference counts of the old and new parents?

Thanks
