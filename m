Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF8E606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AXCdTc9q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVYU4Up7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 735BB80F6F;
	Tue,  1 Dec 2026 13:57:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yHK3-gPJZmaJ; Tue,  1 Dec 2026 13:57:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CEC4F80F28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796133473;
	b=INNngWc6mVqFXHTzUkwvqeOKYynYaAOSCy3Yo+RgSbcWaEzwKbteRkC944s7aNHe7U7I
	 i8mPp5DKz+kJML5h1xwkMpwc0qfnJdJVY4ZeGsDGQYgjS+nxIQH4hnkTPYe9VIqz6W9s5
	 nS6EszlNiWfmfzhs+vNxECKCcpjmCOaB/GPmiS8WwMNJKnGqkdDBD/61UIIunF91mr5y0
	 KKQpvLLdDgfOHW3rJsQDZr4VDPkp1b1Rog2tOO4xKxlboHposDlxtSYKSAw0CM2VaNUjG
	 etZTunfoHtYw0XoiH0vbXfhGIvJ4fv3AmRvv8hzDbtes8qJuc7qPZwNV/Os0ItDVZCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796133473;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hz/LpGeiyS/2+Ozuv9OOpIwnsVMNPLoGB+X1U67NiCM=;
	b=TjktjO8WLMEWtUByEHrCp6dzjFkf7ZvbjS6Et4IQ+vqlBO0xBwyQPmyIPkt7gd0gz1pi
	 VfTSwUk52trJn0suIpC2LuPzSnEaP6tzVI/O9vbRA2Rc3Fpjn+1l5dEFY7E8gKCec/Qpa
	 40plcNIYt8uNHUoFVPY2+OJjD2f8tfEGCYvgYieHc7aWwukPf98hTjOU7S5Ge42BK5uPY
	 MlxuxCzZw5o4xNSCTkDOCwh/6+jZqSXydUpEe1ad+96jM3dq2GtXTmRVxzk5gECh5eJVB
	 vGWy9Gz/zspXhaLGp6/aba0WtW335jITOT5/nFm/3TWl/KtwzFIk5gvTtF+SmDkk/rg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796133473;
	bh=hz/LpGeiyS/2+Ozuv9OOpIwnsVMNPLoGB+X1U67NiCM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AXCdTc9q2U1CAbI6bRFvtoToWb17nxrYawt9gDciPwKiolU3pKMDD3l0JYugbO007
	 lpki941po1Yc/g586EiTw9YRH90oq1P2ZQFMkASyOXBxDGiwdURAOG3df/o+n+gMPj
	 /ZuK60MQQjMmRsyRRhwU5HzGbsyf5+wctokzVKx/5Wr8HyVeYx8wvg46/QXcfvcxZf
	 WzLCMVyPtEIId5IYC1ru0DNmeJudkQlutEMZHDArKPfHF21pWd/zn8xCfXpATysuFc
	 Idg8mtAZAOElxtqjq5tvHtlUULWOf7ZTn7wJdrVXJEXWHryyHJvDZylBaYeL/Zx2rm
	 JTtOb9Cm8RvOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CEC4F80F28;
	Tue,  1 Dec 2026 13:57:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0875A373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E2805406DA
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FlKFWAYpAKF4 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 13:57:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 11812406D5
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::234; helo=mail-lj1-x234.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gVYU4Up7
Received: from mail-lj1-x234.google.com (mail-lj1-x234.google.com
 [IPv6:2a00:1450:4864:20::234])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 11812406D5
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:48 +0000 (UTC)
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-3adfcafaabbso115540741fa.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 05:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133467; x=1796738267;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hz/LpGeiyS/2+Ozuv9OOpIwnsVMNPLoGB+X1U67NiCM=;
 b=gVYU4Up7W6fhxLiKSs/BJ/2J1ByqEGR29QDx+b+2AmDff9ePLibr7SjauoSNDO5kjk
 Y7ya2zC0K6/IEbejrgOIOJh2+1N2pJHQFl52DdDCPSxRRotKHblQ1rqPkYwFCB9gQUu9
 zSf6oi+0EJI1swagfniOI5rozFLlQiGCSVHRlcSsFsMz2pP86uSK0tabU0OsW02b3hBu
 OjqLZb4SUCG5P6oqDjLr8tY+RdImCNR2RVn0UlikGifph1sB8YAXmFirTBHLtoQo158I
 2K8/sLlZ49CreyhMEMSUGnIIawLW2zzXR2E0MNrvhdC7x8u5m1HI3LRqpt0EA99wRUdS
 vC1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133467; x=1796738267;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hz/LpGeiyS/2+Ozuv9OOpIwnsVMNPLoGB+X1U67NiCM=;
 b=piRPFwgKH/T75a3ujsR2MKOHo8GNAB30DIfWMgl3/ZZa/ux/T8Igu+YPvwubXQm+dJ
 Rl0kJPngs1NJtBQX7rV3aqBdwL1O4P5OZ/CunWxjzTQy3B5fis6pr4Hkqi0jy519+C0T
 dC1yKI1SdXutfjy9rQz9peIBRzmGGXhDeRkYnilxIeKlh2r3c218yAs9k3B4pIzeAifH
 f3QdJcg48EJqwx2Vsh8JIkpx6J2OiTlRJdWNKm8yi9hkwp+4vmuLzQtYxUHFxYXNepB9
 NvuAGR8zF1tJBh6hFsUR7Lgit9Swv9dlxL9amO1BCIYBfIV+s1SAOmFEUygx9vs7jWU1
 dmvg==
X-Forwarded-Encrypted: i=1;
 AL+hErFCZp0BRVMkd4mzAHek2nAZL1PFg/qNY2khM1FriZoNyHMriZnFQn8gWyMnckDk/s20dpxx1cQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+q4/9gpzXTbr9sXeEwMvBv/ELUp0/MpBjS03HJ+6F6O1ni5FNq
 LgQlj0hVIhxrYs6jbkbMDg31Kk4XrD/TioQrEvLaPUw92JVaqGGyAKVXMGZyouqtBJjrm81RsDU
 juO3PNsQuT2x09kFe3ebHgVkoso60jJM=
X-Gm-Gg: AZFdTZeRafJ6HVliSHU6kPaB0mHgVDmE0lJ/jXl74L2qsfTNPOlBLvDe2SYrQktXmAY
 h17UHuzh68jkBQ9zJnUD7UzuMLScONUBwkLalgO17xqCVYDegj+JoS3jgtP5NZF0wiwq/niFqzR
 0uEvifUGRj+HG3Trf/arKV67xA2LNhjFG9LCMUyX5jctr1vFxCZ5eF0BZ77+KlLEcpKIrd2dbIN
 VaHyMAkdo7SmQMAnByUJPcexSXmps7a+IP9K4HuBzNc/+jXIWILXVSbPl+UPi/zZ4mASD9XUMMO
 h6SefcrWxnNhAs9Yk9F5Da03LtkxxjsW6pQz7b+e+wmjNgT9btlgFFcCz518iKiejkY3imzy1uk
 fsbbP+aWAZZVoWgcb0fZ8jmhB0vLgYW9FSQScRk/0sjtbz54Hw8dNZLzELBoX8kSylLKm/Hs1ra
 J6JLfaCI8i+qB+37AJ8ALPV9IiJw==
X-Received: by 2002:a05:651c:54f:b0:3a9:decc:71d8 with SMTP id
 38308e7fff4ca-3ae7fa208b1mr113626971fa.20.1796133466546; Tue, 01 Dec 2026
 05:57:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114-91qsb-v1-0-046293559467@nxp.com>
 <20261114-91qsb-v1-2-046293559467@nxp.com>
 <CAOMZO5Be6ZrFPJJEg=oQeXb-Erh0G=KUsUdnVjptu+36W7PKgA@mail.gmail.com>
 <AS8PR04MB8721165C7000B6521E995163E2452@AS8PR04MB8721.eurprd04.prod.outlook.com>
 <CAOMZO5C2Hdtk8w+6O6qfa2nWRiT1Pif4fb4a1T_f=65CR-WBSg@mail.gmail.com>
 <CAOMZO5BjoZQnyx24O6rCbCRp5H8kr_a+W5jpNDiWKCd5Ypb2LA@mail.gmail.com>
 <AS8PR04MB87212C07B80F04CB22DC810AE24D2@AS8PR04MB8721.eurprd04.prod.outlook.com>
In-Reply-To: <AS8PR04MB87212C07B80F04CB22DC810AE24D2@AS8PR04MB8721.eurprd04.prod.outlook.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Tue, 1 Dec 2026 10:57:33 -0300
X-Gm-Features: Aa3M54pLdS88akRGEWVn37F6XHZilcUxgo44UXxVmbMVnCUu32Rm01GuRolaNkY
Message-ID: <CAOMZO5CFDFOdqFYTo=t2M0TYqAu1=WKnrFeE0H_JmGK3QCCRYA@mail.gmail.com>
Subject: Re: [EXT] Re: [PATCH v2 2/3] arm: dts: imx91-9x9-qsb: add U-Boot
 specific dtsi
To: "Alice Guo (OSS)" <alice.guo@oss.nxp.com>
Cc: Alice Guo <alice.guo@nxp.com>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 dl-uboot-imx <uboot-imx@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, 
 krzysztof <krzysztof@kd-solutions.pl>, Joy Zou <joy.zou@nxp.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefano Babic <sbabic@nabladev.com>, Ye Li <ye.li@nxp.com>, 
 Joseph Guo <qijian.guo@nxp.com>, Johan Jonker <jbx6244@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alice,

On Tue, Dec 1, 2026 at 7:59=E2=80=AFAM Alice Guo (OSS) <alice.guo@oss.nxp.c=
om> wrote:

> For fsl,signal-voltage-switch-extra-delay-ms, I would prefer to keep it f=
or now. U-Boot already handles this property in drivers/mmc/fsl_esdhc_imx.c=
. If you feel strongly that fsl,signal-voltage-switch-extra-delay-ms should=
 be avoided here, please let me know. I can take a look.

It's not a blocker for this series, so it's OK to keep it for now.

However, I would appreciate an effort to remove this
fsl,signal-voltage-switch-extra-delay-ms U-Boot-specific property.

Every effort to reduce -u-boot.dtsi is welcome.

Thanks
